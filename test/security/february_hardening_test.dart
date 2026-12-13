import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/features/assessments/presentation/controllers/test_attempt_controller.dart';
import 'package:tudio_app/features/audio_lessons/presentation/controllers/audio_player_controller.dart';
import 'package:tudio_app/features/authentication/presentation/controllers/auth_controller.dart';
import 'package:tudio_app/features/curriculum/presentation/controllers/catalog_controller.dart';
import 'package:tudio_app/features/daily_gk/presentation/controllers/daily_gk_controller.dart';
import 'package:tudio_app/features/downloads/presentation/controllers/downloads_controller.dart';
import 'package:tudio_app/features/home/presentation/controllers/home_controller.dart';
import 'package:tudio_app/features/notes/presentation/controllers/notes_controller.dart';
import 'package:tudio_app/features/profile/presentation/controllers/profile_controller.dart';

void main() {
  test('February 2027 defaults keep all June-only flags disabled', () {
    final flags = FeatureFlags.february2027Defaults();

    expect(flags.class10FreeRevision, isTrue);
    expect(flags.audioLessons, isTrue);
    expect(flags.notes, isTrue);
    expect(flags.chapterMockTests, isTrue);
    expect(flags.subjectRevisionTests, isTrue);
    expect(flags.dailyGk, isTrue);
    expect(flags.downloads, isTrue);

    expect(flags.videoLessons, isFalse);
    expect(flags.subscriptions, isFalse);
    expect(flags.payments, isFalse);
    expect(flags.classes8To12, isFalse);
    expect(flags.multipleSyllabuses, isFalse);
    expect(flags.streamSelection, isFalse);
  });

  test(
    'all Draft/Mock repository providers throw in AppEnvironment.production',
    () {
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
        () => container.read(homeRepositoryProvider),
        throwsA(isA<Object>()),
      );
      expect(
        () => container.read(authRepositoryProvider),
        throwsA(isA<Object>()),
      );
      expect(
        () => container.read(profileRepositoryProvider),
        throwsA(isA<Object>()),
      );
      expect(
        () => container.read(curriculumRepositoryProvider),
        throwsA(isA<Object>()),
      );
      expect(
        () => container.read(audioPlaybackRepositoryProvider),
        throwsA(isA<Object>()),
      );
      expect(
        () => container.read(notesRepositoryProvider),
        throwsA(isA<Object>()),
      );
      expect(
        () => container.read(offlineDownloadsRepositoryProvider),
        throwsA(isA<Object>()),
      );
      expect(
        () => container.read(assessmentRepositoryProvider),
        throwsA(isA<Object>()),
      );
      expect(
        () => container.read(dailyGkRepositoryProvider),
        throwsA(isA<Object>()),
      );
    },
  );
}
