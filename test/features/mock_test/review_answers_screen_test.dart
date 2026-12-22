import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/tokens/color_palette.dart';
import 'package:tudio_app/features/mock_test/data/mock_test_catalog.dart';
import 'package:tudio_app/features/mock_test/domain/entities/mock_test.dart';
import 'package:tudio_app/features/mock_test/presentation/screens/review_answers_screen.dart';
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

Widget _buildReviewApp({
  required MockAttempt attempt,
  VoidCallback? onBackToResults,
}) {
  return MaterialApp(
    theme: AppTheme.light,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    home: ReviewAnswersScreen(
      test: _physicsCh1,
      attempt: attempt,
      onBackToResults: onBackToResults,
    ),
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadInterFonts();
  });

  group('ReviewAnswersScreen geometry & typography', () {
    testWidgets(
      'at 390x844 with 47/34 safe area matches Figma rects (all correct)',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPadding);

        final attempt = MockAttempt(
          mockTestId: _physicsCh1.id,
          answers: const [1, 1, 1],
          correctCount: 3,
          total: 3,
        );
        await tester.pumpWidget(_buildReviewApp(attempt: attempt));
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

        final back = rectOf('review-back-button');
        check('back.left', back.left, 18);
        check('back.top', back.top, 41);
        check('back.width', back.width, 44);
        check('back.height', back.height, 44);

        final badge = rectOf('review-badge');
        check('badge.left', badge.left, 256);
        check('badge.top', badge.top, 47);
        check('badge.width', badge.width, 114);
        check('badge.height', badge.height, 30);

        final card = rectOf('review-question-card-0');
        check('card.left', card.left, 20);
        check('card.top', card.top, 197);
        check('card.width', card.width, 350);
        check('card.height', card.height, 164);

        final pill = rectOf('review-question-pill-0');
        check('pill.left', pill.left, 34);
        check('pill.top', pill.top, 211);
        check('pill.width', pill.width, 105);
        check('pill.height', pill.height, 26);

        const optTops = [377.0, 432.0, 487.0, 542.0];
        for (var i = 0; i < 4; i++) {
          final opt = rectOf('review-option-0-$i');
          check('opt$i.left', opt.left, 20);
          check('opt$i.top', opt.top, optTops[i]);
          check('opt$i.width', opt.width, 350);
          check('opt$i.height', opt.height, 48);
        }

        final exp = rectOf('review-explanation-card-0');
        check('exp.left', exp.left, 20);
        check('exp.top', exp.top, 606);
        check('exp.width', exp.width, 350);
        check('exp.height', exp.height, 97);

        final expCheck = rectOf('review-explanation-check-0');
        check('expCheck.left', expCheck.left, 32);
        check('expCheck.top', expCheck.top, 618);
        check('expCheck.width', expCheck.width, 30);
        check('expCheck.height', expCheck.height, 30);

        final cta = rectOf('review-cta-button');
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

      final attempt = MockAttempt(
        mockTestId: _physicsCh1.id,
        answers: const [1, 1, 1],
        correctCount: 3,
        total: 3,
      );
      await tester.pumpWidget(_buildReviewApp(attempt: attempt));
      await tester.pumpAndSettle();

      double measureKeyWidth(String key) {
        final text = tester.widget<Text>(find.byKey(ValueKey(key)));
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

      checkWidth('barTitle', measureKeyWidth('review-bar-title'), 125.3);
      checkWidth('overline', measureKeyWidth('review-overline'), 116.7);
      checkWidth('heading', measureKeyWidth('review-heading'), 294.0);
      checkWidth(
        'pillText',
        measureKeyWidth('review-question-pill-text-0'),
        69.0,
      );
      checkWidth(
        'expHeading',
        measureKeyWidth('review-explanation-heading-0'),
        191.0,
      );

      final qText = tester.widget<Text>(
        find.byKey(const ValueKey('review-question-text-0')),
      );
      final qPainter = TextPainter(
        text: TextSpan(text: qText.data, style: qText.style),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: 320);
      final qLines = qPainter.computeLineMetrics();
      if (qLines.length != 3) {
        mismatches.add('qLines.length: expected 3, actual ${qLines.length}');
      } else {
        checkWidth('qLine0', qLines[0].width, 266.3);
        checkWidth('qLine1', qLines[1].width, 314.3);
        checkWidth('qLine2', qLines[2].width, 282.7);
      }

      final expBody = tester.widget<Text>(
        find.byKey(const ValueKey('review-explanation-body-0')),
      );
      final expPainter = TextPainter(
        text: TextSpan(text: expBody.data, style: expBody.style),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: 322);
      final expLines = expPainter.computeLineMetrics();
      if (expLines.isNotEmpty) {
        checkWidth('expLine0', expLines[0].width, 302.7);
      }

      debugPrint(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));
    });
  });

  group('ReviewAnswersScreen states, scrolling & semantics', () {
    testWidgets('renders correct, wrong (A), and unanswered states & colours', (
      tester,
    ) async {
      // Wrong attempt: answered A (0) on Q1, correct is B (1).
      final wrongAttempt = MockAttempt(
        mockTestId: _physicsCh1.id,
        answers: const [0, 1, 1],
        correctCount: 2,
        total: 3,
      );
      await tester.pumpWidget(_buildReviewApp(attempt: wrongAttempt));
      await tester.pumpAndSettle();

      final optA = tester.widget<Material>(
        find.byKey(const ValueKey('review-option-0-0')),
      );
      expect(optA.color, AppColors.errorSurface);
      expect(
        (optA.shape! as RoundedRectangleBorder).side.color,
        AppColors.errorBorder,
      );
      final circleA = tester.widget<Container>(
        find.byKey(const ValueKey('review-option-circle-0-0')),
      );
      expect(
        (circleA.decoration! as BoxDecoration).color,
        ColorPalette.reviewWrongInk,
      );
      expect(find.byKey(const ValueKey('review-option-icon-0-0')), findsOne);

      final optB = tester.widget<Material>(
        find.byKey(const ValueKey('review-option-0-1')),
      );
      expect(optB.color, AppColors.subjectBiology);
      expect(
        (optB.shape! as RoundedRectangleBorder).side.color,
        AppColors.successBorder,
      );
      final circleB = tester.widget<Container>(
        find.byKey(const ValueKey('review-option-circle-0-1')),
      );
      expect(
        (circleB.decoration! as BoxDecoration).color,
        AppColors.successInk,
      );
      expect(find.byKey(const ValueKey('review-option-icon-0-1')), findsOne);
      expect(find.text('Correct answer: Nichrome'), findsOneWidget);

      // Unanswered: only B green.
      final unansweredAttempt = MockAttempt(
        mockTestId: _physicsCh1.id,
        answers: const [null, null, null],
        correctCount: 0,
        total: 3,
      );
      await tester.pumpWidget(_buildReviewApp(attempt: unansweredAttempt));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('review-option-icon-0-0')),
        findsNothing,
      );
      expect(find.byKey(const ValueKey('review-option-icon-0-1')), findsOne);
    });

    testWidgets('scrolls all 3 blocks with 24px gap and docked CTA', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      final attempt = MockAttempt(
        mockTestId: _physicsCh1.id,
        answers: const [1, 1, 1],
        correctCount: 3,
        total: 3,
      );
      await tester.pumpWidget(_buildReviewApp(attempt: attempt));
      await tester.pumpAndSettle();

      final block0 = tester.getRect(
        find.byKey(const ValueKey('review-block-0')),
      );
      final block1 = tester.getRect(
        find.byKey(const ValueKey('review-block-1')),
      );
      expect(block1.top - block0.bottom, closeTo(24, 1.5));

      final ctaBefore = tester.getRect(
        find.byKey(const ValueKey('review-cta-button')),
      );
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('review-explanation-card-2')),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      final ctaAfter = tester.getRect(
        find.byKey(const ValueKey('review-cta-button')),
      );
      expect(ctaAfter, ctaBefore);
    });

    testWidgets('exposes option and explanation semantics', (tester) async {
      final handle = tester.ensureSemantics();
      final attempt = MockAttempt(
        mockTestId: _physicsCh1.id,
        answers: const [0, 1, 1],
        correctCount: 2,
        total: 3,
      );
      await tester.pumpWidget(_buildReviewApp(attempt: attempt));
      await tester.pumpAndSettle();

      expect(
        find.bySemanticsLabel('A, Copper, your answer, incorrect, 1 of 4'),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel('B, Nichrome, correct answer, 2 of 4'),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(
          'Correct answer: Nichrome. Nichrome can get very hot without quickly oxidizing, which makes it useful in heating elements.',
        ),
        findsOneWidget,
      );
      handle.dispose();
    });
  });
}
