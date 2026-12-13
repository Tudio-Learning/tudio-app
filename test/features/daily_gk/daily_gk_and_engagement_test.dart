import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/app/router/deep_link_validator.dart';
import 'package:tudio_app/app/router/route_names.dart';
import 'package:tudio_app/features/daily_gk/presentation/controllers/daily_gk_controller.dart';
import 'package:tudio_app/features/progress/domain/share_card_builder.dart';

void main() {
  test('DailyGkController loads items and toggles bookmark', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final notifier = container.read(dailyGkControllerProvider.notifier);
    await notifier.load();

    expect(container.read(dailyGkControllerProvider).items.length, 1);
    expect(
      container.read(dailyGkControllerProvider).items.single.isBookmarked,
      isFalse,
    );

    await notifier.toggleBookmark('gk-1');
    expect(
      container.read(dailyGkControllerProvider).items.single.isBookmarked,
      isTrue,
    );
  });

  test('ProgressShareCardBuilder omits PII and formats aggregate stats', () {
    final card = ProgressShareCardBuilder.build(
      classLevel: 10,
      lessonsCompleted: 12,
      testsCompleted: 5,
    );

    expect(card.shareText, contains('Class 10'));
    expect(card.shareText, contains('12 lessons'));
    expect(card.shareText, contains('5 tests'));
    expect(card.shareText, isNot(contains('+91')));
  });

  test('DeepLinkValidator rejects external schemes and unknown routes', () {
    expect(
      DeepLinkValidator.sanitizeTarget(
        Uri.parse('https://evil.example.com/phish'),
      ),
      RoutePaths.home,
    );
    expect(
      DeepLinkValidator.sanitizeTarget(Uri.parse('tudio://app/unknown/path')),
      RoutePaths.home,
    );
    expect(
      DeepLinkValidator.sanitizeTarget(Uri.parse('tudio://app/learn/subjects')),
      RoutePaths.subjectList,
    );
  });

  test(
    'dailyGkRepositoryProvider rejects DraftDailyGkRepository in production',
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
        () => container.read(dailyGkRepositoryProvider),
        throwsA(isA<Object>()),
      );
    },
  );
}
