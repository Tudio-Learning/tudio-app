import 'dart:ui';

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
import 'package:tudio_app/design_system/components/app_primary_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/features/profile/presentation/controllers/personal_setup_controller.dart';
import 'package:tudio_app/features/profile/presentation/screens/academic_setup_screen.dart';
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

class _SeededAcademicNotifier extends PersonalSetupNotifier {
  _SeededAcademicNotifier(this._seed);

  final PersonalSetupState _seed;

  @override
  PersonalSetupState build() => _seed;
}

AppConfig _configWithFlags(FeatureFlags flags) {
  return AppConfig(
    environment: AppEnvironment.development,
    apiBaseUrl: 'https://dev-api.tudio.example.com',
    apiVersionPrefix: '/api/v1',
    featureFlags: flags,
    enableVerboseLogging: false,
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 5),
  );
}

Widget _buildAcademicApp({
  Locale locale = const Locale('en'),
  PersonalSetupState? seededState,
  FeatureFlags? flags,
  bool useEmptyAssetManifest = false,
  MediaQueryData? mediaQueryData,
}) {
  final overrides = [
    appConfigProvider.overrideWithValue(
      _configWithFlags(flags ?? FeatureFlags.february2027Defaults()),
    ),
    if (seededState != null)
      personalSetupProvider.overrideWith(
        () => _SeededAcademicNotifier(seededState),
      ),
  ];

  final router = GoRouter(
    initialLocation: RoutePaths.onboardingSyllabus,
    routes: [
      GoRoute(
        path: RoutePaths.onboardingGender,
        builder: (context, state) =>
            const Scaffold(body: SizedBox(key: ValueKey('gender-route'))),
      ),
      GoRoute(
        path: RoutePaths.onboardingSyllabus,
        builder: (context, state) {
          Widget screen = const AcademicSetupScreen();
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
      GoRoute(
        path: RoutePaths.onboardingLanguage,
        builder: (context, state) =>
            const Scaffold(body: SizedBox(key: ValueKey('language-route'))),
      ),
    ],
  );

  Widget app = ProviderScope(
    overrides: overrides,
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

  group('AcademicSetupScreen', () {
    testWidgets('renders localized strings in en and ml', (tester) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await tester.pumpWidget(_buildAcademicApp(locale: locale));
        await tester.pumpAndSettle();

        expect(find.text('Set up your profile'), findsOneWidget);
        expect(find.text('STEP 2 / 2'), findsOneWidget);
        expect(find.text('YOUR CURRICULUM'), findsOneWidget);
        expect(find.text('Choose your\nlearning path'), findsOneWidget);
        expect(find.text('Personalize your study experience.'), findsOneWidget);
        expect(find.text('Syllabus'), findsOneWidget);
        expect(find.text('Kerala State Syllabus'), findsOneWidget);
        expect(find.text('Tamil Nadu State Board'), findsOneWidget);
        expect(find.text('Select your class'), findsOneWidget);
        expect(find.text('Start learning'), findsOneWidget);
        expect(find.byKey(const ValueKey('academic-hero-art')), findsOneWidget);
        expect(
          find.byKey(const ValueKey('curriculum-hero-fallback')),
          findsNothing,
        );
      }
    });

    testWidgets('shows hero fallback when asset manifest is empty', (
      tester,
    ) async {
      await tester.pumpWidget(_buildAcademicApp(useEmptyAssetManifest: true));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('curriculum-hero-fallback')),
        findsOneWidget,
      );
    });

    testWidgets('enforces Feb 2027 flags and navigates to onboardingLanguage', (
      tester,
    ) async {
      await tester.pumpWidget(_buildAcademicApp());
      await tester.pumpAndSettle();

      var startSemantics = tester.getSemantics(find.byType(AppPrimaryButton));
      expect(startSemantics.flagsCollection.isButton, isTrue);
      expect(startSemantics.flagsCollection.isEnabled, Tristate.isFalse);

      // June-only options stay disabled in Feb 2027.
      final tnSemantics = tester.getSemantics(
        find.byKey(const ValueKey('academic-syllabus-tn')),
      );
      expect(tnSemantics.flagsCollection.isEnabled, Tristate.isFalse);

      final class8Semantics = tester.getSemantics(
        find.byKey(const ValueKey('academic-class-8')),
      );
      expect(class8Semantics.flagsCollection.isEnabled, Tristate.isFalse);

      await tester.tap(find.byKey(const ValueKey('academic-syllabus-kerala')));
      await tester.pump();
      await tester.ensureVisible(
        find.byKey(const ValueKey('academic-class-10')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('academic-class-10')));
      await tester.pump();

      final keralaSemantics = tester.getSemantics(
        find.byKey(const ValueKey('academic-syllabus-kerala')),
      );
      expect(keralaSemantics.flagsCollection.isSelected, Tristate.isTrue);

      final class10Semantics = tester.getSemantics(
        find.byKey(const ValueKey('academic-class-10')),
      );
      expect(class10Semantics.flagsCollection.isSelected, Tristate.isTrue);

      startSemantics = tester.getSemantics(find.byType(AppPrimaryButton));
      expect(startSemantics.flagsCollection.isEnabled, Tristate.isTrue);

      await tester.tap(find.byKey(const ValueKey('academic-start-button')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('language-route')), findsOneWidget);
    });

    testWidgets('allows June 2027 options when flags are enabled', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildAcademicApp(flags: FeatureFlags.june2027Defaults()),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('academic-syllabus-tn')));
      await tester.pump();
      await tester.ensureVisible(
        find.byKey(const ValueKey('academic-class-8')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('academic-class-8')));
      await tester.pump();

      final tnSemantics = tester.getSemantics(
        find.byKey(const ValueKey('academic-syllabus-tn')),
      );
      expect(tnSemantics.flagsCollection.isSelected, Tristate.isTrue);

      final class8Semantics = tester.getSemantics(
        find.byKey(const ValueKey('academic-class-8')),
      );
      expect(class8Semantics.flagsCollection.isSelected, Tristate.isTrue);
    });

    testWidgets('renders without overflow at 1.5x scale and 390x500 window', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 500);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _buildAcademicApp(
          mediaQueryData: const MediaQueryData(
            size: Size(390, 500),
            textScaler: TextScaler.linear(1.5),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('academic-hero-card')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('academic-start-button')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('at 390x844 with 47/34 safe area matches Figma layout', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(
        _buildAcademicApp(
          seededState: const PersonalSetupState(
            syllabus: syllabusKerala,
            classLevel: 10,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final backCircleRect = tester.getRect(
        find.descendant(
          of: find.byKey(const ValueKey('academic-back-button')),
          matching: find.byType(Container),
        ),
      );
      final titleRect = tester.getRect(
        find.byKey(const ValueKey('academic-bar-title')),
      );
      final badgeRect = tester.getRect(
        find.byKey(const ValueKey('academic-step-badge')),
      );
      final progressSegments = tester
          .widgetList<Container>(
            find.descendant(
              of: find.byKey(const ValueKey('academic-progress')),
              matching: find.byType(Container),
            ),
          )
          .toList();
      final seg1Rect = tester.getRect(find.byWidget(progressSegments[0]));
      final seg2Rect = tester.getRect(find.byWidget(progressSegments[1]));
      final heroRect = tester.getRect(
        find.byKey(const ValueKey('academic-hero-card')),
      );
      final keralaRect = tester.getRect(
        find.byKey(const ValueKey('academic-syllabus-kerala')),
      );
      final tnRect = tester.getRect(
        find.byKey(const ValueKey('academic-syllabus-tn')),
      );
      final tile8Rect = tester.getRect(
        find.byKey(const ValueKey('academic-class-8')),
      );
      final tile9Rect = tester.getRect(
        find.byKey(const ValueKey('academic-class-9')),
      );
      final tile10Rect = tester.getRect(
        find.byKey(const ValueKey('academic-class-10')),
      );
      final tile11Rect = tester.getRect(
        find.byKey(const ValueKey('academic-class-11')),
      );
      final tile12Rect = tester.getRect(
        find.byKey(const ValueKey('academic-class-12')),
      );
      final startRect = tester.getRect(
        find.byKey(const ValueKey('academic-start-button')),
      );

      final checks = <(String, double, double)>[
        ('back.left', backCircleRect.left, 20),
        ('back.top', backCircleRect.top, 43),
        ('back.width', backCircleRect.width, 40),
        ('back.height', backCircleRect.height, 40),
        ('title.left', titleRect.left, 72),
        ('badge.right', badgeRect.right, 370),
        ('badge.height', badgeRect.height, 30),
        ('progress.left', seg1Rect.left, 20),
        ('progress.right', seg2Rect.right, 370),
        ('progress.gap', seg2Rect.left - seg1Rect.right, 7),
        ('hero.left', heroRect.left, 20),
        ('hero.top', heroRect.top, 121),
        ('hero.width', heroRect.width, 350),
        ('hero.height', heroRect.height, 154),
        ('kerala.top', keralaRect.top, 332),
        ('kerala.width', keralaRect.width, 350),
        ('kerala.height', keralaRect.height, 80),
        ('tn.top', tnRect.top, 423),
        ('tn.width', tnRect.width, 350),
        ('tn.height', tnRect.height, 65),
        ('tile8.left', tile8Rect.left, 20),
        ('tile8.top', tile8Rect.top, 550),
        ('tile8.width', tile8Rect.width, 110),
        ('tile8.height', tile8Rect.height, 84),
        ('tile9.left', tile9Rect.left, 140),
        ('tile10.left', tile10Rect.left, 260),
        ('tile11.left', tile11Rect.left, 80),
        ('tile11.top', tile11Rect.top, 644),
        ('tile12.left', tile12Rect.left, 200),
        ('tile11.top-tile8.bottom', tile11Rect.top - tile8Rect.bottom, 10),
        ('start.left', startRect.left, 20),
        ('start.top', startRect.top, 752),
        ('start.width', startRect.width, 350),
        ('start.height', startRect.height, 54),
      ];

      final failures = <String>[];
      for (final (name, actual, expected) in checks) {
        final diff = (actual - expected).abs();
        if (diff > 1.5) {
          failures.add(
            '$name: expected $expected, actual $actual (diff $diff)',
          );
        }
      }
      expect(failures, isEmpty, reason: failures.join('\n'));
    });
  });
}
