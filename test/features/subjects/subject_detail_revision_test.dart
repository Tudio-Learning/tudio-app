import 'dart:io';
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';
import 'package:tudio_app/features/subjects/data/subject_catalog.dart';
import 'package:tudio_app/features/subjects/presentation/screens/subject_detail_screen.dart';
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

Widget _buildApp(
  SubjectDetailData subject, {
  VoidCallback? onRevisionQuickTap,
  VoidCallback? onRevisionNotesTap,
  VoidCallback? onRevisionMockTestsTap,
  VoidCallback? onRevisionQuestionsTap,
  VoidCallback? onStartRevisionTap,
  MediaQueryData? mediaQueryData,
}) {
  Widget screen = SubjectDetailScreen(
    subject: subject,
    onRevisionQuickTap: onRevisionQuickTap,
    onRevisionNotesTap: onRevisionNotesTap,
    onRevisionMockTestsTap: onRevisionMockTestsTap,
    onRevisionQuestionsTap: onRevisionQuestionsTap,
    onStartRevisionTap: onStartRevisionTap,
  );
  if (mediaQueryData != null) {
    screen = MediaQuery(data: mediaQueryData, child: screen);
  }
  return MaterialApp(
    theme: AppTheme.light,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    home: screen,
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
  });

  final physics = findSubjectBySlug('physics')!;

  group('SubjectDetailScreen Revision tab', () {
    testWidgets(
      'at 390x844 with 47/34 safe area matches Figma rects and keeps header stable',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPadding);

        await tester.pumpWidget(_buildApp(physics));
        await tester.pumpAndSettle();

        final backBefore = tester.getRect(
          find.byKey(const ValueKey('detail-back-button')),
        );
        final heroBefore = tester.getRect(
          find.byKey(const ValueKey('detail-hero-card')),
        );
        final progressBefore = tester.getRect(
          find.byKey(const ValueKey('detail-progress-card')),
        );
        final chaptersHeadingStyle = tester
            .widget<Text>(find.byKey(const ValueKey('detail-chapters-heading')))
            .style;

        await tester.tap(find.byKey(const ValueKey('detail-tab-revision')));
        await tester.pumpAndSettle();

        expect(
          tester.getRect(find.byKey(const ValueKey('detail-back-button'))),
          backBefore,
        );
        expect(
          tester.getRect(find.byKey(const ValueKey('detail-hero-card'))),
          heroBefore,
        );
        expect(
          tester.getRect(find.byKey(const ValueKey('detail-progress-card'))),
          progressBefore,
        );
        expect(
          tester
              .widget<Text>(
                find.byKey(const ValueKey('detail-revision-heading')),
              )
              .style,
          chaptersHeadingStyle,
        );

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

        final tabsRect = tester.getRect(
          find.byKey(const ValueKey('detail-tabs')),
        );
        check('tabs.left', 20, tabsRect.left);
        check('tabs.top', 386, tabsRect.top);
        check('tabs.width', 350, tabsRect.width);
        check('tabs.height', 48, tabsRect.height);

        final activePillRect = tester.getRect(
          find.byKey(const ValueKey('detail-tabs-active-pill')),
        );
        check('activePill.left', 198, activePillRect.left);
        check('activePill.top', 391, activePillRect.top);
        check('activePill.width', 166, activePillRect.width);
        check('activePill.height', 38, activePillRect.height);

        const rowSpecs = <(String, String, double)>[
          ('quick', 'detail-revision-row-quick', 489),
          ('notes', 'detail-revision-row-notes', 562),
          ('mock', 'detail-revision-row-mock', 635),
          ('questions', 'detail-revision-row-questions', 708),
        ];

        for (final spec in rowSpecs) {
          final rect = tester.getRect(find.byKey(ValueKey(spec.$2)));
          check('${spec.$1}.left', 20, rect.left);
          check('${spec.$1}.top', spec.$3, rect.top);
          check('${spec.$1}.width', 350, rect.width);
          check('${spec.$1}.height', 68, rect.height);

          final iconRect = tester.getRect(
            find.byKey(ValueKey('detail-revision-icon-${spec.$1}')),
          );
          check('${spec.$1}.icon.left', 32, iconRect.left);
          check('${spec.$1}.icon.top', spec.$3 + 14, iconRect.top);
          check('${spec.$1}.icon.width', 40, iconRect.width);
          check('${spec.$1}.icon.height', 40, iconRect.height);
        }

        final ctaRect = tester.getRect(
          find.byKey(const ValueKey('detail-continue-button')),
        );
        check('startRevision.left', 20, ctaRect.left);
        check('startRevision.top', 752, ctaRect.top);
        check('startRevision.width', 350, ctaRect.width);
        check('startRevision.height', 54, ctaRect.height);

        // ignore: avoid_print
        print(rows.join('\n'));
        expect(mismatches, isEmpty, reason: mismatches.join('\n'));
      },
    );

    testWidgets(
      'supports tapping all four rows, checks mock fill, and exposes semantics',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        var quickTapped = false;
        var notesTapped = false;
        var mockTapped = false;
        var questionsTapped = false;
        var startTapped = false;

        await tester.pumpWidget(
          _buildApp(
            physics,
            onRevisionQuickTap: () => quickTapped = true,
            onRevisionNotesTap: () => notesTapped = true,
            onRevisionMockTestsTap: () => mockTapped = true,
            onRevisionQuestionsTap: () => questionsTapped = true,
            onStartRevisionTap: () => startTapped = true,
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('detail-tab-revision')));
        await tester.pumpAndSettle();

        final chaptersTabSemantics = tester.getSemantics(
          find.byKey(const ValueKey('detail-tab-chapters')),
        );
        final revisionTabSemantics = tester.getSemantics(
          find.byKey(const ValueKey('detail-tab-revision')),
        );
        expect(chaptersTabSemantics.flagsCollection.isButton, isTrue);
        expect(
          chaptersTabSemantics.flagsCollection.isSelected,
          Tristate.isFalse,
        );
        expect(revisionTabSemantics.flagsCollection.isButton, isTrue);
        expect(
          revisionTabSemantics.flagsCollection.isSelected,
          Tristate.isTrue,
        );

        expect(find.text('1 complete Physics revision video'), findsOneWidget);
        expect(find.text('Complete Physics notes'), findsOneWidget);
        expect(find.text('11 full-subject tests'), findsOneWidget);
        expect(find.text('Exam-focused Physics questions'), findsOneWidget);
        expect(find.text('Start Revision'), findsOneWidget);

        final mockMaterial = tester.widget<Material>(
          find
              .descendant(
                of: find.byKey(const ValueKey('detail-revision-row-mock')),
                matching: find.byType(Material),
              )
              .first,
        );
        expect(mockMaterial.color, AppColors.subjectChemistry);

        final quickSemantics = tester.getSemantics(
          find.byKey(const ValueKey('detail-revision-row-quick')),
        );
        expect(quickSemantics.flagsCollection.isButton, isTrue);
        expect(
          quickSemantics.label,
          'Quick Revision, 1 complete Physics revision video',
        );

        await tester.tap(
          find.byKey(const ValueKey('detail-revision-row-quick')),
        );
        await tester.tap(
          find.byKey(const ValueKey('detail-revision-row-notes')),
        );
        await tester.tap(
          find.byKey(const ValueKey('detail-revision-row-mock')),
        );
        await tester.ensureVisible(
          find.byKey(const ValueKey('detail-revision-row-questions')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('detail-revision-row-questions')),
        );
        await tester.tap(find.byKey(const ValueKey('detail-continue-button')));
        await tester.pump();

        expect(quickTapped, isTrue);
        expect(notesTapped, isTrue);
        expect(mockTapped, isTrue);
        expect(questionsTapped, isTrue);
        expect(startTapped, isTrue);

        // Switching back restores the Chapters list intact.
        await tester.ensureVisible(
          find.byKey(const ValueKey('detail-tab-chapters')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('detail-tab-chapters')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('detail-chapter-row-1')),
          findsOneWidget,
        );
      },
    );

    for (final subject in kSubjectDetailCatalog) {
      testWidgets(
        '${subject.slug} renders Revision tab without overflow at 360x640 1.5x',
        (tester) async {
          tester.view.physicalSize = const Size(360, 640);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(
            _buildApp(
              subject,
              mediaQueryData: const MediaQueryData(
                size: Size(360, 640),
                textScaler: TextScaler.linear(1.5),
              ),
            ),
          );
          await tester.pumpAndSettle();

          await tester.tap(find.byKey(const ValueKey('detail-tab-revision')));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.text('${subject.percent}%'), findsOneWidget);
          expect(
            find.byKey(const ValueKey('detail-revision-row-quick')),
            findsOneWidget,
          );
          expect(
            find.byKey(const ValueKey('detail-revision-row-questions')),
            findsOneWidget,
          );
        },
      );
    }
  });
}
