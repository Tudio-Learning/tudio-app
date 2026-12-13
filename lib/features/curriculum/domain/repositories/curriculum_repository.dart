import '../../../../core/network/api_result.dart';
import '../entities/catalog_entities.dart';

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
  Future<ApiResult<PaginatedPage<CatalogSubject>>> fetchSubjects({
    required String classId,
    required String syllabusId,
    required CatalogMode mode,
    int page = 1,
    int limit = 20,
  });

  Future<ApiResult<PaginatedPage<CatalogChapter>>> fetchChapters({
    required String subjectId,
    required CatalogMode mode,
    required String contentLanguage,
    int page = 1,
    int limit = 20,
  });

  Future<ApiResult<List<TeacherVoice>>> fetchTeacherVoices({
    required String chapterId,
    required String contentLanguage,
  });
}
