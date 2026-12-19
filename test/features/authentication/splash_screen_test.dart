import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/features/authentication/presentation/screens/splash_screen.dart';
import 'package:tudio_app/features/authentication/presentation/screens/splash_timeline.dart';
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

Widget _buildSplashApp({
  Locale locale = const Locale('en'),
  bool disableAnimations = false,
  bool useEmptyAssetManifest = false,
}) {
  final app = MaterialApp(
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
      child: MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: const SplashScreen(),
      ),
    ),
  );

  if (!useEmptyAssetManifest) {
    return app;
  }

  return DefaultAssetBundle(bundle: _EmptyManifestAssetBundle(), child: app);
}

void main() {
  const iconKey = ValueKey('splash-icon');
  const wordmarkKey = ValueKey('splash-wordmark');
  const iconTransitionKey = ValueKey('splash-icon-transition');
  const wordmarkTransitionKey = ValueKey('splash-wordmark-transition');
  const iconFallbackKey = ValueKey('splash-icon-fallback');
  const headphonesKey = ValueKey('splash-headphones');
  const headphonesFallbackKey = ValueKey('splash-headphones-fallback');

  group('Splash timeline sampler', () {
    test('samples headphones, atmosphere, and afterglow keyframes', () {
      expect(sampleSplashAt(0).headphonesOpacity, closeTo(0.16, 0.01));
      expect(sampleSplashAt(340).headphonesOpacity, closeTo(1.0, 0.01));
      expect(sampleSplashAt(1780).headphonesOpacity, closeTo(1.0, 0.01));
      expect(sampleSplashAt(2350).headphonesOpacity, closeTo(0.0, 0.01));

      expect(sampleSplashAt(0).atmosphereOpacity, closeTo(0.36, 0.01));
      expect(sampleSplashAt(780).atmosphereOpacity, closeTo(1.0, 0.01));
      expect(sampleSplashAt(3650).atmosphereOpacity, closeTo(0.72, 0.01));

      expect(sampleSplashAt(2030).afterglowOpacity, closeTo(0.0, 0.01));
      expect(sampleSplashAt(2600).afterglowOpacity, closeTo(0.85, 0.01));
      expect(sampleSplashAt(3650).afterglowOpacity, closeTo(0.42, 0.01));
      expect(sampleSplashAt(3650).afterglowScale, closeTo(1.0, 0.01));
    });

    test('samples icon and wordmark entrance keyframes', () {
      final at2180 = sampleSplashAt(2180);
      expect(at2180.iconOpacity, closeTo(0.0, 0.01));
      expect(at2180.iconScale, closeTo(0.84, 0.01));

      final at2710 = sampleSplashAt(2710);
      expect(at2710.iconOpacity, closeTo(1.0, 0.01));
      expect(sampleSplashAt(2780).iconScale, closeTo(1.0, 0.01));

      final at2510 = sampleSplashAt(2510);
      expect(at2510.wordmarkOpacity, closeTo(0.0, 0.01));
      expect(at2510.wordmarkTranslateY, closeTo(7.0, 0.01));

      final at2990 = sampleSplashAt(2990);
      expect(at2990.wordmarkOpacity, closeTo(1.0, 0.01));
      expect(sampleSplashAt(3040).wordmarkTranslateY, closeTo(0.0, 0.01));
    });

    test('samples all 6 signals and 26 particles cleanly', () {
      expect(splashSignals, hasLength(6));
      expect(splashParticles, hasLength(26));

      expect(sampleSignalAt(splashSignals.first, 0).opacity, 0.0);
      expect(
        sampleSignalAt(splashSignals.first, 900).opacity,
        greaterThan(0.5),
      );
      expect(sampleSignalAt(splashSignals.first, 3650).opacity, 0.0);

      expect(sampleParticleAt(splashParticles.first, 0).opacity, 0.0);
      expect(
        sampleParticleAt(splashParticles.first, 2000).opacity,
        greaterThan(0.3),
      );
      expect(sampleParticleAt(splashParticles.first, 3650).opacity, 0.0);
    });
  });

  group('SplashScreen', () {
    testWidgets('animates across 300ms, 2200ms, 2600ms, and 3650ms', (
      tester,
    ) async {
      await tester.pumpWidget(_buildSplashApp());
      // Settle Localizations Future.wait and rebuild SplashScreen.
      await tester.pump();
      await tester.pump();

      // At 300ms: headphones visible; icon & wordmark still at 0 opacity.
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byKey(headphonesKey), findsOneWidget);
      final iconOp300 = tester.widget<Opacity>(
        find.descendant(
          of: find.byKey(iconTransitionKey),
          matching: find.byType(Opacity),
        ),
      );
      final wordmarkOp300 = tester.widget<Opacity>(
        find.descendant(
          of: find.byKey(wordmarkTransitionKey),
          matching: find.byType(Opacity),
        ),
      );
      expect(iconOp300.opacity, 0.0);
      expect(wordmarkOp300.opacity, 0.0);

      // At 2200ms (past 2180ms): icon opacity > 0, wordmark still 0.
      await tester.pump(const Duration(milliseconds: 1900));
      final iconOp2200 = tester.widget<Opacity>(
        find.descendant(
          of: find.byKey(iconTransitionKey),
          matching: find.byType(Opacity),
        ),
      );
      final wordmarkOp2200 = tester.widget<Opacity>(
        find.descendant(
          of: find.byKey(wordmarkTransitionKey),
          matching: find.byType(Opacity),
        ),
      );
      expect(iconOp2200.opacity, greaterThan(0.0));
      expect(wordmarkOp2200.opacity, 0.0);

      // At 2600ms (past 2510ms): wordmark opacity > 0.
      await tester.pump(const Duration(milliseconds: 400));
      final wordmarkOp2600 = tester.widget<Opacity>(
        find.descendant(
          of: find.byKey(wordmarkTransitionKey),
          matching: find.byType(Opacity),
        ),
      );
      expect(wordmarkOp2600.opacity, greaterThan(0.0));

      // At 3650ms+: final state reached and controller stopped.
      await tester.pumpAndSettle();
      expect(tester.hasRunningAnimations, isFalse);
      expect(find.byKey(headphonesKey), findsNothing);
      expect(find.byKey(iconKey), findsOneWidget);
      expect(find.byKey(wordmarkKey), findsOneWidget);
      expect(find.byKey(iconFallbackKey), findsNothing);

      final iconOpFinal = tester.widget<Opacity>(
        find.descendant(
          of: find.byKey(iconTransitionKey),
          matching: find.byType(Opacity),
        ),
      );
      final wordmarkOpFinal = tester.widget<Opacity>(
        find.descendant(
          of: find.byKey(wordmarkTransitionKey),
          matching: find.byType(Opacity),
        ),
      );
      expect(iconOpFinal.opacity, 1.0);
      expect(wordmarkOpFinal.opacity, 1.0);
    });

    testWidgets('honors reduced motion without running animations', (
      tester,
    ) async {
      await tester.pumpWidget(_buildSplashApp(disableAnimations: true));
      await tester.pump();
      await tester.pump();

      expect(tester.hasRunningAnimations, isFalse);
      expect(find.byKey(iconKey), findsOneWidget);
      expect(find.byKey(wordmarkKey), findsOneWidget);
      expect(find.bySemanticsLabel('Tudio'), findsOneWidget);
      expect(find.byKey(iconTransitionKey), findsNothing);
      expect(find.byKey(wordmarkTransitionKey), findsNothing);
      expect(find.byKey(headphonesKey), findsNothing);
    });

    testWidgets('exposes single Tudio semantics label in en and ml', (
      tester,
    ) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await tester.pumpWidget(_buildSplashApp(locale: locale));
        await tester.pumpAndSettle();

        expect(find.bySemanticsLabel('Tudio'), findsOneWidget);
        expect(find.text('TUDIO'), findsOneWidget);
      }
    });

    testWidgets('uses default bundle images and falls back on empty manifest', (
      tester,
    ) async {
      // Missing assets -> empty AssetManifest.bin triggers both fallbacks.
      await tester.pumpWidget(_buildSplashApp(useEmptyAssetManifest: true));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byKey(headphonesFallbackKey), findsOneWidget);
      expect(find.byKey(iconFallbackKey), findsOneWidget);

      await tester.pumpAndSettle();

      // Default bundle -> real images render with zero fallbacks.
      await tester.pumpWidget(_buildSplashApp());
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byKey(headphonesKey), findsOneWidget);
      expect(find.byKey(iconKey), findsOneWidget);
      expect(find.byKey(headphonesFallbackKey), findsNothing);
      expect(find.byKey(iconFallbackKey), findsNothing);

      await tester.pumpAndSettle();
    });
  });
}
