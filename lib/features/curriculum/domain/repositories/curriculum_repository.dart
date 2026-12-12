import '../../../../core/network/api_result.dart';

/// Pagination envelope for curriculum and list endpoints.
class PaginatedPage<T> {
  const PaginatedPage({
    required this.items,
    required this.page,
    required this.hasMore,
  });

  final List<T> items;
  final int page;
  final bool hasMore;
}

/// Curriculum repository boundary (pagination-ready).
abstract interface class CurriculumRepository {
  Future<ApiResult<PaginatedPage<String>>> fetchSubjects({
    required String classId,
    required String syllabusId,
    int page = 1,
    int limit = 20,
  });

  Future<ApiResult<PaginatedPage<String>>> fetchChapters({
    required String subjectId,
    int page = 1,
    int limit = 20,
  });
}
