import '../../../../core/network/api_result.dart';
import '../../domain/entities/catalog_entities.dart';
import '../../domain/repositories/curriculum_repository.dart';

/// Explicit development-only fixture repository for Phase 3 catalog screens
/// and tests. Must NOT be used in `AppEnvironment.production`.
class DraftCurriculumRepository implements CurriculumRepository {
  @override
  Future<ApiResult<PaginatedPage<CatalogSubject>>> fetchSubjects({
    required String classId,
    required String syllabusId,
    required CatalogMode mode,
    int page = 1,
    int limit = 20,
  }) async {
    final subjects = mode == CatalogMode.normal
        ? const [
            CatalogSubject(
              id: 'sub-phy',
              title: 'Physics',
              contentVersion: 'v1.0',
            ),
            CatalogSubject(
              id: 'sub-che',
              title: 'Chemistry',
              contentVersion: 'v1.0',
            ),
            CatalogSubject(
              id: 'sub-mat',
              title: 'Mathematics',
              contentVersion: 'v1.0',
            ),
          ]
        : const [
            CatalogSubject(
              id: 'sub-phy-rev',
              title: 'Physics Rapid Revision',
              contentVersion: 'v1.0',
            ),
            CatalogSubject(
              id: 'sub-mat-rev',
              title: 'Mathematics Rapid Revision',
              contentVersion: 'v1.0',
            ),
          ];

    return ApiSuccess(
      PaginatedPage(items: subjects, page: page, hasMore: false),
    );
  }

  @override
  Future<ApiResult<PaginatedPage<CatalogChapter>>> fetchChapters({
    required String subjectId,
    required CatalogMode mode,
    required String contentLanguage,
    int page = 1,
    int limit = 20,
  }) async {
    if (mode == CatalogMode.revision) {
      return ApiSuccess(
        PaginatedPage(
          items: [
            CatalogChapter(
              id: 'rev-unit-1',
              subjectId: subjectId,
              title: contentLanguage == 'ml'
                  ? 'പ്രകാശം — റിവിഷൻ'
                  : 'Light & Optics — Revision',
              contentVersion: 'rev-v1',
              availableLanguages: const ['ml', 'en'],
              revisionScopeLabel: 'Chapters 1–3 Combined',
            ),
          ],
          page: page,
          hasMore: false,
        ),
      );
    }

    return ApiSuccess(
      PaginatedPage(
        items: [
          CatalogChapter(
            id: 'ch-1',
            subjectId: subjectId,
            title: contentLanguage == 'ml'
                ? 'വൈദ്യുതപ്രവാഹത്തിന്റെ ഫലങ്ങൾ'
                : 'Effects of Electric Current',
            contentVersion: 'v1.0',
            availableLanguages: const ['ml', 'en'],
          ),
          CatalogChapter(
            id: 'ch-2',
            subjectId: subjectId,
            title: contentLanguage == 'ml'
                ? 'വൈദ്യുതകാന്തിക പ്രേരണം'
                : 'Electromagnetic Induction',
            contentVersion: 'v1.0',
            availableLanguages: const ['ml', 'en'],
          ),
        ],
        page: page,
        hasMore: false,
      ),
    );
  }

  @override
  Future<ApiResult<List<TeacherVoice>>> fetchTeacherVoices({
    required String chapterId,
    required String contentLanguage,
  }) async {
    // Fixture assumption: both `ml` and `en` seed the same five canonical voices
    // from Figma "08 · Choose a voice" (154:1429).
    final lang = contentLanguage == 'en' ? 'en' : 'ml';
    return ApiSuccess([
      TeacherVoice(
        id: 'voice-$lang-meera',
        displayName: 'Meera Teacher',
        shortName: 'Meera',
        languageCode: lang,
        durationSeconds: 765,
        style: TeacherVoiceStyle.clearAndCalm,
        tone: TeacherVoiceTone.lime,
      ),
      TeacherVoice(
        id: 'voice-$lang-arun',
        displayName: 'Arun Sir',
        shortName: 'Arun',
        languageCode: lang,
        durationSeconds: 690,
        style: TeacherVoiceStyle.storyLed,
        tone: TeacherVoiceTone.peach,
      ),
      TeacherVoice(
        id: 'voice-$lang-lakshmi',
        displayName: 'Lakshmi Ma’am',
        shortName: 'Lakshmi',
        languageCode: lang,
        durationSeconds: 800,
        style: TeacherVoiceStyle.examFocus,
        tone: TeacherVoiceTone.violet,
      ),
      TeacherVoice(
        id: 'voice-$lang-raghavan',
        displayName: 'Prof. Raghavan',
        shortName: 'Raghavan',
        languageCode: lang,
        durationSeconds: 735,
        style: TeacherVoiceStyle.deepConcepts,
        tone: TeacherVoiceTone.green,
      ),
      TeacherVoice(
        id: 'voice-$lang-divya',
        displayName: 'Divya Miss',
        shortName: 'Divya',
        languageCode: lang,
        durationSeconds: 580,
        style: TeacherVoiceStyle.quickRecap,
        tone: TeacherVoiceTone.blue,
      ),
    ]);
  }
}
