import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/app_config.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../authentication/presentation/controllers/auth_controller.dart';
import '../../data/repositories/draft_assessment_repository.dart';
import '../../domain/entities/assessment_entities.dart';
import '../../domain/repositories/assessment_repository.dart';

@immutable
class TestAttemptState {
  const TestAttemptState({
    this.status = AttemptStatus.idle,
    this.attempt,
    this.selectedAnswers = const {},
    this.localRevision = 0,
    this.acknowledgedRevision = 0,
    this.isAutosaving = false,
    this.serverResult,
    this.errorMessage,
  });

  final AttemptStatus status;
  final AssessmentAttempt? attempt;
  final Map<String, String> selectedAnswers;
  final int localRevision;
  final int acknowledgedRevision;
  final bool isAutosaving;
  final ServerAssessmentResult? serverResult;
  final String? errorMessage;

  bool get hasUnsavedChanges => localRevision > acknowledgedRevision;

  TestAttemptState copyWith({
    AttemptStatus? status,
    AssessmentAttempt? attempt,
    Map<String, String>? selectedAnswers,
    int? localRevision,
    int? acknowledgedRevision,
    bool? isAutosaving,
    ServerAssessmentResult? serverResult,
    String? errorMessage,
    bool clearError = false,
  }) {
    return TestAttemptState(
      status: status ?? this.status,
      attempt: attempt ?? this.attempt,
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      localRevision: localRevision ?? this.localRevision,
      acknowledgedRevision: acknowledgedRevision ?? this.acknowledgedRevision,
      isAutosaving: isAutosaving ?? this.isAutosaving,
      serverResult: serverResult ?? this.serverResult,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final assessmentRepositoryProvider = Provider<AssessmentRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.environment.isProduction) {
    throw StateError(
      'DraftAssessmentRepository must not be used in production builds.',
    );
  }
  return DraftAssessmentRepository();
});

class TestAttemptController extends Notifier<TestAttemptState> {
  String? _submitIdempotencyKey;

  @override
  TestAttemptState build() {
    // Reset attempt state on account logout or switch.
    ref.watch(authControllerProvider.select((s) => s.accountId));
    _submitIdempotencyKey = null;
    return const TestAttemptState();
  }

  Future<bool> startAttempt(String testId) async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;

    _submitIdempotencyKey = null;
    state = const TestAttemptState(status: AttemptStatus.loading);

    final result = await ref
        .read(assessmentRepositoryProvider)
        .startAttempt(testId: testId);

    if (coordinator.sessionGeneration != startGen) return false;

    return result.when(
      success: (attempt) {
        state = TestAttemptState(
          status: AttemptStatus.inProgress,
          attempt: attempt,
        );
        return true;
      },
      failure: (err) {
        state = TestAttemptState(errorMessage: err.userMessage);
        return false;
      },
    );
  }

  void selectAnswer({required String questionId, required String optionId}) {
    if (state.status != AttemptStatus.inProgress) return;
    final nextAnswers = Map<String, String>.from(state.selectedAnswers)
      ..[questionId] = optionId;
    state = state.copyWith(
      selectedAnswers: Map.unmodifiable(nextAnswers),
      localRevision: state.localRevision + 1,
      clearError: true,
    );
  }

  Future<void> triggerAutosave() async {
    final attempt = state.attempt;
    if (attempt == null || state.status != AttemptStatus.inProgress) return;
    if (!state.hasUnsavedChanges) return;

    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;
    final sentRevision = state.localRevision;
    final snapshot = Map<String, String>.from(state.selectedAnswers);

    state = state.copyWith(isAutosaving: true);

    final result = await ref
        .read(assessmentRepositoryProvider)
        .autosaveAnswers(
          attemptId: attempt.attemptId,
          revision: sentRevision,
          answers: snapshot,
        );

    if (coordinator.sessionGeneration != startGen) return;

    result.when(
      success: (ackedRev) {
        // Apply ACK only if it advances acknowledgedRevision; never let an
        // older response mark newer edits as saved.
        final nextAck = ackedRev > state.acknowledgedRevision
            ? ackedRev
            : state.acknowledgedRevision;
        state = state.copyWith(
          acknowledgedRevision: nextAck,
          isAutosaving: false,
        );
      },
      failure: (err) {
        state = state.copyWith(
          isAutosaving: false,
          errorMessage: err.userMessage,
        );
      },
    );
  }

  /// Coordinates final submission with the latest local revision and a stable
  /// idempotency key. Prevents duplicate taps and reconciles unknown timeouts.
  Future<bool> submitAttempt() async {
    final attempt = state.attempt;
    if (attempt == null) return false;
    if (state.status == AttemptStatus.submitting ||
        state.status == AttemptStatus.finalized) {
      return false;
    }

    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;

    // Freeze the exact intended final revision & answers at submit time.
    final finalRevision = state.localRevision;
    final finalAnswers = Map<String, String>.from(state.selectedAnswers);
    _submitIdempotencyKey ??= 'submit-${attempt.attemptId}';

    state = state.copyWith(status: AttemptStatus.submitting, clearError: true);

    final result = await ref
        .read(assessmentRepositoryProvider)
        .submitAttempt(
          attemptId: attempt.attemptId,
          finalRevision: finalRevision,
          finalAnswers: finalAnswers,
          idempotencyKey: _submitIdempotencyKey!,
        );

    if (coordinator.sessionGeneration != startGen) return false;

    return result.when(
      success: (serverResult) {
        state = state.copyWith(
          status: AttemptStatus.finalized,
          acknowledgedRevision: finalRevision,
          serverResult: serverResult,
          clearError: true,
        );
        return true;
      },
      failure: (err) {
        if (err is TimeoutException || err is NetworkException) {
          state = state.copyWith(
            status: AttemptStatus.submissionUnknown,
            errorMessage: 'Submission timed out. Reconcile status instead of starting a new attempt.',
          );
        } else {
          state = state.copyWith(
            status: AttemptStatus.inProgress,
            errorMessage: err.userMessage,
          );
        }
        return false;
      },
    );
  }

  Future<bool> reconcileUnknownSubmission() async {
    final attempt = state.attempt;
    if (attempt == null) return false;

    final result = await ref
        .read(assessmentRepositoryProvider)
        .fetchAttemptResult(attemptId: attempt.attemptId);

    return result.when(
      success: (serverResult) {
        state = state.copyWith(
          status: AttemptStatus.finalized,
          serverResult: serverResult,
          clearError: true,
        );
        return true;
      },
      failure: (err) {
        state = state.copyWith(errorMessage: err.userMessage);
        return false;
      },
    );
  }
}

final testAttemptControllerProvider =
    NotifierProvider<TestAttemptController, TestAttemptState>(
      TestAttemptController.new,
    );
