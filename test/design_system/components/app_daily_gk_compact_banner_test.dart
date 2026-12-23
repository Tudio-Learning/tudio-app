import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_daily_gk_compact_banner.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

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

  group('AppDailyGkCompactBanner', () {
    testWidgets('matches 350x112 geometry and art tile centre (289.5, 61.8)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          home: const Scaffold(
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: AppDailyGkCompactBanner(
                  cardKey: ValueKey('gk-banner'),
                  titleKey: ValueKey('gk-banner-title'),
                  subtitleKey: ValueKey('gk-banner-subtitle'),
                  artworkKey: ValueKey('gk-banner-art'),
                  title: 'Today’s GK',
                  subtitle: 'One new thing to learn today.',
                  artwork: SizedBox(key: ValueKey('art-box')),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final card = tester.getRect(find.byKey(const ValueKey('gk-banner')));
      final art = tester.getRect(find.byKey(const ValueKey('gk-banner-art')));
      final title = tester.getRect(
        find.byKey(const ValueKey('gk-banner-title')),
      );

      expect(card.width, closeTo(350, 1.5));
      expect(card.height, closeTo(112, 1.5));
      expect(title.left - card.left, closeTo(20, 1.5));
      expect(art.center.dx - card.left, closeTo(289.5, 1.5));
      expect(art.center.dy - card.top, closeTo(61.8, 1.5));
    });

    testWidgets('grows cleanly with long text at 1.5x scale', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(1.5)),
            child: Scaffold(
              body: SizedBox(
                width: 320,
                child: AppDailyGkCompactBanner(
                  cardKey: ValueKey('gk-banner'),
                  title: 'Today’s General Knowledge Highlight',
                  subtitle: 'One new interesting fact to learn and remember every single day.',
                  artwork: SizedBox(width: 70, height: 70),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(
        tester.getRect(find.byKey(const ValueKey('gk-banner'))).height,
        greaterThan(112),
      );
    });
  });
}
