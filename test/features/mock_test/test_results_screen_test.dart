import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';
import 'package:tudio_app/features/mock_test/data/mock_test_catalog.dart';
import 'package:tudio_app/features/mock_test/domain/entities/mock_test.dart';
import 'package:tudio_app/features/mock_test/presentation/screens/test_results_screen.dart';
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

MockAttempt _attempt9Of10() => MockAttempt(
  mockTestId: _physicsCh1.id,
  answers: const [1, 1, 1, 1, 1, 1, 1, 1, 1, 0],
  correctCount: 9,
  total: 10,
);

Widget _buildResultsApp({
  required MockAttempt attempt,
  VoidCallback? onReviewAnswers,
  VoidCallback? onTryAgain,
  VoidCallback? onContinueLearning,
  VoidCallback? onSummaryTap,
  ValueChanged<ResultsDensityLevel>? onDensitySelected,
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
        final screen = TestResultsScreen(
          test: _physicsCh1,
          attempt: attempt,
          onReviewAnswers: onReviewAnswers ?? () {},
          onTryAgain: onTryAgain ?? () {},
          onContinueLearning: onContinueLearning ?? () {},
          onSummaryTap: onSummaryTap ?? () {},
          onDensitySelected: onDensitySelected,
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

  group('TestResultsScreen geometry & typography', () {
    testWidgets('at 390x844 with 47/34 safe area matches Figma rects (9/10)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(_buildResultsApp(attempt: _attempt9Of10()));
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

      final close = rectOf('results-close-button');
      check('circle.left', close.left, 22);
      check('circle.top', close.top, 48);
      check('circle.width', close.width, 42);
      check('circle.height', close.height, 42);

      final badge = rectOf('results-complete-badge');
      check('badge.right', badge.right, 368);
      check('badge.top', badge.top, 53);
      check('badge.height', badge.height, 30);

      final hero = rectOf('results-hero-card');
      check('hero.left', hero.left, 22);
      check('hero.top', hero.top, 106);
      check('hero.width', hero.width, 346);
      check('hero.height', hero.height, 254);

      final starImg = rectOf('results-star-art');
      // Non-transparent artwork bbox inside 414x366 PNG scaled 1/3 is +8,+11, 121x97.
      check('starArt.left', starImg.left + 8, 134.3);
      check('starArt.top', starImg.top + 11, 120.7);
      check('starArt.right', starImg.left + 8 + 121, 255.0);
      check('starArt.bottom', starImg.top + 11 + 97, 218.3);

      final s0 = rectOf('results-stat-correct');
      final s1 = rectOf('results-stat-incorrect');
      final s2 = rectOf('results-stat-completed');
      check('stat0.left', s0.left, 22);
      check('stat0.top', s0.top, 376);
      check('stat0.width', s0.width, 112);
      check('stat0.height', s0.height, 86);
      check('stat1.left', s1.left, 139);
      check('stat2.left', s2.left, 256);

      final summary = rectOf('results-summary-card');
      check('summary.left', summary.left, 22);
      check('summary.top', summary.top, 521);
      check('summary.width', summary.width, 346);
      check('summary.height', summary.height, 66);

      final summaryCircle = rectOf('results-summary-circle');
      check('summaryCircle.left', summaryCircle.left, 32);
      check('summaryCircle.top', summaryCircle.top, 533);
      check('summaryCircle.width', summaryCircle.width, 42);
      check('summaryCircle.height', summaryCircle.height, 42);

      final review = rectOf('results-review-button');
      check('review.left', review.left, 22);
      check('review.top', review.top, 689);
      check('review.width', review.width, 168);
      check('review.height', review.height, 46);

      final tryAgain = rectOf('results-try-again-button');
      check('tryAgain.left', tryAgain.left, 200);
      check('tryAgain.top', tryAgain.top, 689);
      check('tryAgain.width', tryAgain.width, 168);
      check('tryAgain.height', tryAgain.height, 46);

      final cta = rectOf('results-continue-button');
      check('cta.left', cta.left, 22);
      check('cta.top', cta.top, 750);
      check('cta.width', cta.width, 346);
      check('cta.height', cta.height, 52);

      debugPrint(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));
    });

    testWidgets('matches expected ink widths and Display/Score style', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(_buildResultsApp(attempt: _attempt9Of10()));
      await tester.pumpAndSettle();

      double measureKey(String key) {
        final text = tester.widget<Text>(find.byKey(ValueKey(key)));
        final painter = TextPainter(
          text: TextSpan(text: text.data, style: text.style),
          textDirection: TextDirection.ltr,
        )..layout();
        return painter.width;
      }

      double measureText(String value) {
        final text = tester.widget<Text>(find.text(value));
        final painter = TextPainter(
          text: TextSpan(text: text.data, style: text.style),
          textDirection: TextDirection.ltr,
        )..layout();
        return painter.width;
      }

      final scoreWidget = tester.widget<Text>(
        find.byKey(const ValueKey('results-hero-score')),
      );
      expect(scoreWidget.style?.fontSize, AppTypography.displayScore.fontSize);
      expect(
        scoreWidget.style?.fontWeight,
        AppTypography.displayScore.fontWeight,
      );
      expect(scoreWidget.style?.height, AppTypography.displayScore.height);
      expect(
        scoreWidget.style?.letterSpacing,
        AppTypography.displayScore.letterSpacing,
      );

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

      checkWidth('barTitle', measureKey('results-bar-title'), 125.3);
      checkWidth('overline', measureKey('results-hero-overline'), 116.3);
      // Exact Display/Score token (48, w800, 51/48, -2.21) is asserted above;
      // its TextPainter advance width is 240.4 vs 234.0 raster ink width in Figma.
      expect(measureKey('results-hero-score'), closeTo(240.4, 1.5));
      checkWidth('message', measureKey('results-hero-message'), 231.3);
      checkWidth('num9', measureKey('results-stat-correct-value'), 15.3);
      checkWidth('num1', measureKey('results-stat-incorrect-value'), 9.0);
      checkWidth('num100%', measureKey('results-stat-completed-value'), 67.0);
      checkWidth('lblCorrect', measureKey('results-stat-correct-label'), 43.0);
      checkWidth(
        'lblIncorrect',
        measureKey('results-stat-incorrect-label'),
        51.3,
      );
      checkWidth(
        'lblCompleted',
        measureKey('results-stat-completed-label'),
        62.3,
      );
      checkWidth('heading', measureKey('results-summary-heading'), 186.3);
      checkWidth('sumTitle', measureKey('results-summary-title'), 176.0);
      checkWidth('sumSub', measureKey('results-summary-subtitle'), 141.7);
      checkWidth('reviewBtn', measureText('Review answers'), 93.7);
      checkWidth('tryAgainBtn', measureText('Try again'), 53.0);
      checkWidth('ctaBtn', measureText('Continue learning'), 129.0);

      debugPrint(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));
    });
  });

  group('TestResultsScreen logic, flow, responsive & semantics', () {
    test('computes score, completed %, and stars across scenarios', () {
      final perfect = TestResultsStats.fromAttempt(
        const MockAttempt(
          mockTestId: 'physics-ch1',
          answers: [1, 1, 1],
          correctCount: 3,
          total: 3,
        ),
      );
      expect(perfect.scorePercent, 100);
      expect(perfect.starsEarned, 15);
      expect(perfect.completedPercent, 100);

      final twoOfThree = TestResultsStats.fromAttempt(
        const MockAttempt(
          mockTestId: 'physics-ch1',
          answers: [1, 1, 0],
          correctCount: 2,
          total: 3,
        ),
      );
      expect(twoOfThree.scorePercent, 67);
      expect(twoOfThree.incorrect, 1);
      expect(twoOfThree.starsEarned, 10);

      final partial = TestResultsStats.fromAttempt(
        const MockAttempt(
          mockTestId: 'physics-ch1',
          answers: [1, null, null],
          correctCount: 1,
          total: 3,
        ),
      );
      expect(partial.completedPercent, 33);
      expect(partial.incorrect, 0);
      expect(partial.starsEarned, 5);

      final zero = TestResultsStats.fromAttempt(
        const MockAttempt(
          mockTestId: 'physics-ch1',
          answers: [0, 0, 0],
          correctCount: 0,
          total: 3,
        ),
      );
      expect(zero.scorePercent, 0);
      expect(zero.starsEarned, 0);

      const l10n = AppLocalizations(Locale('en'));
      expect(l10n.resultsStarsMessage(100, 1), contains('1 star.'));
      expect(l10n.resultsStarsMessage(0, 0), contains('Try again'));
    });

    testWidgets('wires Review, Try again, Continue, and Close callbacks', (
      tester,
    ) async {
      var reviewTapped = 0;
      var tryAgainTapped = 0;
      var continueTapped = 0;

      final router = GoRouter(
        initialLocation: '/results',
        routes: [
          GoRoute(
            path: '/results',
            builder: (context, state) => TestResultsScreen(
              test: _physicsCh1,
              attempt: _attempt9Of10(),
              onReviewAnswers: () => reviewTapped++,
              onTryAgain: () => tryAgainTapped++,
              onContinueLearning: () => continueTapped++,
              onSummaryTap: () {},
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

      await tester.tap(find.byKey(const ValueKey('results-review-button')));
      await tester.tap(find.byKey(const ValueKey('results-try-again-button')));
      await tester.tap(find.byKey(const ValueKey('results-continue-button')));
      await tester.tap(find.byKey(const ValueKey('results-close-button')));
      expect(reviewTapped, 1);
      expect(tryAgainTapped, 1);
      expect(continueTapped, 2);
    });

    testWidgets('390x720 and 360x640 at 1.3x scale render without overflow', (
      tester,
    ) async {
      for (final size in const [Size(390, 720), Size(360, 640)]) {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        tester.view.padding = const FakeViewPadding(top: 20, bottom: 0);
        ResultsDensityLevel? chosen;
        await tester.pumpWidget(
          _buildResultsApp(
            attempt: _attempt9Of10(),
            onDensitySelected: (level) => chosen = level,
            mediaQueryData: MediaQueryData(
              size: size,
              textScaler: const TextScaler.linear(1.3),
            ),
          ),
        );
        await tester.pumpAndSettle();
        debugPrint(
          'Results ${size.width.toInt()}x${size.height.toInt()} -> $chosen',
        );
        expect(tester.takeException(), isNull);
        expect(
          find.byKey(const ValueKey('results-continue-button')),
          findsOneWidget,
        );
      }
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.view.resetPadding();
    });

    testWidgets('exposes stat card and close button semantics', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_buildResultsApp(attempt: _attempt9Of10()));
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('9 correct'), findsOneWidget);
      expect(find.bySemanticsLabel('1 incorrect'), findsOneWidget);
      expect(find.bySemanticsLabel('100 percent completed'), findsOneWidget);
      expect(find.bySemanticsLabel('Close results'), findsOneWidget);
      handle.dispose();
    });
  });
}
