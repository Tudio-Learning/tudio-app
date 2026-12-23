import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/color_palette.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/mock_test.dart';
import '../widgets/mock_test_icons.dart';

/// Isolated layout constants for Figma "12 · Test results".
///
/// This frame uses a slightly different grid (22px margin, 42px circle, 52px
/// CTA, #F4F7FC background). Keep all numbers here so the screen can be aligned
/// with the main design-system grid later in one place.
abstract final class ResultsLayout {
  static const double horizontalMargin = 22;
  static const double headerTop = 48;
  static const double headerCircleSize = 42;
  static const double headerTitleGap = 13; // 22 + 42 + 13 = 77
  static const double badgeTopOffset = 5; // 48 + 5 = 53
  static const double badgeHeight = 30;
  static const double badgeHorizontalPadding = 17;
  static const double headerToHeroGap = 16; // 90 + 16 = 106
  static const double heroHeight = 254;
  static const double heroCompactHeight = 200;
  static const double heroNoStarHeight = 150;
  static const double heroRadius = 30;
  static const double heroStarImageWidth = 138; // 414 / 3
  static const double heroStarImageHeight = 122; // 366 / 3
  // Non-transparent artwork bbox inside score_star.png is (24,33)-(386,323)
  // = 363x291. At 1/3 scale, offset is (8,11) -> lands on x 134.3..255.3, y 120.7..217.7.
  static const double heroStarLeft = 104.3; // (134.3 - 22) - 8
  static const double heroStarTop = 3.7; // (120.7 - 106) - 11
  static const double heroToStatsGap = 16; // 360 + 16 = 376
  static const double statCardHeight = 86;
  static const double statCardGap = 5;
  static const double statCardRadius = 20;
  static const double statsToHeadingGap = 25; // 462 + 25 = 487
  static const double headingToSummaryGap = 9;
  static const double summaryHeight = 66;
  static const double summaryRadius = 20;
  static const double summaryCircleSize = 42;
  static const double secondaryButtonHeight = 46;
  static const double secondaryButtonGap = 10;
  static const double buttonsToCtaGap = 15;
  static const double ctaHeight = 52;
  static const double dockFadeHeight = 24;
  static const double dockBottomMin = 42; // 844 - 52 - 750 = 42
}

/// Adaptive density levels for `TestResultsScreen` so the bottom dock stays
/// visible on shorter screens.
enum ResultsDensityLevel {
  /// L0: pixel-exact Figma spec (390×844+).
  l0Design,

  /// L1: compact hero (star scaled 0.7, hero H200, tighter gaps).
  l1CompactHero,

  /// L2: hero without star artwork (H150).
  l2NoStar,

  /// L3: scrollable body above docked action group.
  l3Scroll,
}

// DERIVED: provisional stat number style (~27px Inter 800, -1.7 tracking).
// TODO(design-system): promote to AppTypography if confirmed.
const TextStyle _statNumberStyle = TextStyle(
  fontFamily: AppTypography.interFontFamily,
  fontSize: 27,
  height: 30 / 27,
  fontWeight: FontWeight.w800,
  letterSpacing: -1.7,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textPrimary,
);

// DERIVED: section heading matching question prompt style (~22/25 w800).
const TextStyle _sectionHeadingStyle = TextStyle(
  fontFamily: AppTypography.interFontFamily,
  fontSize: 22,
  height: 25 / 22,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.15,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textPrimary,
);

/// Stars earned per correct answer (matches Figma sample: 9 * 5 = 45).
const int starsPerCorrectAnswer = 5;

/// Computed metrics derived from a real [MockAttempt].
@immutable
class TestResultsStats {
  const TestResultsStats({
    required this.total,
    required this.correct,
    required this.answered,
    required this.incorrect,
    required this.scorePercent,
    required this.completedPercent,
    required this.starsEarned,
  });

  factory TestResultsStats.fromAttempt(MockAttempt attempt) {
    final total = attempt.total;
    final correct = attempt.correctCount.clamp(0, total);
    final answered = attempt.answers
        .where((a) => a != null)
        .length
        .clamp(0, total);
    final incorrect = (answered - correct).clamp(0, total);
    final scorePercent = total == 0 ? 0 : (correct / total * 100).round();
    final completedPercent = total == 0 ? 0 : (answered / total * 100).round();
    final starsEarned = correct * starsPerCorrectAnswer;
    return TestResultsStats(
      total: total,
      correct: correct,
      answered: answered,
      incorrect: incorrect,
      scorePercent: scorePercent,
      completedPercent: completedPercent,
      starsEarned: starsEarned,
    );
  }

  final int total;
  final int correct;
  final int answered;
  final int incorrect;
  final int scorePercent;
  final int completedPercent;
  final int starsEarned;
}

/// Test Results screen matching Figma "12 · Test results".
class TestResultsScreen extends StatelessWidget {
  const TestResultsScreen({
    super.key,
    required this.test,
    required this.attempt,
    required this.onReviewAnswers,
    required this.onTryAgain,
    required this.onContinueLearning,
    required this.onSummaryTap,
    this.onDensitySelected,
  });

  final MockTest test;
  final MockAttempt attempt;
  final VoidCallback onReviewAnswers;
  final VoidCallback onTryAgain;
  final VoidCallback onContinueLearning;
  final VoidCallback onSummaryTap;
  final ValueChanged<ResultsDensityLevel>? onDensitySelected;

  ResultsDensityLevel _pickDensity({
    required double viewportHeight,
    required double topOffset,
    required double dockHeight,
  }) {
    final available = viewportHeight - dockHeight - 12.0;
    const headerH = ResultsLayout.headerCircleSize;
    const bodyFixed =
        ResultsLayout.heroToStatsGap +
        ResultsLayout.statCardHeight +
        ResultsLayout.statsToHeadingGap +
        25.0 + // heading
        ResultsLayout.headingToSummaryGap +
        ResultsLayout.summaryHeight;

    final l0Bottom =
        topOffset +
        headerH +
        ResultsLayout.headerToHeroGap +
        ResultsLayout.heroHeight +
        bodyFixed;
    if (l0Bottom <= available) return ResultsDensityLevel.l0Design;

    final l1Bottom =
        topOffset +
        headerH +
        12.0 +
        ResultsLayout.heroCompactHeight +
        12.0 +
        ResultsLayout.statCardHeight +
        18.0 +
        25.0 +
        8.0 +
        ResultsLayout.summaryHeight;
    if (l1Bottom <= available) return ResultsDensityLevel.l1CompactHero;

    final l2Bottom =
        topOffset +
        headerH +
        12.0 +
        ResultsLayout.heroNoStarHeight +
        12.0 +
        ResultsLayout.statCardHeight +
        18.0 +
        25.0 +
        8.0 +
        ResultsLayout.summaryHeight;
    if (l2Bottom <= available) return ResultsDensityLevel.l2NoStar;

    return ResultsDensityLevel.l3Scroll;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stats = TestResultsStats.fromAttempt(attempt);
    final padding = MediaQuery.paddingOf(context);
    final topOffset = padding.top >= 40
        ? ResultsLayout.headerTop
        : (padding.top > 0 ? padding.top + 8.0 : 16.0);
    final ctaBottom = math.max(
      padding.bottom + 8.0,
      ResultsLayout.dockBottomMin,
    );
    final dockHeight =
        ctaBottom +
        ResultsLayout.ctaHeight +
        ResultsLayout.buttonsToCtaGap +
        ResultsLayout.secondaryButtonHeight;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) onContinueLearning();
      },
      child: Scaffold(
        backgroundColor: ColorPalette.resultsCanvas,
        body: LayoutBuilder(
          builder: (context, constraints) {
            final level = _pickDensity(
              viewportHeight: constraints.maxHeight,
              topOffset: topOffset,
              dockHeight: dockHeight,
            );
            onDensitySelected?.call(level);

            final compact =
                level == ResultsDensityLevel.l1CompactHero ||
                level == ResultsDensityLevel.l3Scroll;
            final hideStar = level == ResultsDensityLevel.l2NoStar;
            final isL0 = level == ResultsDensityLevel.l0Design;

            final heroGap = isL0 ? ResultsLayout.headerToHeroGap : 12.0;
            final statsGap = isL0 ? ResultsLayout.heroToStatsGap : 12.0;
            final headingGap = isL0 ? ResultsLayout.statsToHeadingGap : 18.0;
            final summaryGap = isL0 ? ResultsLayout.headingToSummaryGap : 8.0;

            return Stack(
              fit: StackFit.expand,
              children: [
                SingleChildScrollView(
                  physics: level == ResultsDensityLevel.l3Scroll
                      ? null
                      : const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.only(bottom: dockHeight + 16.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: ResultsLayout.horizontalMargin,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: topOffset),
                        _ResultsHeader(
                          title: l10n.resultsBarTitle,
                          badgeLabel: l10n.resultsBadgeComplete,
                          closeSemanticsLabel: l10n.resultsCloseSemantics,
                          onClose: onContinueLearning,
                        ),
                        SizedBox(height: heroGap),
                        _ResultsHeroCard(
                          overline: l10n.reviewOverline(
                            test.subjectDisplayName,
                            test.chapterNumber,
                          ),
                          scoreTitle: l10n.resultsScoreTitle(
                            stats.scorePercent,
                          ),
                          message: l10n.resultsStarsMessage(
                            stats.scorePercent,
                            stats.starsEarned,
                          ),
                          compact: compact,
                          hideStar: hideStar,
                        ),
                        SizedBox(height: statsGap),
                        Row(
                          children: [
                            Expanded(
                              child: _StatCard(
                                cardKey: const ValueKey('results-stat-correct'),
                                value: '${stats.correct}',
                                label: l10n.resultsStatCorrect,
                                color: AppColors.resultCorrect,
                                semanticsLabel: l10n
                                    .resultsStatCorrectSemantics(stats.correct),
                              ),
                            ),
                            const SizedBox(width: ResultsLayout.statCardGap),
                            Expanded(
                              child: _StatCard(
                                cardKey: const ValueKey(
                                  'results-stat-incorrect',
                                ),
                                value: '${stats.incorrect}',
                                label: l10n.resultsStatIncorrect,
                                color: AppColors.resultIncorrect,
                                semanticsLabel: l10n
                                    .resultsStatIncorrectSemantics(
                                      stats.incorrect,
                                    ),
                              ),
                            ),
                            const SizedBox(width: ResultsLayout.statCardGap),
                            Expanded(
                              child: _StatCard(
                                cardKey: const ValueKey(
                                  'results-stat-completed',
                                ),
                                value: '${stats.completedPercent}%',
                                label: l10n.resultsStatCompleted,
                                color: ColorPalette.resultsCompletedBg,
                                semanticsLabel: l10n
                                    .resultsStatCompletedSemantics(
                                      stats.completedPercent,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: headingGap),
                        Text(
                          l10n.resultsSectionSummary,
                          key: const ValueKey('results-summary-heading'),
                          style: _sectionHeadingStyle,
                        ),
                        SizedBox(height: summaryGap),
                        _SummaryCard(
                          chapterTitle: test.chapterTitle,
                          subtitle: l10n.resultsSummarySubtitle(
                            test.subjectDisplayName,
                            test.syllabusLabel,
                          ),
                          onTap: onSummaryTap,
                        ),
                      ],
                    ),
                  ),
                ),
                // Docked buttons row + primary CTA with soft fade above.
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      IgnorePointer(
                        child: Container(
                          height: ResultsLayout.dockFadeHeight,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                ColorPalette.resultsCanvas.withValues(alpha: 0),
                                ColorPalette.resultsCanvas,
                              ],
                            ),
                          ),
                        ),
                      ),
                      ColoredBox(
                        color: ColorPalette.resultsCanvas,
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            ResultsLayout.horizontalMargin,
                            0,
                            ResultsLayout.horizontalMargin,
                            ctaBottom,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: _PillActionButton(
                                      buttonKey: const ValueKey(
                                        'results-review-button',
                                      ),
                                      label: l10n.resultsReviewAnswers,
                                      backgroundColor: AppColors.surfaceCard,
                                      foregroundColor: AppColors.textPrimary,
                                      onPressed: onReviewAnswers,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: ResultsLayout.secondaryButtonGap,
                                  ),
                                  Expanded(
                                    child: _PillActionButton(
                                      buttonKey: const ValueKey(
                                        'results-try-again-button',
                                      ),
                                      label: l10n.resultsTryAgain,
                                      backgroundColor: AppColors.actionSubtle,
                                      foregroundColor: AppColors.actionPrimary,
                                      onPressed: onTryAgain,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: ResultsLayout.buttonsToCtaGap,
                              ),
                              AppPrimaryButton(
                                key: const ValueKey('results-continue-button'),
                                label: l10n.resultsContinueLearning,
                                minHeight: ResultsLayout.ctaHeight,
                                labelStyle: AppTypography.bodyStrong.copyWith(
                                  letterSpacing: 0.25,
                                ),
                                arrowSize: 22,
                                arrowEndPadding: 15,
                                onPressed: onContinueLearning,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ResultsHeader extends StatelessWidget {
  const _ResultsHeader({
    required this.title,
    required this.badgeLabel,
    required this.closeSemanticsLabel,
    required this.onClose,
  });

  final String title;
  final String badgeLabel;
  final String closeSemanticsLabel;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ResultsLayout.headerCircleSize,
      child: Row(
        children: [
          Semantics(
            button: true,
            label: closeSemanticsLabel,
            excludeSemantics: true,
            child: Material(
              key: const ValueKey('results-close-button'),
              color: AppColors.surfaceCard,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: onClose,
                customBorder: const CircleBorder(),
                child: const SizedBox(
                  width: ResultsLayout.headerCircleSize,
                  height: ResultsLayout.headerCircleSize,
                  child: Center(
                    child: ExcludeSemantics(
                      child: CustomPaint(
                        size: Size(14, 10),
                        painter: CheckMarkPainter(
                          color: AppColors.actionPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: ResultsLayout.headerTitleGap),
          Expanded(
            child: Text(
              title,
              key: const ValueKey('results-bar-title'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.bodyStrong.copyWith(letterSpacing: 0.23),
            ),
          ),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: ResultsLayout.badgeHeight,
            ),
            child: AppContextBadge(
              key: const ValueKey('results-complete-badge'),
              label: badgeLabel,
              onDark: true,
              horizontalPadding: ResultsLayout.badgeHorizontalPadding,
              verticalPadding: 7,
              labelStyle: AppTypography.labelDefault.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultsHeroCard extends StatelessWidget {
  const _ResultsHeroCard({
    required this.overline,
    required this.scoreTitle,
    required this.message,
    required this.compact,
    required this.hideStar,
  });

  final String overline;
  final String scoreTitle;
  final String message;
  final bool compact;
  final bool hideStar;

  @override
  Widget build(BuildContext context) {
    final double height;
    if (hideStar) {
      height = ResultsLayout.heroNoStarHeight;
    } else if (compact) {
      height = ResultsLayout.heroCompactHeight;
    } else {
      height = ResultsLayout.heroHeight;
    }

    return Container(
      key: const ValueKey('results-hero-card'),
      height: height,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(ResultsLayout.heroRadius),
        ),
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [ColorPalette.resultsHeroBottom, ColorPalette.resultsHeroTop],
        ),
      ),
      child: Stack(
        children: [
          if (!hideStar)
            Positioned(
              left: compact ? 0 : ResultsLayout.heroStarLeft,
              right: compact ? 0 : null,
              top: compact ? 8 : ResultsLayout.heroStarTop,
              child: ExcludeSemantics(
                child: Align(
                  alignment: compact ? Alignment.topCenter : Alignment.topLeft,
                  child: Image.asset(
                    'assets/images/results/score_star.png',
                    key: const ValueKey('results-star-art'),
                    width:
                        ResultsLayout.heroStarImageWidth * (compact ? 0.7 : 1),
                    height:
                        ResultsLayout.heroStarImageHeight * (compact ? 0.7 : 1),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          Positioned(
            left: 20,
            right: 20,
            bottom: compact ? 14 : 22,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  overline,
                  key: const ValueKey('results-hero-overline'),
                  textAlign: TextAlign.center,
                  style: AppTypography.labelOverline.copyWith(
                    fontSize: 11,
                    height: 15 / 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.13,
                    color: AppColors.textOnAction,
                  ),
                ),
                SizedBox(height: compact ? 2 : 8),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    scoreTitle,
                    key: const ValueKey('results-hero-score'),
                    textAlign: TextAlign.center,
                    style: AppTypography.displayScore.copyWith(
                      color: AppColors.textOnAction,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ),
                SizedBox(height: compact ? 4 : 8),
                Text(
                  message,
                  key: const ValueKey('results-hero-message'),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.labelAction.copyWith(
                    letterSpacing: -0.19,
                    color: AppColors.textOnAction,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.cardKey,
    required this.value,
    required this.label,
    required this.color,
    required this.semanticsLabel,
  });

  final Key cardKey;
  final String value;
  final String label;
  final Color color;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      excludeSemantics: true,
      child: Container(
        key: cardKey,
        height: ResultsLayout.statCardHeight,
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.all(
            Radius.circular(ResultsLayout.statCardRadius),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                key: ValueKey('${(cardKey as ValueKey<String>).value}-value'),
                style: _statNumberStyle,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              key: ValueKey('${(cardKey as ValueKey<String>).value}-label'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelDefault.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.chapterTitle,
    required this.subtitle,
    required this.onTap,
  });

  final String chapterTitle;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$chapterTitle, $subtitle',
      excludeSemantics: true,
      child: Material(
        key: const ValueKey('results-summary-card'),
        color: AppColors.surfaceCard,
        borderRadius: const BorderRadius.all(
          Radius.circular(ResultsLayout.summaryRadius),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: const BorderRadius.all(
            Radius.circular(ResultsLayout.summaryRadius),
          ),
          child: SizedBox(
            height: ResultsLayout.summaryHeight,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 14, 0),
              child: Row(
                children: [
                  ExcludeSemantics(
                    child: Container(
                      key: const ValueKey('results-summary-circle'),
                      width: ResultsLayout.summaryCircleSize,
                      height: ResultsLayout.summaryCircleSize,
                      decoration: const BoxDecoration(
                        color: AppColors.actionSubtle,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const CustomPaint(
                        size: Size(14.7, 18),
                        painter: BoltMarkPainter(color: AppColors.actionAccent),
                      ),
                    ),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          chapterTitle,
                          key: const ValueKey('results-summary-title'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodyStrong.copyWith(
                            letterSpacing: -0.21,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          subtitle,
                          key: const ValueKey('results-summary-subtitle'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodySmall.copyWith(
                            letterSpacing: 0.26,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const ExcludeSemantics(
                    child: Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: AppColors.actionAccent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PillActionButton extends StatelessWidget {
  const _PillActionButton({
    required this.buttonKey,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onPressed,
  });

  final Key buttonKey;
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Material(
        key: buttonKey,
        color: backgroundColor,
        borderRadius: const BorderRadius.all(Radius.circular(999)),
        child: InkWell(
          onTap: onPressed,
          borderRadius: const BorderRadius.all(Radius.circular(999)),
          child: SizedBox(
            height: ResultsLayout.secondaryButtonHeight,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodySmall.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.33,
                    color: foregroundColor,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
