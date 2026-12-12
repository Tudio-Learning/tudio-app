import '../../../../core/network/api_result.dart';

/// Assessments repository boundary (scoring remains server-authoritative).
abstract interface class AssessmentRepository {
  Future<ApiResult<PaginatedPageSummary>> fetchChapterMockTests({
    required String chapterId,
    int page = 1,
  });

  Future<ApiResult<void>> submitAttempt({
    required String attemptId,
    required String idempotencyKey,
  });
}

class PaginatedPageSummary {
  const PaginatedPageSummary({required this.totalCount, required this.hasMore});

  final int totalCount;
  final bool hasMore;
}
