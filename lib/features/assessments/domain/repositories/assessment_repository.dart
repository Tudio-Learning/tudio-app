import '../../../../core/network/api_result.dart';
import '../entities/assessment_entities.dart';

/// Assessments repository boundary (scoring & deadlines are server-authoritative).
abstract interface class AssessmentRepository {
  Future<ApiResult<AssessmentAttempt>> startAttempt({required String testId});

  Future<ApiResult<int>> autosaveAnswers({
    required String attemptId,
    required int revision,
    required Map<String, String> answers,
  });

  Future<ApiResult<ServerAssessmentResult>> submitAttempt({
    required String attemptId,
    required int finalRevision,
    required Map<String, String> finalAnswers,
    required String idempotencyKey,
  });

  Future<ApiResult<ServerAssessmentResult>> fetchAttemptResult({
    required String attemptId,
  });
}
