import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/core/errors/app_exception.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/features/daily_gk/domain/entities/gk_entities.dart';
import 'package:tudio_app/features/daily_gk/domain/repositories/daily_gk_repository.dart';
import 'package:tudio_app/features/daily_gk/presentation/controllers/daily_gk_controller.dart';
import 'package:tudio_app/features/daily_gk/presentation/screens/explore_landing_screen.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

class _EmptyManifestAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    if (key == 'AssetManifest.bin') {
      return const StandardMessageCodec().encodeMessage(
        <String, List<Object>>{},
      )!;
    }
    throw FlutterError('Unable to load asset: $key');
  }
}

class _FakeDailyGkRepository implements DailyGkRepository {
  _FakeDailyGkRepository({this.error});

  final AppException? error;

  @override
  Future<ApiResult<List<GkItem>>> fetchDailyGk({
    required String languageCode,
  }) async {
    if (error != null) return ApiFailure(error!);
    return const ApiSuccess([]);
  }

  @override
  Future<ApiResult<void>> toggleBookmark({required String itemId}) async =>
      const ApiSuccess(null);
}

AppConfig _devConfig({bool dailyGk = true}) => AppConfig(
  environment: AppEnvironment.development,
  apiBaseUrl: 'https://dev-api.tudio.example.com',
  apiVersionPrefix: '/api/v1',
  featureFlags: FeatureFlags.february2027Defaults().copyWith(dailyGk: dailyGk),
  enableVerboseLogging: false,
  connectTimeout: const Duration(seconds: 5),
  receiveTimeout: const Duration(seconds: 5),
);

Future<void> _loadInterFonts() async {
  final loader = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-ExtraBold.ttf'));
  await loader.load();
}

Widget _buildGkApp({
  Locale locale = const Locale('en'),
  DailyGkRepository? repository,
  bool dailyGkEnabled = true,
  ValueChanged<GkItem>? onArticleTap,
  bool emptyAssetManifest = false,
  MediaQueryData? mediaQueryData,
}) {
  Widget home = ExploreLandingScreen(onArticleTap: onArticleTap);
  if (mediaQueryData != null) {
    home = MediaQuery(data: mediaQueryData, child: home);
  }
  Widget app = ProviderScope(
    key: UniqueKey(),
    overrides: [
      appConfigProvider.overrideWithValue(_devConfig(dailyGk: dailyGkEnabled)),
      if (repository != null)
        dailyGkRepositoryProvider.overrideWithValue(repository),
    ],
    child: MaterialApp(
      theme: AppTheme.forLocale(locale),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      home: Localizations(
        locale: locale,
        delegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        child: home,
      ),
    ),
  );
  if (emptyAssetManifest) {
    app = DefaultAssetBundle(bundle: _EmptyManifestAssetBundle(), child: app);
  }
  return app;
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadInterFonts();
  });

  group('ExploreLandingScreen (14 · Daily GK)', () {
    testWidgets('at 390x844 with 47/34 safe area matches Figma rects', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(_buildGkApp());
      await tester.pump();
      await tester.pumpAndSettle();

      const tol = 1.5;
      final mismatches = <String>[];
      final rows = <String>['Element | Expected | Actual | Diff'];

      void check(String name, double actual, double expected) {
        final diff = (actual - expected).abs();
        rows.add(
          '$name | ${expected.toStringAsFixed(1)} | '
          '${actual.toStringAsFixed(1)} | ${diff.toStringAsFixed(2)}',
        );
        if (diff > tol) {
          mismatches.add(
            '$name: expected ${expected.toStringAsFixed(1)}, '
            'actual ${actual.toStringAsFixed(1)} (diff ${diff.toStringAsFixed(2)})',
          );
        }
      }

      Rect rectOf(String key) => tester.getRect(find.byKey(ValueKey(key)));

      final hero = rectOf('gk-hero-card');
      check('hero.left', hero.left, 20);
      check('hero.top', hero.top, 96);
      check('hero.width', hero.width, 350);
      check('hero.height', hero.height, 112);

      final heroTitle = rectOf('gk-hero-title');
      check('heroTitle.leftRel', heroTitle.left - hero.left, 20);

      final art = rectOf('gk-hero-art');
      check('art.centerXRel', art.center.dx - hero.left, 289.5);
      check('art.centerYRel', art.center.dy - hero.top, 61.8);

      final article = rectOf('gk-article-card');
      check('article.left', article.left, 20);
      check('article.top', article.top, 228);
      check('article.width', article.width, 350);
      check('article.height', article.height, 405);

      final img = rectOf('gk-article-image');
      check('img.left', img.left, 21);
      check('img.top', img.top, 229);
      check('img.width', img.width, 348);
      check('img.height', img.height, 230);

      final articleTitle = rectOf('gk-article-title');
      check('articleTitle.left', articleTitle.left, 40);

      final takeaway = rectOf('gk-takeaway-card');
      check('takeaway.left', takeaway.left, 20);
      check('takeaway.top', takeaway.top, 645);
      check('takeaway.width', takeaway.width, 350);
      check('takeaway.height', takeaway.height, 100);

      final takeawayBody = rectOf('gk-takeaway-body');
      check('takeawayBody.left', takeawayBody.left, 36);

      check('gap.heroToArticle', article.top - hero.bottom, 20);
      check('gap.articleToTakeaway', takeaway.top - article.bottom, 12);

      debugPrint(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));
    });

    testWidgets('shows keyed fallbacks when asset manifest is empty', (
      tester,
    ) async {
      await tester.pumpWidget(_buildGkApp(emptyAssetManifest: true));
      await tester.pump();
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('gk-hero-art-fallback')), findsOne);
      expect(find.byKey(const ValueKey('gk-article-image-fallback')), findsOne);
    });

    testWidgets('handles tap, empty, error, and disabled flag states', (
      tester,
    ) async {
      GkItem? tapped;
      await tester.pumpWidget(_buildGkApp(onArticleTap: (i) => tapped = i));
      await tester.pump();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('gk-article-card')));
      expect(tapped?.id, 'gk-1');

      await tester.pumpWidget(
        _buildGkApp(repository: _FakeDailyGkRepository()),
      );
      await tester.pump();
      await tester.pumpAndSettle();
      expect(find.text('No Daily GK items published.'), findsOneWidget);

      await tester.pumpWidget(
        _buildGkApp(
          repository: _FakeDailyGkRepository(
            error: const NetworkException(
              userMessage: 'Could not load GK.',
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pumpAndSettle();
      expect(find.text('Could not load GK.'), findsOneWidget);

      await tester.pumpWidget(_buildGkApp(dailyGkEnabled: false));
      await tester.pump();
      await tester.pumpAndSettle();
      expect(find.text('Daily GK is unavailable right now.'), findsOneWidget);
    });

    testWidgets('renders without overflow in 360x640, 390x500, 1.5x, en & ml', (
      tester,
    ) async {
      for (final size in const [Size(360, 640), Size(390, 500)]) {
        for (final locale in AppLocalizations.supportedLocales) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          await tester.pumpWidget(
            _buildGkApp(
              locale: locale,
              mediaQueryData: MediaQueryData(
                size: size,
                textScaler: const TextScaler.linear(1.5),
              ),
            ),
          );
          await tester.pump();
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      }
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  });
}
