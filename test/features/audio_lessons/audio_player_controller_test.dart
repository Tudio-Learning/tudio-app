import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/core/errors/app_exception.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/features/audio_lessons/domain/repositories/audio_playback_repository.dart';
import 'package:tudio_app/features/audio_lessons/presentation/controllers/audio_player_controller.dart';

class _MockAudioPlaybackRepository extends Mock
    implements AudioPlaybackRepository {}

void main() {
  test('seek does not inflate uniqueListenedSeconds', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final notifier = container.read(audioPlayerControllerProvider.notifier);
    await notifier.loadAndPlay(
      lessonId: 'l1',
      lessonTitle: 'Lesson 1',
      teacherLabel: 'Meera',
      languageCode: 'ml',
      contentVersion: 'v1',
    );

    notifier.onPositionTick(const Duration(seconds: 20));
    notifier.seek(const Duration(seconds: 200));
    notifier.onPositionTick(const Duration(seconds: 210));

    final state = container.read(audioPlayerControllerProvider);
    expect(state.uniqueListenedSeconds, 30);
  });

  test(
    'same-session renewal preserves userPaused intent and position',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(audioPlayerControllerProvider.notifier);
      await notifier.loadAndPlay(
        lessonId: 'l1',
        lessonTitle: 'Lesson 1',
        teacherLabel: 'Meera',
        languageCode: 'ml',
        contentVersion: 'v1',
      );
      notifier.onPositionTick(const Duration(seconds: 42));
      await notifier.pause();

      final renewed = await notifier.renewActiveSession();
      expect(renewed, isTrue);

      final state = container.read(audioPlayerControllerProvider);
      expect(state.status, PlayerLifecycleStatus.paused);
      expect(state.userPaused, isTrue);
      expect(state.position, const Duration(seconds: 42));
    },
  );

  test('token expiry during renewal transitions to expiredOrRevoked', () async {
    final repo = _MockAudioPlaybackRepository();
    when(() => repo.startPlaybackSession(lessonId: 'l1', contentVersion: 'v1'))
        .thenAnswer(
          (_) async => ApiSuccess(
            PlaybackSession(
              sessionId: 's1',
              lessonId: 'l1',
              contentVersion: 'v1',
              authorizedUri: Uri.parse('https://media.tudio.example.com/l1'),
              expiresAtUtc: DateTime.utc(2027),
            ),
          ),
        );
    when(() => repo.renewPlaybackSession(sessionId: 's1'))
        .thenAnswer((_) async => const ApiFailure(AuthException()));

    final container = ProviderContainer(
      overrides: [audioPlaybackRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final notifier = container.read(audioPlayerControllerProvider.notifier);
    await notifier.loadAndPlay(
      lessonId: 'l1',
      lessonTitle: 'Lesson 1',
      teacherLabel: 'Meera',
      languageCode: 'ml',
      contentVersion: 'v1',
    );

    final ok = await notifier.renewActiveSession();
    expect(ok, isFalse);
    expect(
      container.read(audioPlayerControllerProvider).status,
      PlayerLifecycleStatus.expiredOrRevoked,
    );
  });

  test('audioPlaybackRepositoryProvider rejects DraftAudioPlaybackRepository in production', () {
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
      () => container.read(audioPlaybackRepositoryProvider),
      throwsA(isA<Object>()),
    );
  });
}
