import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/core/errors/app_exception.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/features/assessments/domain/entities/assessment_entities.dart';
import 'package:tudio_app/features/assessments/domain/repositories/assessment_repository.dart';
import 'package:tudio_app/features/assessments/presentation/controllers/test_attempt_controller.dart';

class _MockAssessmentRepository extends Mock implements AssessmentRepository {}

AssessmentAttempt _sampleAttempt() => AssessmentAttempt(
  attemptId: 'att-1',
  testId: 't1',
  testVersion: 'v1',
  serverNowUtc: DateTime.utc(2026, 12, 13, 10),
  serverDeadlineUtc: DateTime.utc(2026, 12, 13, 10, 15),
  questions: const [
    AssessmentQuestion(
      questionId: 'q1',
      prompt: 'Q1',
      options: [
        AssessmentOption(optionId: 'a', label: 'A'),
        AssessmentOption(optionId: 'b', label: 'B'),
      ],
    ),
    AssessmentQuestion(
      questionId: 'q2',
      prompt: 'Q2',
      options: [
        AssessmentOption(optionId: 'a', label: 'A'),
        AssessmentOption(optionId: 'b', label: 'B'),
      ],
    ),
  ],
);

void main() {
  test('selecting last answer and immediately submitting during delayed autosave submits final revision', () async {
    final repo = _MockAssessmentRepository();
    final delayedAutosave = Completer<ApiResult<int>>();
    Map<String, String>? submittedAnswers;
    int? submittedRevision;

    when(() => repo.startAttempt(testId: 't1'))
        .thenAnswer((_) async => ApiSuccess(_sampleAttempt()));
    when(
      () => repo.autosaveAnswers(
        attemptId: 'att-1',
        revision: 1,
        answers: any(named: 'answers'),
      ),
    ).thenAnswer((_) => delayedAutosave.future);
    when(
      () => repo.submitAttempt(
        attemptId: 'att-1',
        finalRevision: any(named: 'finalRevision'),
        finalAnswers: any(named: 'finalAnswers'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((inv) async {
      submittedRevision = inv.namedArguments[#finalRevision] as int;
      submittedAnswers =
          inv.namedArguments[#finalAnswers] as Map<String, String>;
      return ApiSuccess(
        ServerAssessmentResult(
          attemptId: 'att-1',
          score: 2,
          maxScore: 2,
          finalizedAtUtc: DateTime.utc(2026, 12, 13, 10, 5),
        ),
      );
    });

    final container = ProviderContainer(
      overrides: [assessmentRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final notifier = container.read(testAttemptControllerProvider.notifier);
    await notifier.startAttempt('t1');

    // Answer q1 (rev 1) and start delayed autosave.
    notifier.selectAnswer(questionId: 'q1', optionId: 'b');
    final autosaveFuture = notifier.triggerAutosave();

    // Immediately select q2 (rev 2) and submit before rev-1 autosave finishes.
    notifier.selectAnswer(questionId: 'q2', optionId: 'b');
    final submitted = await notifier.submitAttempt();
    expect(submitted, isTrue);
    expect(submittedRevision, 2);
    expect(submittedAnswers, {'q1': 'b', 'q2': 'b'});

    // Late rev-1 autosave resolves afterward; must not regress acknowledgedRevision.
    delayedAutosave.complete(const ApiSuccess(1));
    await autosaveFuture;
    expect(
      container.read(testAttemptControllerProvider).acknowledgedRevision,
      2,
    );
    expect(
      container.read(testAttemptControllerProvider).hasUnsavedChanges,
      isFalse,
    );
  });

  test('out-of-order autosave ACK does not mark newer edit saved', () async {
    final repo = _MockAssessmentRepository();
    final rev1Completer = Completer<ApiResult<int>>();

    when(() => repo.startAttempt(testId: 't1'))
        .thenAnswer((_) async => ApiSuccess(_sampleAttempt()));
    when(
      () => repo.autosaveAnswers(
        attemptId: 'att-1',
        revision: 1,
        answers: any(named: 'answers'),
      ),
    ).thenAnswer((_) => rev1Completer.future);

    final container = ProviderContainer(
      overrides: [assessmentRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final notifier = container.read(testAttemptControllerProvider.notifier);
    await notifier.startAttempt('t1');

    notifier.selectAnswer(questionId: 'q1', optionId: 'a'); // rev 1
    final autosaveFuture = notifier.triggerAutosave();
    notifier.selectAnswer(questionId: 'q1', optionId: 'b'); // rev 2

    rev1Completer.complete(const ApiSuccess(1));
    await autosaveFuture;

    final state = container.read(testAttemptControllerProvider);
    expect(state.localRevision, 2);
    expect(state.acknowledgedRevision, 1);
    expect(state.hasUnsavedChanges, isTrue);
  });

  test(
    'submission timeout enters submissionUnknown and reconciles same attemptId',
    () async {
      final repo = _MockAssessmentRepository();
      when(() => repo.startAttempt(testId: 't1'))
          .thenAnswer((_) async => ApiSuccess(_sampleAttempt()));
      when(
        () => repo.submitAttempt(
          attemptId: 'att-1',
          finalRevision: any(named: 'finalRevision'),
          finalAnswers: any(named: 'finalAnswers'),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer((_) async => const ApiFailure(TimeoutException()));
      when(() => repo.fetchAttemptResult(attemptId: 'att-1')).thenAnswer(
        (_) async => ApiSuccess(
          ServerAssessmentResult(
            attemptId: 'att-1',
            score: 1,
            maxScore: 2,
            finalizedAtUtc: DateTime.utc(2026, 12, 13, 10, 5),
          ),
        ),
      );

      final container = ProviderContainer(
        overrides: [assessmentRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(testAttemptControllerProvider.notifier);
      await notifier.startAttempt('t1');
      notifier.selectAnswer(questionId: 'q1', optionId: 'b');

      final ok = await notifier.submitAttempt();
      expect(ok, isFalse);
      expect(
        container.read(testAttemptControllerProvider).status,
        AttemptStatus.submissionUnknown,
      );

      final reconciled = await notifier.reconcileUnknownSubmission();
      expect(reconciled, isTrue);
      final finalState = container.read(testAttemptControllerProvider);
      expect(finalState.status, AttemptStatus.finalized);
      expect(finalState.serverResult?.score, 1);
      verify(() => repo.fetchAttemptResult(attemptId: 'att-1')).called(1);
    },
  );

  test('assessmentRepositoryProvider rejects DraftAssessmentRepository in production', () {
    final prodConfig = AppConfig(
      environment: AppEnvironment.production,
      apiBaseUrl: 'https://api.tudio.example.com',
      apiVersionPrefix: '/api/v1',
      featureFlags: FeatureFlags.february2027Defaults(),
      enableVerboseLogging: false,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    );
    final container = ProviderContainer(
      overrides: [appConfigProvider.overrideWithValue(prodConfig)],
    );
    addTearDown(container.dispose);

    expect(
      () => container.read(assessmentRepositoryProvider),
      throwsA(isA<Object>()),
    );
  });
}
