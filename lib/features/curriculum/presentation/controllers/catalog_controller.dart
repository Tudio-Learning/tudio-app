import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/app_config.dart';
import '../../../authentication/presentation/controllers/auth_controller.dart';
import '../../data/repositories/draft_curriculum_repository.dart';
import '../../domain/entities/catalog_entities.dart';
import '../../domain/repositories/curriculum_repository.dart';

@immutable
class _CachedChapterEntry {
  const _CachedChapterEntry({
    required this.chapters,
    required this.cachedAtUtc,
  });

  final List<CatalogChapter> chapters;
  final DateTime cachedAtUtc;
}

@immutable
class CatalogState {
  const CatalogState({
    this.mode = CatalogMode.normal,
    this.contentLanguage = 'ml',
    this.selectedSubjectId,
    this.selectedChapterId,
    this.selectedVoiceId,
    this.subjects = const [],
    this.chapters = const [],
    this.voices = const [],
    this.isLoadingSubjects = false,
    this.isLoadingChapters = false,
    this.isLoadingVoices = false,
    this.isStaleCache = false,
    this.errorMessage,
  });

  final CatalogMode mode;
  final String contentLanguage;
  final String? selectedSubjectId;
  final String? selectedChapterId;
  final String? selectedVoiceId;
  final List<CatalogSubject> subjects;
  final List<CatalogChapter> chapters;
  final List<TeacherVoice> voices;
  final bool isLoadingSubjects;
  final bool isLoadingChapters;
  final bool isLoadingVoices;
  final bool isStaleCache;
  final String? errorMessage;

  CatalogState copyWith({
    CatalogMode? mode,
    String? contentLanguage,
    String? selectedSubjectId,
    String? selectedChapterId,
    String? selectedVoiceId,
    bool clearVoice = false,
    List<CatalogSubject>? subjects,
    List<CatalogChapter>? chapters,
    List<TeacherVoice>? voices,
    bool? isLoadingSubjects,
    bool? isLoadingChapters,
    bool? isLoadingVoices,
    bool? isStaleCache,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CatalogState(
      mode: mode ?? this.mode,
      contentLanguage: contentLanguage ?? this.contentLanguage,
      selectedSubjectId: selectedSubjectId ?? this.selectedSubjectId,
      selectedChapterId: selectedChapterId ?? this.selectedChapterId,
      selectedVoiceId: clearVoice
          ? null
          : (selectedVoiceId ?? this.selectedVoiceId),
      subjects: subjects ?? this.subjects,
      chapters: chapters ?? this.chapters,
      voices: voices ?? this.voices,
      isLoadingSubjects: isLoadingSubjects ?? this.isLoadingSubjects,
      isLoadingChapters: isLoadingChapters ?? this.isLoadingChapters,
      isLoadingVoices: isLoadingVoices ?? this.isLoadingVoices,
      isStaleCache: isStaleCache ?? this.isStaleCache,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final curriculumRepositoryProvider = Provider<CurriculumRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.environment.isProduction) {
    throw StateError(
      'DraftCurriculumRepository must not be used in production builds.',
    );
  }
  return DraftCurriculumRepository();
});

class CatalogController extends Notifier<CatalogState> {
  static const Duration cacheTtl = Duration(minutes: 5);
  final Map<String, _CachedChapterEntry> _chapterCache = {};

  @override
  CatalogState build() {
    // Reset catalog choices and in-memory cache when account changes or logs out.
    ref.watch(authControllerProvider.select((s) => s.accountId));
    _chapterCache.clear();
    return const CatalogState();
  }

  String _cacheKey({
    required String subjectId,
    required CatalogMode mode,
    required String contentLanguage,
  }) {
    final env = ref.read(appConfigProvider).environment.name;
    final account = ref.read(authControllerProvider).accountId ?? 'anon';
    return '$env|$account|${mode.name}|$contentLanguage|$subjectId';
  }

  Future<void> loadSubjects({
    String classId = '10',
    String syllabusId = 'kerala-scert',
  }) async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;
    final requestedMode = state.mode;

    state = state.copyWith(isLoadingSubjects: true, clearError: true);
    final result = await ref
        .read(curriculumRepositoryProvider)
        .fetchSubjects(
          classId: classId,
          syllabusId: syllabusId,
          mode: requestedMode,
        );

    if (coordinator.sessionGeneration != startGen ||
        state.mode != requestedMode) {
      return;
    }

    result.when(
      success: (page) {
        final published = page.items.where((s) => s.isPublished).toList();
        final nextSubjectId = published.isNotEmpty ? published.first.id : null;
        state = state.copyWith(
          subjects: published,
          selectedSubjectId: nextSubjectId,
          isLoadingSubjects: false,
          clearError: true,
        );
      },
      failure: (err) {
        state = state.copyWith(
          isLoadingSubjects: false,
          errorMessage: err.userMessage,
        );
      },
    );
  }

  Future<void> setMode(CatalogMode mode) async {
    if (state.mode == mode) return;
    state = state.copyWith(
      mode: mode,
      chapters: const [],
      voices: const [],
      clearVoice: true,
      isStaleCache: false,
      clearError: true,
    );
    await loadSubjects();
    final subjectId = state.selectedSubjectId;
    if (subjectId != null) {
      await loadChapters(subjectId);
    }
  }

  Future<void> setContentLanguage(String languageCode) async {
    if (state.contentLanguage == languageCode) return;
    state = state.copyWith(
      contentLanguage: languageCode,
      voices: const [],
      clearVoice: true,
      isStaleCache: false,
      clearError: true,
    );
    final subjectId = state.selectedSubjectId;
    if (subjectId != null) {
      await loadChapters(subjectId);
    }
  }

  Future<void> loadChapters(String subjectId) async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;
    final requestedMode = state.mode;
    final requestedLang = state.contentLanguage;
    final key = _cacheKey(
      subjectId: subjectId,
      mode: requestedMode,
      contentLanguage: requestedLang,
    );

    final cached = _chapterCache[key];
    final now = DateTime.now().toUtc();
    if (cached != null && now.difference(cached.cachedAtUtc) <= cacheTtl) {
      state = state.copyWith(
        selectedSubjectId: subjectId,
        chapters: cached.chapters,
        isLoadingChapters: false,
        isStaleCache: false,
        clearError: true,
      );
      return;
    }

    state = state.copyWith(
      selectedSubjectId: subjectId,
      isLoadingChapters: true,
      isStaleCache: false,
      clearError: true,
    );

    final result = await ref
        .read(curriculumRepositoryProvider)
        .fetchChapters(
          subjectId: subjectId,
          mode: requestedMode,
          contentLanguage: requestedLang,
        );

    if (coordinator.sessionGeneration != startGen ||
        state.mode != requestedMode ||
        state.contentLanguage != requestedLang) {
      return;
    }

    result.when(
      success: (page) {
        final published = page.items.where((c) => c.isPublished).toList();
        _chapterCache[key] = _CachedChapterEntry(
          chapters: published,
          cachedAtUtc: DateTime.now().toUtc(),
        );
        state = state.copyWith(
          chapters: published,
          selectedChapterId: published.isNotEmpty ? published.first.id : null,
          isLoadingChapters: false,
          isStaleCache: false,
          clearError: true,
        );
      },
      failure: (err) {
        if (cached != null) {
          // Serve stale cached chapters with explicit stale-cache label.
          state = state.copyWith(
            chapters: cached.chapters,
            isLoadingChapters: false,
            isStaleCache: true,
            errorMessage: err.userMessage,
          );
        } else {
          state = state.copyWith(
            isLoadingChapters: false,
            errorMessage: err.userMessage,
          );
        }
      },
    );
  }

  Future<void> loadVoicesForChapter(String chapterId) async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;
    final requestedLang = state.contentLanguage;

    state = state.copyWith(
      selectedChapterId: chapterId,
      isLoadingVoices: true,
      clearError: true,
    );

    final result = await ref
        .read(curriculumRepositoryProvider)
        .fetchTeacherVoices(
          chapterId: chapterId,
          contentLanguage: requestedLang,
        );

    if (coordinator.sessionGeneration != startGen ||
        state.contentLanguage != requestedLang) {
      return;
    }

    result.when(
      success: (voices) {
        final available = voices.where((v) => v.isAvailable).toList();
        state = state.copyWith(
          voices: available,
          selectedVoiceId: available.isNotEmpty ? available.first.id : null,
          isLoadingVoices: false,
          clearError: true,
        );
      },
      failure: (err) {
        state = state.copyWith(
          isLoadingVoices: false,
          errorMessage: err.userMessage,
        );
      },
    );
  }

  void selectVoice(String voiceId) {
    state = state.copyWith(selectedVoiceId: voiceId);
  }
}

final catalogControllerProvider =
    NotifierProvider<CatalogController, CatalogState>(CatalogController.new);
