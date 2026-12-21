import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';
import 'package:tudio_app/features/subjects/presentation/models/subject_item.dart';
import 'package:tudio_app/features/subjects/presentation/screens/subjects_screen.dart';
import 'package:tudio_app/features/subjects/presentation/widgets/subject_icon_tile.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

Future<void> _loadFonts() async {
  final inter = FontLoader(AppTypography.interFontFamily);
  for (final path in const [
    'assets/fonts/Inter-Medium.ttf',
    'assets/fonts/Inter-SemiBold.ttf',
    'assets/fonts/Inter-Bold.ttf',
    'assets/fonts/Inter-ExtraBold.ttf',
  ]) {
    final bytes = File(path).readAsBytesSync();
    inter.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await inter.load();

  final malayalam = FontLoader(AppTypography.malayalamFontFamily);
  for (final path in const [
    'assets/fonts/NotoSansMalayalam-Regular.ttf',
    'assets/fonts/NotoSansMalayalam-Medium.ttf',
    'assets/fonts/NotoSansMalayalam-Bold.ttf',
  ]) {
    final bytes = File(path).readAsBytesSync();
    malayalam.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await malayalam.load();
}

Widget _buildSubjectsApp({
  Locale locale = const Locale('en'),
  ValueChanged<SubjectItem>? onSubjectTap,
}) {
  return MaterialApp(
    theme: AppTheme.forLocale(locale),
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    home: SubjectsScreen(onSubjectTap: onSubjectTap),
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
  });

  group('SubjectsScreen', () {
    testWidgets('at 390x844 with 47/34 safe area matches Figma rects', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(_buildSubjectsApp());
      await tester.pumpAndSettle();

      const tolerance = 1.5;
      final rows = <String>['Element | Expected | Actual | Diff'];
      final mismatches = <String>[];

      void check(String label, double expected, double actual) {
        final diff = (actual - expected).abs();
        rows.add(
          '$label | ${expected.toStringAsFixed(1)} | '
          '${actual.toStringAsFixed(1)} | ${diff.toStringAsFixed(2)}',
        );
        if (diff > tolerance) {
          mismatches.add(
            '$label: expected ${expected.toStringAsFixed(1)}, '
            'actual ${actual.toStringAsFixed(1)} (diff ${diff.toStringAsFixed(2)})',
          );
        }
      }

      final backRect = tester.getRect(
        find.byKey(const ValueKey('subjects-back-button')),
      );
      check('back.left', 18, backRect.left);
      check('back.top', 41, backRect.top);
      check('back.width', 44, backRect.width);
      check('back.height', 44, backRect.height);

      final badgeRect = tester.getRect(
        find.byKey(const ValueKey('subjects-class-badge')),
      );
      check('badge.left', 275, badgeRect.left);
      check('badge.top', 47, badgeRect.top);
      check('badge.width', 95, badgeRect.width);
      check('badge.height', 30, badgeRect.height);

      final headingRect = tester.getRect(
        find.byKey(const ValueKey('subjects-heading')),
      );
      check('heading.left', 20, headingRect.left);
      check('heading.top', 128, headingRect.top);
      check('heading.width', 350, headingRect.width);
      check('heading.height', 42, headingRect.height);

      final searchRect = tester.getRect(
        find.byKey(const ValueKey('subjects-search-field')),
      );
      check('search.left', 20, searchRect.left);
      check('search.top', 218, searchRect.top);
      check('search.width', 350, searchRect.width);
      check('search.height', 43, searchRect.height);

      final hintFinder = find.text('Filter subjects...');
      if (hintFinder.evaluate().isNotEmpty) {
        check('search.placeholder.left', 65, tester.getRect(hintFinder).left);
      } else {
        mismatches.add('search.placeholder.left: hint text not found');
      }

      const expectedTops = <String, double>{
        'math': 276,
        'physics': 353,
        'chemistry': 430,
        'biology': 507,
        'english': 584,
        'malayalam': 661,
      };

      for (final item in kSubjectsCatalog) {
        final expectedTop = expectedTops[item.id]!;
        final cardRect = tester.getRect(
          find.byKey(ValueKey('subject-card-${item.id}')),
        );
        check('${item.id}.card.left', 20, cardRect.left);
        check('${item.id}.card.top', expectedTop, cardRect.top);
        check('${item.id}.card.width', 350, cardRect.width);
        check('${item.id}.card.height', 70, cardRect.height);

        final tileBox = tester.renderObject<RenderBox>(
          find.byKey(ValueKey('subject-tile-${item.id}')),
        );
        final tileSize = tileBox.size;
        final corners = [
          tileBox.localToGlobal(Offset.zero),
          tileBox.localToGlobal(Offset(tileSize.width, 0)),
          tileBox.localToGlobal(Offset(0, tileSize.height)),
          tileBox.localToGlobal(Offset(tileSize.width, tileSize.height)),
        ];
        final tileMinX = corners.map((p) => p.dx).reduce(math.min);
        final tileMinY = corners.map((p) => p.dy).reduce(math.min);
        check('${item.id}.tile.left', 27.27, tileMinX);
        check('${item.id}.tile.top', expectedTop + 17, tileMinY);

        final trackRect = tester.getRect(
          find.byKey(ValueKey('subject-progress-track-${item.id}')),
        );
        check('${item.id}.track.left', 93, trackRect.left);
        check('${item.id}.track.width', 167, trackRect.width);

        final pillRect = tester.getRect(
          find.byKey(ValueKey('subject-pill-${item.id}')),
        );
        check('${item.id}.pill.left', 274, pillRect.left);
        check('${item.id}.pill.width', 55, pillRect.width);
        check('${item.id}.pill.height', 28, pillRect.height);

        final titleRect = tester.getRect(
          find.byKey(ValueKey('subject-title-${item.id}')),
        );
        check('${item.id}.title.left', 93, titleRect.left);

        final subtitleRect = tester.getRect(
          find.byKey(ValueKey('subject-subtitle-${item.id}')),
        );
        check('${item.id}.subtitle.left', 93, subtitleRect.left);
      }

      // Print full expected-vs-actual table before failing once.
      // ignore: avoid_print
      print(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));
    });

    testWidgets('uses exact Figma text styles including Malayalam font', (
      tester,
    ) async {
      await tester.pumpWidget(_buildSubjectsApp());
      await tester.pumpAndSettle();

      final heading = tester.widget<Text>(
        find.byKey(const ValueKey('subjects-heading')),
      );
      expect(heading.style?.fontSize, 40);
      expect(heading.style?.fontWeight, FontWeight.w800);
      expect(heading.style?.height, 42 / 40);
      expect(heading.style?.letterSpacing, -1.84);

      final overline = tester.widget<Text>(
        find.byKey(const ValueKey('subjects-overline')),
      );
      expect(overline.style?.fontSize, 11);
      expect(overline.style?.fontWeight, FontWeight.w600);
      expect(overline.style?.height, 15 / 11);
      expect(overline.style?.letterSpacing, 0.8);

      final mathName = tester.widget<Text>(
        find.byKey(const ValueKey('subject-title-math')),
      );
      expect(mathName.style?.fontSize, 16);
      expect(mathName.style?.fontWeight, FontWeight.w700);
      expect(mathName.style?.height, 21 / 16);

      final mathSubtitle = tester.widget<Text>(
        find.byKey(const ValueKey('subject-subtitle-math')),
      );
      expect(mathSubtitle.style?.fontSize, 11);
      expect(mathSubtitle.style?.fontWeight, FontWeight.w500);
      expect(mathSubtitle.style?.height, 15 / 11);

      final malayalamName = tester.widget<Text>(
        find.byKey(const ValueKey('subject-title-malayalam')),
      );
      expect(
        malayalamName.style?.fontFamily,
        AppTypography.malayalamFontFamily,
      );
      expect(malayalamName.style?.fontWeight, FontWeight.w400);
      expect(malayalamName.style?.fontSize, 16);
      expect(malayalamName.style?.height, 21 / 16);
      expect(malayalamName.style?.letterSpacing, 0);
    });

    testWidgets(
      'filters by name and subtitle, rotates tiles +12 deg, and invokes onTap',
      (tester) async {
        SubjectItem? tapped;
        await tester.pumpWidget(
          _buildSubjectsApp(onSubjectTap: (item) => tapped = item),
        );
        await tester.pumpAndSettle();

        final tile = tester.widget<SubjectIconTile>(
          find.byType(SubjectIconTile).first,
        );
        expect(tile.rotationRadians, closeTo(12 * math.pi / 180, 0.0001));

        await tester.tap(find.byKey(const ValueKey('subject-card-physics')));
        await tester.pump();
        expect(tapped?.id, 'physics');

        await tester.enterText(
          find.byKey(const ValueKey('subjects-search-field')),
          'mole',
        );
        await tester.pump();
        expect(
          find.byKey(const ValueKey('subject-card-chemistry')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('subject-card-math')), findsNothing);

        await tester.enterText(
          find.byKey(const ValueKey('subjects-search-field')),
          'ENGL',
        );
        await tester.pump();
        expect(
          find.byKey(const ValueKey('subject-card-english')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('subject-card-chemistry')),
          findsNothing,
        );

        await tester.enterText(
          find.byKey(const ValueKey('subjects-search-field')),
          'zzzz-no-match',
        );
        await tester.pump();
        for (final item in kSubjectsCatalog) {
          expect(find.byKey(ValueKey('subject-card-${item.id}')), findsNothing);
        }
      },
    );

    testWidgets(
      'exposes one semantics node per card and excludes tile/chevron',
      (tester) async {
        await tester.pumpWidget(_buildSubjectsApp(onSubjectTap: (_) {}));
        await tester.pumpAndSettle();

        final mathSemantics = tester.getSemantics(
          find.byKey(const ValueKey('subject-card-math')),
        );
        expect(mathSemantics.flagsCollection.isButton, isTrue);
        expect(mathSemantics.label, 'Mathematics, Algebra & Geometry, 72%');

        final excludeFinder = find.descendant(
          of: find.byKey(const ValueKey('subject-card-math')),
          matching: find.byType(ExcludeSemantics),
        );
        expect(excludeFinder, findsAtLeastNWidgets(2));
      },
    );
  });
}
