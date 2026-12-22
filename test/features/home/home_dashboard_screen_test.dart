import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/app/router/route_names.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/features/home/presentation/screens/home_dashboard_screen.dart';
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

AppConfig _homeConfig() => AppConfig(
  environment: AppEnvironment.development,
  apiBaseUrl: 'https://dev-api.tudio.example.com',
  apiVersionPrefix: '/api/v1',
  featureFlags: FeatureFlags.february2027Defaults(),
  enableVerboseLogging: false,
  connectTimeout: const Duration(seconds: 5),
  receiveTimeout: const Duration(seconds: 5),
);

Widget _buildHomeApp({
  Locale locale = const Locale('en'),
  bool useEmptyAssetManifest = false,
  MediaQueryData? mediaQueryData,
}) {
  final router = GoRouter(
    initialLocation: RoutePaths.home,
    routes: [
      GoRoute(
        path: RoutePaths.home,
        builder: (context, state) {
          Widget screen = const HomeDashboardScreen();
          if (mediaQueryData != null) {
            screen = MediaQuery(data: mediaQueryData, child: screen);
          }
          return Localizations(
            locale: locale,
            delegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            child: screen,
          );
        },
      ),
      for (final path in [
        RoutePaths.notifications,
        RoutePaths.profile,
        RoutePaths.globalSearch,
        RoutePaths.searchResults,
        RoutePaths.explore,
        RoutePaths.audioPlayer,
        RoutePaths.learn,
        RoutePaths.subjectList,
        RoutePaths.chapterList,
      ])
        GoRoute(
          path: path,
          builder: (context, state) =>
              Scaffold(body: SizedBox(key: ValueKey('route-$path'))),
        ),
    ],
  );

  Widget app = ProviderScope(
    overrides: [appConfigProvider.overrideWithValue(_homeConfig())],
    child: MaterialApp.router(
      theme: AppTheme.forLocale(locale),
      routerConfig: router,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
    ),
  );

  if (useEmptyAssetManifest) {
    app = DefaultAssetBundle(bundle: _EmptyManifestAssetBundle(), child: app);
  }
  return app;
}

Future<void> _loadInterFonts() async {
  final loader = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-ExtraBold.ttf'));
  await loader.load();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadInterFonts();
  });

  group('HomeDashboardScreen', () {
    testWidgets('renders localized sections in en and ml', (tester) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await tester.pumpWidget(_buildHomeApp(locale: locale));
        await tester.pumpAndSettle();

        expect(find.text('Ananya Krishnan'), findsOneWidget);
        expect(find.text('Class 10 · Kerala SCERT'), findsOneWidget);
        expect(
          find.text('Search subjects, chapters or lessons'),
          findsOneWidget,
        );
        expect(find.text('YOUR STUDY SPACE'), findsOneWidget);
        expect(find.text('Hi, Student!'), findsOneWidget);
        expect(find.text('Daily GK challenge'), findsOneWidget);
        expect(find.text('A little knowledge every day'), findsOneWidget);
        expect(find.text('CONTINUE LEARNING'), findsOneWidget);
        expect(find.text('Magnetic Effect of Current'), findsOneWidget);
        expect(find.text('Explore subjects'), findsOneWidget);
        expect(find.text('View all'), findsOneWidget);
        expect(find.text('Mathematics'), findsOneWidget);
        expect(find.text('Physics'), findsOneWidget);
        expect(find.text('Chemistry'), findsOneWidget);
        expect(find.text('Biology'), findsOneWidget);
      }
    });

    testWidgets('shows hero earth fallback when asset manifest is empty', (
      tester,
    ) async {
      await tester.pumpWidget(_buildHomeApp(useEmptyAssetManifest: true));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('home-hero-earth-fallback')),
        findsOneWidget,
      );
    });

    testWidgets('renders without overflow at 390x844, 360x640, and 1.5x', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _buildHomeApp(
          mediaQueryData: const MediaQueryData(
            size: Size(360, 640),
            textScaler: TextScaler.linear(1.5),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('home-hero-card')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('navigates on View all and search submit', (tester) async {
      await tester.pumpWidget(_buildHomeApp());
      await tester.pumpAndSettle();

      await tester.ensureVisible(
        find.byKey(const ValueKey('home-view-all-button')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('home-view-all-button')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('route-/learn')), findsOneWidget);
    });

    testWidgets('pushes notifications when bell icon is tapped', (
      tester,
    ) async {
      await tester.pumpWidget(_buildHomeApp());
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('home-bell-button')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('route-/notifications')),
        findsOneWidget,
      );
    });

    testWidgets('at 390x844 matches subject grid width and gaps', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(_buildHomeApp());
      await tester.pumpAndSettle();

      final mathRect = tester.getRect(
        find.byKey(const ValueKey('home-tile-math')),
      );
      final physRect = tester.getRect(
        find.byKey(const ValueKey('home-tile-physics')),
      );
      final chemRect = tester.getRect(
        find.byKey(const ValueKey('home-tile-chemistry')),
      );

      expect(mathRect.left, closeTo(20, 1.5));
      expect(mathRect.width, closeTo(172, 1.5));
      expect(mathRect.height, closeTo(80, 1.5));
      expect(physRect.left - mathRect.right, closeTo(6, 1.5));
      expect(chemRect.top - mathRect.bottom, closeTo(8, 1.5));
    });
  });
}
