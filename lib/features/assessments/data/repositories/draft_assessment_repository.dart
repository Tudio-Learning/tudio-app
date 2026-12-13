import '../../../../core/network/api_result.dart';
import '../../domain/entities/assessment_entities.dart';
import '../../domain/repositories/assessment_repository.dart';

/// Explicit development-only fixture for chapter/revision assessments.
/// Must NOT be used in `AppEnvironment.production`.
class DraftAssessmentRepository implements AssessmentRepository {
  final Map<String, ServerAssessmentResult> _results = {};

  @override
  Future<ApiResult<AssessmentAttempt>> startAttempt({
    required String testId,
  }) async {
    final now = DateTime.now().toUtc();
    return ApiSuccess(
      AssessmentAttempt(
        attemptId: 'att-$testId',
        testId: testId,
        testVersion: 'v1.0',
        serverNowUtc: now,
        serverDeadlineUtc: now.add(const Duration(minutes: 15)),
        questions: const [
          AssessmentQuestion(
            questionId: 'q1',
            prompt: 'SI unit of electric current is:',
            options: [
              AssessmentOption(optionId: 'a', label: 'Volt'),
              AssessmentOption(optionId: 'b', label: 'Ampere'),
              AssessmentOption(optionId: 'c', label: 'Ohm'),
              AssessmentOption(optionId: 'd', label: 'Watt'),
            ],
          ),
          AssessmentQuestion(
            questionId: 'q2',
            prompt: 'Instrument used to measure potential difference:',
            options: [
              AssessmentOption(optionId: 'a', label: 'Ammeter'),
              AssessmentOption(optionId: 'b', label: 'Voltmeter'),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Future<ApiResult<int>> autosaveAnswers({
    required String attemptId,
    required int revision,
    required Map<String, String> answers,
  }) async {
    return ApiSuccess(revision);
  }

  @override
  Future<ApiResult<ServerAssessmentResult>> submitAttempt({
    required String attemptId,
    required int finalRevision,
    required Map<String, String> finalAnswers,
    required String idempotencyKey,
  }) async {
    final result = ServerAssessmentResult(
      attemptId: attemptId,
      score: finalAnswers.length,
      maxScore: 2,
      finalizedAtUtc: DateTime.now().toUtc(),
    );
    _results[attemptId] = result;
    return ApiSuccess(result);
  }

  @override
  Future<ApiResult<ServerAssessmentResult>> fetchAttemptResult({
    required String attemptId,
  }) async {
    final existing = _results[attemptId];
    return ApiSuccess(
      existing ??
          ServerAssessmentResult(
            attemptId: attemptId,
            score: 0,
            maxScore: 2,
            finalizedAtUtc: DateTime.now().toUtc(),
          ),
    );
  }
}
