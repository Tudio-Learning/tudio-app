import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_editorial_article_card.dart';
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

  group('AppEditorialArticleCard', () {
    testWidgets('matches 350x405 geometry, 348x230 image & text left edges', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.fromLTRB(20, 228, 20, 0),
              child: AppEditorialArticleCard(
                cardKey: const ValueKey('article-card'),
                imageKey: const ValueKey('article-image'),
                readTimeKey: const ValueKey('article-read-time'),
                titleKey: const ValueKey('article-title'),
                excerptKey: const ValueKey('article-excerpt'),
                readTimeLabel: '2 MIN READ',
                title: 'Why the Periyar matters',
                excerpt: 'Kerala’s longest river rises in the Western Ghats. Its basin supplies drinking water and supports farming and hydropower.',
                image: const ColoredBox(color: Colors.blue),
                onTap: () => tapped = true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final card = tester.getRect(find.byKey(const ValueKey('article-card')));
      final img = tester.getRect(find.byKey(const ValueKey('article-image')));
      final title = tester.getRect(find.byKey(const ValueKey('article-title')));

      expect(card.width, closeTo(350, 1.5));
      expect(card.height, closeTo(405, 1.5));
      expect(img.left, closeTo(21, 1.5));
      expect(img.top, closeTo(229, 1.5));
      expect(img.width, closeTo(348, 1.5));
      expect(img.height, closeTo(230, 1.5));
      expect(title.left, closeTo(40, 1.5));

      await tester.tap(find.byKey(const ValueKey('article-card')));
      expect(tapped, isTrue);
    });

    testWidgets(
      'grows with long content and 1.5x text scale without overflow',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: const MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(1.5)),
              child: Scaffold(
                body: SingleChildScrollView(
                  child: SizedBox(
                    width: 320,
                    child: AppEditorialArticleCard(
                      cardKey: ValueKey('article-card'),
                      readTimeLabel: '4 MIN READ',
                      title: 'Why the Periyar river basin matters across Kerala ecosystems',
                      excerpt: 'Kerala’s longest river rises in the Western Ghats and flows across forests, farms, and towns, supplying drinking water, irrigation, and hydropower for millions of people every year.',
                      image: ColoredBox(color: Colors.blue),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(
          tester.getRect(find.byKey(const ValueKey('article-card'))).height,
          greaterThan(405),
        );
      },
    );

    testWidgets('exposes single button semantics with title and read time', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppEditorialArticleCard(
              readTimeLabel: '2 MIN READ',
              title: 'Why the Periyar matters',
              excerpt: 'Kerala’s longest river.',
              image: const ColoredBox(color: Colors.blue),
              onTap: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final node = tester.getSemantics(
        find.bySemanticsLabel(
          'Why the Periyar matters. 2 MIN READ. Kerala’s longest river.',
        ),
      );
      expect(node.flagsCollection.isButton, isTrue);
      handle.dispose();
    });
  });
}
