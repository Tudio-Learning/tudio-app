import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_primary_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';
import 'package:tudio_app/features/subjects/data/subject_catalog.dart';
import 'package:tudio_app/features/subjects/presentation/screens/chapter_detail_screen.dart';
import 'package:tudio_app/features/subjects/presentation/screens/subject_detail_screen.dart';
import 'package:tudio_app/features/subjects/presentation/screens/subjects_screen.dart';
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

Widget _buildDetailApp(
  SubjectDetailData subject, {
  ValueChanged<SubjectChapter>? onChapterTap,
  VoidCallback? onMockTestsTap,
  VoidCallback? onContinueTap,
}) {
  return MaterialApp(
    theme: AppTheme.light,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    home: SubjectDetailScreen(
      subject: subject,
      onChapterTap: onChapterTap,
      onMockTestsTap: onMockTestsTap,
      onContinueTap: onContinueTap,
    ),
  );
}

Rect _transformedBounds(RenderBox box) {
  final size = box.size;
  final corners = [
    box.localToGlobal(Offset.zero),
    box.localToGlobal(Offset(size.width, 0)),
    box.localToGlobal(Offset(0, size.height)),
    box.localToGlobal(Offset(size.width, size.height)),
  ];
  final minX = corners.map((p) => p.dx).reduce(math.min);
  final maxX = corners.map((p) => p.dx).reduce(math.max);
  final minY = corners.map((p) => p.dy).reduce(math.min);
  final maxY = corners.map((p) => p.dy).reduce(math.max);
  return Rect.fromLTRB(minX, minY, maxX, maxY);
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
  });

  final physics = findSubjectBySlug('physics')!;

  group('subject catalog', () {
    test('has exact chapter counts, voices, mock tests, and status rule', () {
      const expectedCounts = <String, int>{
        'physics': 7,
        'chemistry': 7,
        'biology': 8,
        'mathematics': 11,
        'english': 5,
        'malayalam': 11,
      };
      for (final entry in expectedCounts.entries) {
        final subject = findSubjectBySlug(entry.key)!;
        expect(subject.chapters.length, entry.value, reason: entry.key);
        expect(subject.mockTestsCount, 5, reason: entry.key);
        for (final chapter in subject.chapters) {
          expect(
            chapter.audioVoices,
            5,
            reason: '${entry.key}:${chapter.number}',
          );
        }

        if (entry.key == 'physics') {
          expect(subject.chapters[0].status, ChapterStatus.completed);
          expect(subject.chapters[1].status, ChapterStatus.inProgress);
          expect(subject.chapters[2].status, ChapterStatus.notStarted);
          expect(targetChapterForContinue(subject).number, 2);
        } else {
          final done = (subject.chapters.length * subject.percent / 100)
              .floor();
          for (var i = 0; i < subject.chapters.length; i++) {
            final expected = i < done
                ? ChapterStatus.completed
                : (i == done
                      ? ChapterStatus.inProgress
                      : ChapterStatus.notStarted);
            expect(
              subject.chapters[i].status,
              expected,
              reason: '${entry.key} chapter ${i + 1}',
            );
          }
          expect(targetChapterForContinue(subject).number, done + 1);
        }
      }
    });
  });

  group('SubjectDetailScreen (Physics pixel template)', () {
    testWidgets('at 390x844 with 47/34 safe area matches Figma rects', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(_buildDetailApp(physics));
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
        find.byKey(const ValueKey('detail-back-button')),
      );
      check('back.left', 18, backRect.left);
      check('back.top', 41, backRect.top);
      check('back.width', 44, backRect.width);
      check('back.height', 44, backRect.height);

      final badgeRect = tester.getRect(
        find.byKey(const ValueKey('detail-class-badge')),
      );
      check('badge.left', 238, badgeRect.left);
      check('badge.top', 47, badgeRect.top);
      check('badge.width', 132, badgeRect.width);
      check('badge.height', 30, badgeRect.height);

      final heroRect = tester.getRect(
        find.byKey(const ValueKey('detail-hero-card')),
      );
      check('hero.left', 20, heroRect.left);
      check('hero.top', 102, heroRect.top);
      check('hero.width', 350, heroRect.width);
      check('hero.height', 186, heroRect.height);

      final heroPillRect = tester.getRect(
        find.byKey(const ValueKey('detail-hero-pill')),
      );
      check('heroPill.left', 34, heroPillRect.left);
      check('heroPill.top', 116, heroPillRect.top);
      check('heroPill.width', 144, heroPillRect.width);
      check('heroPill.height', 26, heroPillRect.height);

      final peachRect = tester.getRect(
        find.byKey(const ValueKey('detail-hero-badge-circle')),
      );
      check('peachCircle.left', 306, peachRect.left);
      check('peachCircle.top', 208, peachRect.top);
      check('peachCircle.width', 40, peachRect.width);
      check('peachCircle.height', 40, peachRect.height);

      final progressRect = tester.getRect(
        find.byKey(const ValueKey('detail-progress-card')),
      );
      check('progress.left', 20, progressRect.left);
      check('progress.top', 302, progressRect.top);
      check('progress.width', 350, progressRect.width);
      check('progress.height', 70, progressRect.height);

      final trackRect = tester.getRect(
        find.byKey(const ValueKey('detail-progress-track')),
      );
      check('track.left', 34, trackRect.left);
      check('track.top', 345, trackRect.top);
      check('track.width', 320, trackRect.width);
      check('track.height', 5, trackRect.height);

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
      check('activePill.left', 26, activePillRect.left);
      check('activePill.top', 391, activePillRect.top);
      check('activePill.width', 166, activePillRect.width);
      check('activePill.height', 38, activePillRect.height);

      final row1Rect = tester.getRect(
        find.byKey(const ValueKey('detail-chapter-row-1')),
      );
      check('row1.top', 489, row1Rect.top);
      check('row1.width', 350, row1Rect.width);
      check('row1.height', 68, row1Rect.height);

      final row2Rect = tester.getRect(
        find.byKey(const ValueKey('detail-chapter-row-2')),
      );
      check('row2.top', 562, row2Rect.top);
      check('row2.height', 68, row2Rect.height);

      final row3Rect = tester.getRect(
        find.byKey(const ValueKey('detail-chapter-row-3')),
      );
      check('row3.top', 635, row3Rect.top);
      check('row3.height', 68, row3Rect.height);

      final icon1Rect = tester.getRect(
        find.byKey(const ValueKey('detail-chapter-icon-1')),
      );
      check('iconCircle1.left', 32, icon1Rect.left);
      check('iconCircle1.top', 503, icon1Rect.top);
      check('iconCircle1.width', 40, icon1Rect.width);
      check('iconCircle1.height', 40, icon1Rect.height);

      final doneRect = tester.getRect(
        find.byKey(const ValueKey('detail-chapter-pill-1')),
      );
      check('donePill.left', 280, doneRect.left);
      check('donePill.top', 510, doneRect.top);
      check('donePill.width', 78, doneRect.width);
      check('donePill.height', 26, doneRect.height);

      final resumeRect = tester.getRect(
        find.byKey(const ValueKey('detail-chapter-pill-2')),
      );
      check('resumePill.left', 280, resumeRect.left);
      check('resumePill.top', 583, resumeRect.top);
      check('resumePill.width', 78, resumeRect.width);
      check('resumePill.height', 26, resumeRect.height);

      final continueRect = tester.getRect(
        find.byKey(const ValueKey('detail-continue-button')),
      );
      check('continue.left', 20, continueRect.left);
      check('continue.top', 752, continueRect.top);
      check('continue.width', 350, continueRect.width);
      check('continue.height', 54, continueRect.height);

      // ignore: avoid_print
      print(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));
    });

    testWidgets('uses exact Figma text styles and positive tile rotation', (
      tester,
    ) async {
      await tester.pumpWidget(_buildDetailApp(physics));
      await tester.pumpAndSettle();

      final title = tester.widget<Text>(
        find.byKey(const ValueKey('detail-hero-title')),
      );
      expect(title.style?.fontSize, 48);
      expect(title.style?.fontWeight, FontWeight.w800);
      expect(title.style?.height, 51 / 48);
      expect(title.style?.letterSpacing, -2.21);

      final rowTitle = tester.widget<Text>(
        find.byKey(const ValueKey('detail-chapter-title-1')),
      );
      expect(rowTitle.style?.fontSize, 15);
      expect(rowTitle.style?.fontWeight, FontWeight.w700);

      final rowSub = tester.widget<Text>(
        find.byKey(const ValueKey('detail-chapter-subtitle-1')),
      );
      expect(rowSub.style?.fontSize, 11);
      expect(rowSub.style?.fontWeight, FontWeight.w500);

      final rotateFinder = find.ancestor(
        of: find.byKey(const ValueKey('detail-hero-tile')),
        matching: find.byType(Transform),
      );
      final transform = tester.widget<Transform>(rotateFinder.first);
      final angle = math.atan2(
        transform.transform.entry(1, 0),
        transform.transform.entry(0, 0),
      );
      expect(angle, greaterThan(0));
    });

    testWidgets(
      'switches tabs, triggers row callbacks, and exposes semantics',
      (tester) async {
        SubjectChapter? tappedChapter;
        await tester.pumpWidget(
          _buildDetailApp(physics, onChapterTap: (c) => tappedChapter = c),
        );
        await tester.pumpAndSettle();

        final row1Semantics = tester.getSemantics(
          find.byKey(const ValueKey('detail-chapter-row-1')),
        );
        expect(row1Semantics.flagsCollection.isButton, isTrue);
        expect(
          row1Semantics.label,
          'Effects of Electric Current, Completed, 1 of 7',
        );

        await tester.ensureVisible(
          find.byKey(const ValueKey('detail-chapter-row-2')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('detail-chapter-row-2')));
        await tester.pump();
        expect(tappedChapter?.number, 2);

        await tester.ensureVisible(
          find.byKey(const ValueKey('detail-tab-revision')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('detail-tab-revision')));
        await tester.pump();
        expect(
          find.byKey(const ValueKey('detail-revision-row-quick')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('detail-chapter-row-1')),
          findsNothing,
        );

        await tester.tap(find.byKey(const ValueKey('detail-tab-chapters')));
        await tester.pump();
        expect(
          find.byKey(const ValueKey('detail-chapter-row-1')),
          findsOneWidget,
        );
      },
    );
  });

  group('SubjectDetailScreen (all six subjects)', () {
    for (final subject in kSubjectDetailCatalog) {
      for (final size in const [Size(390, 844), Size(360, 640)]) {
        testWidgets(
          '${subject.slug} renders cleanly at ${size.width.toInt()}x${size.height.toInt()}',
          (tester) async {
            tester.view.physicalSize = size;
            tester.view.devicePixelRatio = 1.0;
            tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
            addTearDown(tester.view.resetPhysicalSize);
            addTearDown(tester.view.resetDevicePixelRatio);
            addTearDown(tester.view.resetPadding);

            await tester.pumpWidget(_buildDetailApp(subject));
            await tester.pumpAndSettle();

            expect(tester.takeException(), isNull);
            expect(find.text('${subject.percent}%'), findsOneWidget);
            expect(
              find.text('${subject.chapters.length} chapters · Kerala SCERT'),
              findsOneWidget,
            );

            // Continue chapter is always enabled and styled navy.
            final continueSemantics = tester.getSemantics(
              find.byType(AppPrimaryButton),
            );
            expect(
              continueSemantics.flagsCollection.isEnabled,
              Tristate.isTrue,
            );
            final elevated = tester.widget<ElevatedButton>(
              find.descendant(
                of: find.byType(AppPrimaryButton),
                matching: find.byType(ElevatedButton),
              ),
            );
            expect(
              elevated.style?.backgroundColor?.resolve(const {}),
              AppColors.actionPrimary,
            );

            final titleRect = tester.getRect(
              find.byKey(const ValueKey('detail-hero-title')),
            );
            final tileBox = tester.renderObject<RenderBox>(
              find.byKey(const ValueKey('detail-hero-tile')),
            );
            final tileBounds = _transformedBounds(tileBox);
            expect(titleRect.right, lessThanOrEqualTo(tileBounds.left + 1));

            final tileContainer = tester.widget<Container>(
              find.byKey(const ValueKey('detail-hero-tile')),
            );
            expect(
              (tileContainer.decoration as BoxDecoration).color,
              subject.cardColor,
            );

            if (subject.isMalayalamScript) {
              final heroTitle = tester.widget<Text>(
                find.byKey(const ValueKey('detail-hero-title')),
              );
              expect(
                heroTitle.style?.fontFamily,
                AppTypography.malayalamFontFamily,
              );
              expect(heroTitle.style?.letterSpacing, 0);

              final rowTitle = tester.widget<Text>(
                find.byKey(const ValueKey('detail-chapter-title-1')),
              );
              expect(
                rowTitle.style?.fontFamily,
                AppTypography.malayalamFontFamily,
              );
              expect(rowTitle.style?.letterSpacing, 0);
            }

            // Row gap 5 and mock-tests card gap 12.
            final row1Rect = tester.getRect(
              find.byKey(const ValueKey('detail-chapter-row-1')),
            );
            final row2Rect = tester.getRect(
              find.byKey(const ValueKey('detail-chapter-row-2')),
            );
            expect(row2Rect.top - row1Rect.bottom, closeTo(5, 0.5));

            final lastRowKey = ValueKey(
              'detail-chapter-row-${subject.chapters.length}',
            );
            final lastRowRect = tester.getRect(find.byKey(lastRowKey));
            final mockRect = tester.getRect(
              find.byKey(const ValueKey('detail-mock-tests-row')),
            );
            expect(mockRect.top - lastRowRect.bottom, closeTo(12, 0.5));
          },
        );
      }
    }

    testWidgets(
      'Explore card opens subject detail and Continue opens target chapter',
      (tester) async {
        final router = GoRouter(
          initialLocation: '/learn',
          routes: [
            GoRoute(
              path: '/learn',
              builder: (context, state) => const SubjectsScreen(),
            ),
            GoRoute(
              path: '/subjects/:subjectId',
              builder: (context, state) {
                final subject = findSubjectBySlug(
                  state.pathParameters['subjectId'],
                )!;
                return SubjectDetailScreen(subject: subject);
              },
            ),
            GoRoute(
              path: '/subjects/:subjectId/chapters/:chapterNumber',
              builder: (context, state) {
                final subject = findSubjectBySlug(
                  state.pathParameters['subjectId'],
                )!;
                final chapter = findChapterByNumber(
                  subject,
                  int.parse(state.pathParameters['chapterNumber']!),
                )!;
                return ChapterDetailScreen(
                  subjectSlug: subject.slug,
                  title: chapter.title,
                  isMalayalamScript: subject.isMalayalamScript,
                );
              },
            ),
          ],
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          MaterialApp.router(
            theme: AppTheme.light,
            routerConfig: router,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('subject-card-physics')));
        await tester.pumpAndSettle();
        expect(find.byType(SubjectDetailScreen), findsOneWidget);

        // Physics Continue opens chapter 2 (Magnetic Effect of Current).
        await tester.tap(find.byKey(const ValueKey('detail-continue-button')));
        await tester.pumpAndSettle();
        expect(find.byType(ChapterDetailScreen), findsOneWidget);
        expect(find.text('Magnetic Effect of Current'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('chapter-back-button')));
        await tester.pumpAndSettle();
        expect(find.byType(SubjectDetailScreen), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('detail-back-button')));
        await tester.pumpAndSettle();
        expect(find.byType(SubjectsScreen), findsOneWidget);
      },
    );
  });
}
