import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/tokens/color_palette.dart';
import 'package:tudio_app/features/mock_test/data/mock_test_catalog.dart';
import 'package:tudio_app/features/mock_test/domain/entities/mock_test.dart';
import 'package:tudio_app/features/mock_test/presentation/controllers/mock_test_controller.dart';
import 'package:tudio_app/features/mock_test/presentation/screens/mock_test_screen.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

Future<void> _loadInterFonts() async {
  final loader = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-ExtraBold.ttf'));
  await loader.load();
}

MockTest get _physicsCh1 => findMockTest('physics', 1)!;

Widget _buildTestApp({
  required MockTest test,
  MockTestController? controller,
  void Function(int correct, int total)? onFinished,
  MediaQueryData? mediaQueryData,
}) {
  return MaterialApp(
    theme: AppTheme.light,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    home: Builder(
      builder: (context) {
        final screen = MockTestScreen(
          test: test,
          controller: controller,
          onFinished: onFinished,
        );
        if (mediaQueryData != null) {
          return MediaQuery(data: mediaQueryData, child: screen);
        }
        return screen;
      },
    ),
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadInterFonts();
  });

  group('MockTestScreen geometry & typography', () {
    testWidgets(
      'at 390x844 with 47/34 safe area matches Figma rects (Q1 unanswered, L0)',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPadding);

        final controller = MockTestController(test: _physicsCh1);
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          _buildTestApp(test: _physicsCh1, controller: controller),
        );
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

        final back = rectOf('mocktest-back-button');
        check('back.left', back.left, 18);
        check('back.top', back.top, 41);
        check('back.width', back.width, 44);
        check('back.height', back.height, 44);

        final chip = rectOf('mocktest-points-chip');
        check('chip.left', chip.left, 292);
        check('chip.top', chip.top, 47);
        check('chip.width', chip.width, 78);
        check('chip.height', chip.height, 30);

        final hero = rectOf('mocktest-hero-card');
        check('hero.left', hero.left, 20);
        check('hero.top', hero.top, 105);
        check('hero.width', hero.width, 350);
        check('hero.height', hero.height, 125);

        final tile = rectOf('mocktest-hero-tile');
        check('tile.left', tile.left, 273.3);
        check('tile.top', tile.top, 145.7);
        check('tile.width', tile.width, 64.7);
        check('tile.height', tile.height, 64.7);

        final card = rectOf('mocktest-question-card');
        check('card.left', card.left, 20);
        check('card.top', card.top, 246);
        check('card.width', card.width, 350);
        check('card.height', card.height, 191);

        final seg0 = rectOf('mocktest-segment-0');
        final seg1 = rectOf('mocktest-segment-1');
        final seg2 = rectOf('mocktest-segment-2');
        check('seg0.left', seg0.left, 34);
        check('seg0.top', seg0.top, 285);
        check('seg0.width', seg0.width, 104);
        check('seg0.height', seg0.height, 4);
        check('seg1.left', seg1.left, 143);
        check('seg2.left', seg2.left, 252);

        const optionTops = [455.0, 514.0, 573.0, 632.0];
        for (var i = 0; i < 4; i++) {
          final opt = rectOf('mocktest-option-$i');
          check('option$i.left', opt.left, 20);
          check('option$i.top', opt.top, optionTops[i]);
          check('option$i.width', opt.width, 350);
          check('option$i.height', opt.height, 48);

          final circle = rectOf('mocktest-option-circle-$i');
          check('circle$i.left', circle.left, 30.3);
          check('circle$i.width', circle.width, 30);
          check('circle$i.height', circle.height, 30);
        }

        final cta = rectOf('mocktest-cta-button');
        check('cta.left', cta.left, 20);
        check('cta.top', cta.top, 752);
        check('cta.width', cta.width, 350);
        check('cta.height', cta.height, 54);

        debugPrint(rows.join('\n'));
        expect(mismatches, isEmpty, reason: mismatches.join('\n'));
      },
    );

    testWidgets('matches expected text ink widths', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      final controller = MockTestController(test: _physicsCh1);
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _buildTestApp(test: _physicsCh1, controller: controller),
      );
      await tester.pumpAndSettle();

      double measureKeyWidth(String key) {
        final text = tester.widget<Text>(find.byKey(ValueKey(key)));
        final painter = TextPainter(
          text: TextSpan(text: text.data, style: text.style),
          textDirection: TextDirection.ltr,
        )..layout();
        return painter.width;
      }

      double measureTextWidth(String value) {
        final text = tester.widget<Text>(find.text(value));
        final painter = TextPainter(
          text: TextSpan(text: text.data, style: text.style),
          textDirection: TextDirection.ltr,
        )..layout();
        return painter.width;
      }

      const tol = 1.5;
      final mismatches = <String>[];
      final rows = <String>['Text | Expected | Actual | Diff'];

      void checkWidth(String name, double actual, double expected) {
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

      checkWidth('barTitle', measureKeyWidth('mocktest-bar-title'), 71.3);
      checkWidth(
        'heroOverline',
        measureKeyWidth('mocktest-hero-overline'),
        162.0,
      );
      checkWidth('heroTitle', measureKeyWidth('mocktest-hero-title'), 214.3);
      checkWidth(
        'heroSubline',
        measureKeyWidth('mocktest-hero-subline'),
        141.7,
      );
      checkWidth(
        'questionCounter',
        measureKeyWidth('mocktest-question-counter'),
        91.7,
      );
      checkWidth(
        'subjectClass',
        measureKeyWidth('mocktest-subject-class'),
        93.3,
      );
      checkWidth('typeLine', measureKeyWidth('mocktest-type-line'), 114.3);
      checkWidth('Copper', measureTextWidth('Copper'), 52.7);
      checkWidth('Nichrome', measureTextWidth('Nichrome'), 69.3);
      checkWidth('Aluminium', measureTextWidth('Aluminium'), 75.7);
      checkWidth('Silver', measureTextWidth('Silver'), 39.7);
      checkWidth('Next question', measureTextWidth('Next question'), 100.3);

      final questionText = tester.widget<Text>(
        find.byKey(const ValueKey('mocktest-question-text')),
      );
      // Actual inner width of 350px card with 1px border & 14px horizontal padding.
      final qPainter = TextPainter(
        text: TextSpan(text: questionText.data, style: questionText.style),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: 320);
      final lines = qPainter.computeLineMetrics();
      if (lines.length != 3) {
        mismatches.add(
          'questionLines.length: expected 3, actual ${lines.length}',
        );
      } else {
        checkWidth('qLine0', lines[0].width, 266.7);
        checkWidth('qLine1', lines[1].width, 314.3);
        checkWidth('qLine2', lines[2].width, 282.7);
      }

      debugPrint(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));
    });

    testWidgets('shows instant green/red feedback and explanation card', (
      tester,
    ) async {
      final controller = MockTestController(
        test: _physicsCh1,
        initialAnswers: const {0: 0}, // wrong: A (Copper)
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _buildTestApp(test: _physicsCh1, controller: controller),
      );
      await tester.pumpAndSettle();

      final wrongMaterial = tester.widget<Material>(
        find.byKey(const ValueKey('mocktest-option-0')),
      );
      expect(wrongMaterial.color, AppColors.errorSurface);
      expect(
        (wrongMaterial.shape! as RoundedRectangleBorder).side.color,
        AppColors.errorBorder,
      );
      final wrongCircle = tester.widget<Container>(
        find.byKey(const ValueKey('mocktest-option-circle-0')),
      );
      expect(
        (wrongCircle.decoration! as BoxDecoration).color,
        ColorPalette.reviewWrongInk,
      );

      final correctMaterial = tester.widget<Material>(
        find.byKey(const ValueKey('mocktest-option-1')),
      );
      expect(correctMaterial.color, AppColors.subjectBiology);
      expect(
        (correctMaterial.shape! as RoundedRectangleBorder).side.color,
        AppColors.successBorder,
      );
      final correctCircle = tester.widget<Container>(
        find.byKey(const ValueKey('mocktest-option-circle-1')),
      );
      expect(
        (correctCircle.decoration! as BoxDecoration).color,
        AppColors.successInk,
      );

      expect(
        find.byKey(const ValueKey('mocktest-explanation-card')),
        findsOneWidget,
      );
      expect(find.text('Correct answer: Nichrome'), findsOneWidget);

      final seg0 = tester.widget<Container>(
        find.byKey(const ValueKey('mocktest-segment-0')),
      );
      final seg1 = tester.widget<Container>(
        find.byKey(const ValueKey('mocktest-segment-1')),
      );
      expect((seg0.decoration! as BoxDecoration).color, AppColors.actionAccent);
      expect(
        (seg1.decoration! as BoxDecoration).color,
        AppColors.borderDefault,
      );
    });
  });

  group('MockTestScreen behaviour & scoring', () {
    testWidgets('gates CTA, advances questions, handles back, and scores', (
      tester,
    ) async {
      int? finishedCorrect;
      int? finishedTotal;
      var popped = false;

      final router = GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => Scaffold(
              body: ElevatedButton(
                onPressed: () async {
                  await context.push('/mock-test');
                  popped = true;
                },
                child: const Text('Open'),
              ),
            ),
          ),
          GoRoute(
            path: '/mock-test',
            builder: (context, state) => MockTestScreen(
              test: _physicsCh1,
              onFinished: (c, t) {
                finishedCorrect = c;
                finishedTotal = t;
              },
            ),
          ),
        ],
      );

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
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      // Disabled before selection.
      final ctaBefore = tester.widget<ElevatedButton>(
        find.descendant(
          of: find.byKey(const ValueKey('mocktest-cta-button')),
          matching: find.byType(ElevatedButton),
        ),
      );
      expect(ctaBefore.onPressed, isNull);

      // Select A (wrong) -> locked with instant feedback; tapping B does not change it.
      await tester.tap(find.byKey(const ValueKey('mocktest-option-0')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('mocktest-explanation-card')),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('mocktest-option-1')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('mocktest-option-check-0')), findsOne);
      expect(find.byKey(const ValueKey('mocktest-option-check-1')), findsOne);

      // Next -> Q2.
      await tester.tap(find.byKey(const ValueKey('mocktest-cta-button')));
      await tester.pumpAndSettle();
      expect(find.text('QUESTION 2 OF 3'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('mocktest-explanation-card')),
        findsNothing,
      );
      final seg1Active = tester.widget<Container>(
        find.byKey(const ValueKey('mocktest-segment-1')),
      );
      expect(
        (seg1Active.decoration! as BoxDecoration).color,
        AppColors.actionAccent,
      );

      // Back -> Q1, preserves locked wrong answer & explanation.
      await tester.tap(find.byKey(const ValueKey('mocktest-back-button')));
      await tester.pumpAndSettle();
      expect(find.text('QUESTION 1 OF 3'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('mocktest-explanation-card')),
        findsOneWidget,
      );

      // Advance to Q3 (last question -> Finish test).
      await tester.tap(find.byKey(const ValueKey('mocktest-cta-button')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey('mocktest-option-0')),
      ); // wrong
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('mocktest-cta-button')));
      await tester.pumpAndSettle();
      expect(find.text('Finish test'), findsOneWidget);
      await tester.tap(
        find.byKey(const ValueKey('mocktest-option-1')),
      ); // right
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('mocktest-cta-button')));
      await tester.pumpAndSettle();
      expect(finishedCorrect, 1);
      expect(finishedTotal, 3);

      // Back through Q2 -> Q1 -> pop route.
      await tester.tap(find.byKey(const ValueKey('mocktest-back-button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('mocktest-back-button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('mocktest-back-button')));
      await tester.pumpAndSettle();
      expect(popped, isTrue);
    });

    test('computes all-correct, all-wrong, and mixed scores', () {
      final allCorrect = MockTestController(
        test: _physicsCh1,
        initialAnswers: const {0: 1, 1: 1, 2: 1},
      );
      expect(allCorrect.correctCount, 3);
      expect(allCorrect.scoreRatio, 1.0);
      allCorrect.dispose();

      final allWrong = MockTestController(
        test: _physicsCh1,
        initialAnswers: const {0: 0, 1: 0, 2: 0},
      );
      expect(allWrong.correctCount, 0);
      expect(allWrong.scoreRatio, 0.0);
      allWrong.dispose();

      final mixed = MockTestController(
        test: _physicsCh1,
        initialAnswers: const {0: 1, 1: 2, 2: 1},
      );
      expect(mixed.correctCount, 2);
      expect(mixed.scoreRatio, closeTo(2 / 3, 0.0001));
      mixed.dispose();
    });
  });

  group('MockTestScreen responsiveness & semantics', () {
    testWidgets('360x640 at 1.3x scale scrolls cleanly without overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const longTest = MockTest(
        subjectId: 'physics',
        chapterNumber: 1,
        chapterTitle: 'Effects of Electric Current and Heating Applications',
        syllabusLabel: 'Kerala SCERT',
        classLabel: 'Class 10',
        questions: [
          MockQuestion(
            text: 'Which alloy is very commonly used as the durable heating element inside domestic electric irons, toasters, room heaters, and industrial furnaces because of its high resistivity and oxidation resistance?',
            options: [
              'Copper with thin insulating enamel coating',
              'Nichrome',
              'Aluminium',
              'Silver',
            ],
            correctIndex: 1,
            explanation: 'Nichrome resists oxidation at high temperatures, making it durable for heating elements.',
          ),
        ],
      );

      await tester.pumpWidget(
        _buildTestApp(
          test: longTest,
          mediaQueryData: const MediaQueryData(
            size: Size(360, 640),
            textScaler: TextScaler.linear(1.3),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final cardRect = tester.getRect(
        find.byKey(const ValueKey('mocktest-question-card')),
      );
      final option0Rect = tester.getRect(
        find.byKey(const ValueKey('mocktest-option-0')),
      );
      expect(option0Rect.top, greaterThanOrEqualTo(cardRect.bottom + 11.5));
      expect(option0Rect.height, greaterThan(48));
      expect(find.byKey(const ValueKey('mocktest-cta-button')), findsOneWidget);
    });

    testWidgets('exposes radio option and progress semantics', (tester) async {
      final handle = tester.ensureSemantics();
      final controller = MockTestController(
        test: _physicsCh1,
        initialAnswers: const {0: 1},
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _buildTestApp(test: _physicsCh1, controller: controller),
      );
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Question 1 of 3'), findsOneWidget);
      expect(
        find.bySemanticsLabel('B, Nichrome, selected, correct answer, 2 of 4'),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel('A, Copper, option, 1 of 4'),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets(
      'fits all 4 options and CTA without scrolling across phone heights',
      (tester) async {
        const viewports = [
          Size(390, 844),
          Size(390, 780),
          Size(390, 720),
          Size(390, 667),
          Size(360, 640),
        ];
        final report = <String>[];
        for (final size in viewports) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          tester.view.padding = FakeViewPadding(
            top: size.height >= 720 ? 47 : 20,
            bottom: size.height >= 720 ? 34 : 0,
          );
          MockTestDensityLevel? chosen;
          await tester.pumpWidget(
            MaterialApp(
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
              ],
              home: MockTestScreen(
                test: _physicsCh1,
                onDensitySelected: (level) => chosen = level,
              ),
            ),
          );
          await tester.pumpAndSettle();

          final opt3 = tester.getRect(
            find.byKey(const ValueKey('mocktest-option-3')),
          );
          final cta = tester.getRect(
            find.byKey(const ValueKey('mocktest-cta-button')),
          );
          report.add('${size.width.toInt()}x${size.height.toInt()} -> $chosen');
          expect(opt3.bottom, lessThanOrEqualTo(cta.top - 11.5));
          expect(tester.takeException(), isNull);
        }
        debugPrint('Density levels:\n${report.join('\n')}');
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.view.resetPadding();
      },
    );
  });
}
