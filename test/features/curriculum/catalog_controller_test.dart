import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/core/errors/app_exception.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/features/curriculum/domain/entities/catalog_entities.dart';
import 'package:tudio_app/features/curriculum/domain/repositories/curriculum_repository.dart';
import 'package:tudio_app/features/curriculum/presentation/controllers/catalog_controller.dart';

class _MockCurriculumRepository extends Mock implements CurriculumRepository {}

void main() {
  test(
    'switches between Normal and Revision modes and loads chapters',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(catalogControllerProvider.notifier);
      await notifier.loadSubjects();

      expect(container.read(catalogControllerProvider).subjects.length, 3);

      await notifier.setMode(CatalogMode.revision);
      final state = container.read(catalogControllerProvider);
      expect(state.mode, CatalogMode.revision);
      expect(state.subjects.first.title, contains('Revision'));
      expect(state.chapters.single.revisionScopeLabel, 'Chapters 1–3 Combined');
    },
  );

  test('loads variable teacher voices (< 5) per chapter language', () async {
    final repo = _MockCurriculumRepository();
    when(
      () => repo.fetchTeacherVoices(
        chapterId: 'ch-1',
        contentLanguage: 'ml',
      ),
    ).thenAnswer(
      (_) async => const ApiSuccess([
        TeacherVoice(
          id: 'voice-ml-1',
          displayName: 'Meera Teacher (ML)',
          shortName: 'Meera',
          languageCode: 'ml',
          durationSeconds: 765,
          style: TeacherVoiceStyle.clearAndCalm,
          tone: TeacherVoiceTone.lime,
        ),
        TeacherVoice(
          id: 'voice-ml-2',
          displayName: 'Arun Sir (ML)',
          shortName: 'Arun',
          languageCode: 'ml',
          durationSeconds: 690,
          style: TeacherVoiceStyle.storyLed,
          tone: TeacherVoiceTone.peach,
        ),
      ]),
    );
    when(
      () => repo.fetchTeacherVoices(
        chapterId: 'ch-1',
        contentLanguage: 'en',
      ),
    ).thenAnswer(
      (_) async => const ApiSuccess([
        TeacherVoice(
          id: 'voice-en-1',
          displayName: 'Lakshmi Teacher (EN)',
          shortName: 'Lakshmi',
          languageCode: 'en',
          durationSeconds: 800,
          style: TeacherVoiceStyle.examFocus,
          tone: TeacherVoiceTone.violet,
        ),
      ]),
    );

    final container = ProviderContainer(
      overrides: [curriculumRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final notifier = container.read(catalogControllerProvider.notifier);
    await notifier.loadVoicesForChapter('ch-1');
    expect(container.read(catalogControllerProvider).voices.length, 2);

    await notifier.setContentLanguage('en');
    await notifier.loadVoicesForChapter('ch-1');
    expect(container.read(catalogControllerProvider).voices.length, 1);
  });

  test(
    'late chapter response for old language does not overwrite newer selection',
    () async {
      final repo = _MockCurriculumRepository();
      final mlCompleter = Completer<ApiResult<PaginatedPage<CatalogChapter>>>();

      when(
        () => repo.fetchSubjects(
          classId: any(named: 'classId'),
          syllabusId: any(named: 'syllabusId'),
          mode: CatalogMode.normal,
        ),
      ).thenAnswer(
        (_) async => const ApiSuccess(
          PaginatedPage(
            items: [
              CatalogSubject(id: 's1', title: 'Physics', contentVersion: 'v1'),
            ],
            page: 1,
            hasMore: false,
          ),
        ),
      );
      when(
        () => repo.fetchChapters(
          subjectId: 's1',
          mode: CatalogMode.normal,
          contentLanguage: 'ml',
        ),
      ).thenAnswer((_) => mlCompleter.future);
      when(
        () => repo.fetchChapters(
          subjectId: 's1',
          mode: CatalogMode.normal,
          contentLanguage: 'en',
        ),
      ).thenAnswer(
        (_) async => const ApiSuccess(
          PaginatedPage(
            items: [
              CatalogChapter(
                id: 'ch-en',
                subjectId: 's1',
                title: 'English Chapter',
                contentVersion: 'v1',
                availableLanguages: ['en'],
              ),
            ],
            page: 1,
            hasMore: false,
          ),
        ),
      );

      final container = ProviderContainer(
        overrides: [curriculumRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(catalogControllerProvider.notifier);
      await notifier.loadSubjects();

      final mlFuture = notifier.loadChapters('s1');
      await notifier.setContentLanguage('en');

      mlCompleter.complete(
        const ApiSuccess(
          PaginatedPage(
            items: [
              CatalogChapter(
                id: 'ch-ml',
                subjectId: 's1',
                title: 'Stale Malayalam Chapter',
                contentVersion: 'v1',
                availableLanguages: ['ml'],
              ),
            ],
            page: 1,
            hasMore: false,
          ),
        ),
      );
      await mlFuture;

      final state = container.read(catalogControllerProvider);
      expect(state.contentLanguage, 'en');
      expect(state.chapters.single.id, 'ch-en');
    },
  );

  test('curriculumRepositoryProvider rejects DraftCurriculumRepository in production', () {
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
      () => container.read(curriculumRepositoryProvider),
      throwsA(isA<Object>()),
    );
  });

  test('handles chapter load failure cleanly with errorMessage', () async {
    final repo = _MockCurriculumRepository();
    when(
      () => repo.fetchChapters(
        subjectId: 's1',
        mode: CatalogMode.normal,
        contentLanguage: 'ml',
      ),
    ).thenAnswer((_) async => const ApiFailure(NetworkException()));

    final container = ProviderContainer(
      overrides: [curriculumRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    await container.read(catalogControllerProvider.notifier).loadChapters('s1');
    final state = container.read(catalogControllerProvider);
    expect(state.chapters, isEmpty);
    expect(state.errorMessage, isNotNull);
  });
}
