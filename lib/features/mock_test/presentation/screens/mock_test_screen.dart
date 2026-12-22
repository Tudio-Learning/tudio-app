import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/components/app_screen_bar.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/color_palette.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/mock_test.dart';
import '../controllers/mock_test_controller.dart';
import '../widgets/mock_test_icons.dart';

// DERIVED: provisional style matching "Let's practice!" (cap ~24.7, ink ~214.3).
// TODO(design-system): replace with confirmed Figma token when available.
const TextStyle _headingPracticeStyle = TextStyle(
  fontFamily: AppTypography.interFontFamily,
  fontSize: 34,
  height: 36 / 34,
  fontWeight: FontWeight.w800,
  letterSpacing: -1.0,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textOnAction,
);

// DERIVED: compact hero title style for L2 density (28px).
const TextStyle _headingPracticeCompactStyle = TextStyle(
  fontFamily: AppTypography.interFontFamily,
  fontSize: 28,
  height: 30 / 28,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.85,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textOnAction,
);

// DERIVED: provisional style for question prompt (~22/25 w800, -0.13 tracking).
// TODO(design-system): replace with confirmed Figma token when available.
const TextStyle _headingQuestionStyle = TextStyle(
  fontFamily: AppTypography.interFontFamily,
  fontSize: 22,
  height: 25 / 22,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.13,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textPrimary,
);

// DERIVED: provisional hero overline style (white caps, ink ~162.0).
// TODO(design-system): replace with confirmed Figma token when available.
final TextStyle _heroOverlineStyle = AppTypography.labelOverline.copyWith(
  fontSize: 10,
  height: 14 / 10,
  fontWeight: FontWeight.w700,
  letterSpacing: 0.1,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textOnAction,
);

const BorderRadius _heroRadius = BorderRadius.all(Radius.circular(24));
const BorderRadius _questionCardRadius = BorderRadius.all(Radius.circular(24));
const BorderRadius _optionRadius = BorderRadius.all(Radius.circular(14));
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

const double _topBarLeftCompensated = 18;
const double _topBarTopOffsetFromSafeArea = 6;
const double _topBarSafeAreaThreshold = 40;
const double _topBarTitleGap = 11;
const double _pointsChipMinWidth = 78;
const double _pointsChipHeight = 30;
const double _pointsChipVerticalShift = 2; // lands chip at T47
const double _heroHeightFull = 125;
const double _heroHeightCompact = 72;
const double _heroTileLeft = 253.3; // 20 + 253.3 = 273.3
const double _heroTileTop = 40.7; // 105 + 40.7 = 145.7
const double _heroTileSize = 64.7;
const double _heroTextMaxWidth = 230;
const double _questionCardMinHeight = 191;
const double _questionCardPaddingH = 14;
const double _segmentHeight = 4;
const double _segmentGap = 5;
const double _optionMinHeight = 48;
const double _letterCircleSize = 30;
const double _letterCircleLeft = 10;
const double _letterToTextGap = 14;
const double _checkEndPadding = 21; // 370 - 21 = 349
const double _ctaHeight = 54;
const double _ctaFadeHeight = 28;
const double _primaryArrowSize = 22;
const double _primaryArrowEndPadding = 15;
const int _defaultPoints = 248;

const List<String> _optionLetters = ['A', 'B', 'C', 'D'];

/// Adaptive density levels ensuring all 4 options remain visible above the CTA
/// on shorter phone viewports without scaling typography.
enum MockTestDensityLevel {
  /// L0: pixel-exact Figma spec (390×844+).
  l0Design,

  /// L1: tighter vertical gaps and hugged question card bottom padding.
  l1Tight,

  /// L2: collapsed 72px hero showing only overline and 28px title.
  l2CompactHero,

  /// L3: hero hidden completely so question + all 4 options fit.
  l3NoHero,

  /// L4: scrollable fallback with full bottom clearance above docked CTA.
  l4Scroll,
}

/// Metrics derived for a single [MockTestDensityLevel].
@immutable
class _DensityMetrics {
  const _DensityMetrics({
    required this.headerToHeroGap,
    required this.heroHeight,
    required this.heroToCardGap,
    required this.cardMinHeight,
    required this.cardBottomPadding,
    required this.cardToOptionsGap,
    required this.optionGap,
    required this.showHero,
    required this.compactHero,
    required this.scrollable,
  });

  final double headerToHeroGap;
  final double heroHeight;
  final double heroToCardGap;
  final double cardMinHeight;
  final double cardBottomPadding;
  final double cardToOptionsGap;
  final double optionGap;
  final bool showHero;
  final bool compactHero;
  final bool scrollable;
}

_DensityMetrics _metricsFor(MockTestDensityLevel level) {
  switch (level) {
    case MockTestDensityLevel.l0Design:
      return const _DensityMetrics(
        headerToHeroGap: 20,
        heroHeight: _heroHeightFull,
        heroToCardGap: 16,
        cardMinHeight: _questionCardMinHeight,
        cardBottomPadding: 20,
        cardToOptionsGap: 18,
        optionGap: 11,
        showHero: true,
        compactHero: false,
        scrollable: false,
      );
    case MockTestDensityLevel.l1Tight:
      // DERIVED: tightened vertical spacing to fit shorter screens.
      return const _DensityMetrics(
        headerToHeroGap: 12,
        heroHeight: _heroHeightFull,
        heroToCardGap: 12,
        cardMinHeight: 0,
        cardBottomPadding: 14,
        cardToOptionsGap: 12,
        optionGap: 8,
        showHero: true,
        compactHero: false,
        scrollable: false,
      );
    case MockTestDensityLevel.l2CompactHero:
      // DERIVED: compact 72px hero without sub-line or illustration.
      return const _DensityMetrics(
        headerToHeroGap: 12,
        heroHeight: _heroHeightCompact,
        heroToCardGap: 12,
        cardMinHeight: 0,
        cardBottomPadding: 14,
        cardToOptionsGap: 12,
        optionGap: 8,
        showHero: true,
        compactHero: true,
        scrollable: false,
      );
    case MockTestDensityLevel.l3NoHero:
      // DERIVED: hero hidden so all 4 options stay visible without scroll.
      return const _DensityMetrics(
        headerToHeroGap: 0,
        heroHeight: 0,
        heroToCardGap: 12,
        cardMinHeight: 0,
        cardBottomPadding: 14,
        cardToOptionsGap: 12,
        optionGap: 8,
        showHero: false,
        compactHero: false,
        scrollable: false,
      );
    case MockTestDensityLevel.l4Scroll:
      // DERIVED: scroll fallback for long questions or large text scales.
      return const _DensityMetrics(
        headerToHeroGap: 12,
        heroHeight: _heroHeightCompact,
        heroToCardGap: 12,
        cardMinHeight: 0,
        cardBottomPadding: 14,
        cardToOptionsGap: 12,
        optionGap: 8,
        showHero: true,
        compactHero: true,
        scrollable: true,
      );
  }
}

/// Multiple-choice chapter practice test matching Figma "11 · Mock test".
class MockTestScreen extends StatefulWidget {
  const MockTestScreen({
    super.key,
    required this.test,
    this.points = _defaultPoints,
    this.controller,
    this.onFinished,
    this.onAttemptFinished,
    this.onDensitySelected,
  });

  final MockTest test;

  /// Current student points displayed in the header chip (defaults to 248
  /// until a points/stats provider exists).
  final int points;

  /// Optional injected controller (used by tests and preview).
  final MockTestController? controller;

  /// Legacy score callback. Prefer [onAttemptFinished] for Review navigation.
  final void Function(int correctCount, int totalQuestions)? onFinished;

  /// Called with the completed [MockAttempt] when "Finish test" is tapped.
  final ValueChanged<MockAttempt>? onAttemptFinished;

  /// Optional diagnostic callback reporting which density level was chosen.
  final ValueChanged<MockTestDensityLevel>? onDensitySelected;

  @override
  State<MockTestScreen> createState() => _MockTestScreenState();
}

class _MockTestScreenState extends State<MockTestScreen> {
  late final MockTestController _controller;
  late final bool _ownsController;
  MockTestDensityLevel? _lastReportedLevel;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
      _ownsController = false;
    } else {
      _controller = MockTestController(test: widget.test);
      _ownsController = true;
    }
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _handleBack() {
    if (_controller.goBack()) return;
    if (context.canPop()) {
      context.pop();
    }
  }

  void _handleCta() {
    final finished = _controller.nextOrFinish();
    if (finished) {
      final attempt = _controller.buildAttempt();
      widget.onAttemptFinished?.call(attempt);
      widget.onFinished?.call(attempt.correctCount, attempt.total);
    }
  }

  double _measureTextHeight(
    String text,
    TextStyle style,
    double maxWidth,
    TextScaler textScaler, {
    int? maxLines,
  }) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
      maxLines: maxLines,
    )..layout(maxWidth: maxWidth);
    return painter.height;
  }

  MockTestDensityLevel _selectDensity({
    required double viewportWidth,
    required double availableBottom,
    required double topBarTop,
    required MockQuestion question,
    required TextScaler textScaler,
    required AppLocalizations l10n,
  }) {
    const headerHeight = 44.0;
    final contentWidth = math.max(120.0, viewportWidth - 40.0);
    final questionTextWidth = math.max(100.0, contentWidth - 30.0);
    // Card left (10) + circle (30) + gap (14) + right padding (16) = 70.
    final optionTextWidth = math.max(80.0, contentWidth - 70.0);

    final counterStyle = AppTypography.labelDefault.copyWith(
      fontSize: 11,
      height: 15 / 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.16,
    );
    final typeStyle = AppTypography.labelMetadata.copyWith(
      fontSize: 11,
      height: 15 / 11,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.15,
    );
    final optionStyle = AppTypography.bodyDefault.copyWith(
      fontWeight: FontWeight.w700,
    );

    final counterHeight = _measureTextHeight(
      l10n.mockTestQuestionCounter(
        _controller.currentNumber,
        _controller.totalQuestions,
      ),
      counterStyle,
      questionTextWidth * 0.6,
      textScaler,
      maxLines: 1,
    );
    final typeHeight = _measureTextHeight(
      l10n.mockTestTypeLine(
        _controller.currentNumber.toString().padLeft(2, '0'),
      ),
      typeStyle,
      questionTextWidth,
      textScaler,
      maxLines: 1,
    );
    final questionHeight = _measureTextHeight(
      question.text,
      _headingQuestionStyle,
      questionTextWidth,
      textScaler,
    );

    var optionsTotalHeight = 0.0;
    for (final option in question.options) {
      final textH = _measureTextHeight(
        option,
        optionStyle,
        optionTextWidth,
        textScaler,
        maxLines: 2,
      );
      optionsTotalHeight += math.max(_optionMinHeight, textH + 16.0);
    }

    final showExplanation = _controller.state.selectedOptionIndex != null;
    double explanationTotalHeight = 0;
    if (showExplanation) {
      final expHeadingH = _measureTextHeight(
        l10n.reviewCorrectAnswerHeading(
          question.options[question.correctIndex],
        ),
        AppTypography.bodyStrong,
        math.max(80.0, contentWidth - 66.0),
        textScaler,
        maxLines: 1,
      );
      final expBodyH = _measureTextHeight(
        question.explanation,
        AppTypography.bodySmall,
        math.max(80.0, contentWidth - 28.0),
        textScaler,
      );
      explanationTotalHeight =
          12.0 + math.max(30.0, expHeadingH) + 6.0 + expBodyH + 12.0;
    }

    for (final level in const [
      MockTestDensityLevel.l0Design,
      MockTestDensityLevel.l1Tight,
      MockTestDensityLevel.l2CompactHero,
      MockTestDensityLevel.l3NoHero,
    ]) {
      final m = _metricsFor(level);
      final naturalCardHeight =
          2.0 + // top + bottom 1px border
          14.0 + // top padding
          counterHeight +
          9.0 +
          _segmentHeight +
          17.0 +
          typeHeight +
          9.0 +
          questionHeight +
          m.cardBottomPadding;
      final cardHeight = math.max(m.cardMinHeight, naturalCardHeight);
      final expGap = showExplanation ? 12.0 : 0.0;
      final totalBottom =
          topBarTop +
          headerHeight +
          (m.showHero ? m.headerToHeroGap + m.heroHeight : 0.0) +
          m.heroToCardGap +
          cardHeight +
          m.cardToOptionsGap +
          optionsTotalHeight +
          m.optionGap * (question.options.length - 1) +
          expGap +
          explanationTotalHeight;
      if (totalBottom <= availableBottom) {
        return level;
      }
    }
    return MockTestDensityLevel.l4Scroll;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.paddingOf(context);
    final textScaler = MediaQuery.textScalerOf(context);
    final topBarTop = padding.top >= _topBarSafeAreaThreshold
        ? math.max(0.0, padding.top - _topBarTopOffsetFromSafeArea)
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final ctaBottomMargin = math.max(padding.bottom + 4.0, 24.0);
    final ctaDockHeight = ctaBottomMargin + _ctaHeight;

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final viewportHeight = constraints.maxHeight;
          final viewportWidth = constraints.maxWidth;
          final ctaTop = viewportHeight - ctaDockHeight;
          final availableBottom = ctaTop - 12.0;

          return ListenableBuilder(
            listenable: _controller,
            builder: (context, _) {
              final question = _controller.currentQuestion;
              final currentNumber = _controller.currentNumber;
              final total = _controller.totalQuestions;
              final twoDigit = currentNumber.toString().padLeft(2, '0');
              final selectedIndex = _controller.state.selectedOptionIndex;

              final level = _selectDensity(
                viewportWidth: viewportWidth,
                availableBottom: availableBottom,
                topBarTop: topBarTop,
                question: question,
                textScaler: textScaler,
                l10n: l10n,
              );
              if (_lastReportedLevel != level) {
                _lastReportedLevel = level;
                widget.onDensitySelected?.call(level);
              }
              final metrics = _metricsFor(level);
              final label = _controller.isLastQuestion
                  ? l10n.mockTestFinishTest
                  : l10n.mockTestNextQuestion;

              final bodyContent = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: _topBarLeftCompensated,
                      right: AppSpacing.screenInset,
                      top: topBarTop,
                    ),
                    child: AppScreenBar(
                      title: l10n.mockTestBarTitle,
                      backButtonKey: const ValueKey('mocktest-back-button'),
                      titleKey: const ValueKey('mocktest-bar-title'),
                      leadingGap: _topBarTitleGap,
                      trailingGap: AppSpacing.s8,
                      backSemanticsLabel: l10n.mockTestBackSemantics,
                      titleStyle: AppTypography.bodyStrong,
                      onBack: _handleBack,
                      trailing: Padding(
                        padding: const EdgeInsets.only(
                          bottom: _pointsChipVerticalShift,
                        ),
                        child: Semantics(
                          label: l10n.mockTestPointsSemantics(widget.points),
                          excludeSemantics: true,
                          child: Container(
                            key: const ValueKey('mocktest-points-chip'),
                            constraints: const BoxConstraints(
                              minWidth: _pointsChipMinWidth,
                              minHeight: _pointsChipHeight,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            decoration: const BoxDecoration(
                              color: AppColors.actionSubtle,
                              borderRadius: _pillRadius,
                            ),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const ExcludeSemantics(
                                  child: CustomPaint(
                                    size: Size(11, 11),
                                    painter: StarMarkPainter(
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${widget.points}',
                                  key: const ValueKey('mocktest-points-text'),
                                  style: AppTypography.labelDefault.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (metrics.showHero) ...[
                    SizedBox(height: metrics.headerToHeroGap),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenInset,
                      ),
                      child: _MockTestHeroCard(
                        test: widget.test,
                        compact: metrics.compactHero,
                      ),
                    ),
                  ],
                  SizedBox(height: metrics.heroToCardGap),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenInset,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          key: const ValueKey('mocktest-question-card'),
                          constraints: BoxConstraints(
                            minHeight: metrics.cardMinHeight,
                          ),
                          padding: EdgeInsets.fromLTRB(
                            _questionCardPaddingH,
                            14,
                            _questionCardPaddingH,
                            metrics.cardBottomPadding,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceCard,
                            borderRadius: _questionCardRadius,
                            border: Border.all(color: AppColors.borderDefault),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      l10n.mockTestQuestionCounter(
                                        currentNumber,
                                        total,
                                      ),
                                      key: const ValueKey(
                                        'mocktest-question-counter',
                                      ),
                                      style: AppTypography.labelDefault
                                          .copyWith(
                                            fontSize: 11,
                                            height: 15 / 11,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.16,
                                            color: AppColors.actionAccent,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.s8),
                                  Text(
                                    widget.test.subjectClassLine,
                                    key: const ValueKey(
                                      'mocktest-subject-class',
                                    ),
                                    style: AppTypography.labelDefault.copyWith(
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -0.12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 9),
                              _SegmentedProgressBar(
                                currentNumber: currentNumber,
                                total: total,
                                semanticsLabel: l10n.mockTestProgressSemantics(
                                  currentNumber,
                                  total,
                                ),
                              ),
                              const SizedBox(height: 17),
                              Text(
                                l10n.mockTestTypeLine(twoDigit),
                                key: const ValueKey('mocktest-type-line'),
                                style: AppTypography.labelMetadata.copyWith(
                                  fontSize: 11,
                                  height: 15 / 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.15,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 9),
                              Text(
                                question.text,
                                key: const ValueKey('mocktest-question-text'),
                                style: _headingQuestionStyle,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: metrics.cardToOptionsGap),
                        for (var i = 0; i < question.options.length; i++) ...[
                          if (i > 0) SizedBox(height: metrics.optionGap),
                          _OptionCard(
                            optionKey: ValueKey('mocktest-option-$i'),
                            circleKey: ValueKey('mocktest-option-circle-$i'),
                            checkKey: ValueKey('mocktest-option-check-$i'),
                            letter: _optionLetters[i],
                            label: question.options[i],
                            isSelected: selectedIndex == i,
                            isAnswered: selectedIndex != null,
                            isCorrect: i == question.correctIndex,
                            semanticsLabel: selectedIndex != null
                                ? l10n.reviewOptionSemantics(
                                    letter: _optionLetters[i],
                                    text: question.options[i],
                                    position: i + 1,
                                    total: question.options.length,
                                    isCorrect: i == question.correctIndex,
                                    isUserChoice: selectedIndex == i,
                                  )
                                : l10n.mockTestOptionSemantics(
                                    _optionLetters[i],
                                    question.options[i],
                                    i + 1,
                                    question.options.length,
                                    false,
                                  ),
                            onTap: selectedIndex != null
                                ? null
                                : () => _controller.selectOption(
                                    i,
                                    lockOnSelect: true,
                                  ),
                          ),
                        ],
                        if (selectedIndex != null) ...[
                          const SizedBox(height: 12),
                          _InlineExplanationCard(
                            key: const ValueKey('mocktest-explanation-card'),
                            correctOptionText:
                                question.options[question.correctIndex],
                            explanation: question.explanation,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              );

              return Stack(
                fit: StackFit.expand,
                children: [
                  SingleChildScrollView(
                    physics: metrics.scrollable
                        ? null
                        : const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.only(bottom: ctaDockHeight + 12.0),
                    child: bodyContent,
                  ),
                  // Docked primary CTA with soft fade above it.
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
                            height: _ctaFadeHeight,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppColors.surfaceCanvas.withValues(alpha: 0),
                                  AppColors.surfaceCanvas,
                                ],
                              ),
                            ),
                          ),
                        ),
                        ColoredBox(
                          color: AppColors.surfaceCanvas,
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              AppSpacing.screenInset,
                              0,
                              AppSpacing.screenInset,
                              ctaBottomMargin,
                            ),
                            child: AppPrimaryButton(
                              key: const ValueKey('mocktest-cta-button'),
                              label: label,
                              labelStyle: AppTypography.bodyStrong.copyWith(
                                letterSpacing: 0.18,
                              ),
                              arrowSize: _primaryArrowSize,
                              arrowEndPadding: _primaryArrowEndPadding,
                              onPressed: _controller.canAdvance
                                  ? _handleCta
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _MockTestHeroCard extends StatelessWidget {
  const _MockTestHeroCard({required this.test, this.compact = false});

  final MockTest test;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (compact) {
      return Container(
        key: const ValueKey('mocktest-hero-card'),
        constraints: const BoxConstraints(minHeight: _heroHeightCompact),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: const BoxDecoration(
          borderRadius: _heroRadius,
          gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [ColorPalette.loginBgBottom, AppColors.actionAccent],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                test.chapterTitle.toUpperCase(),
                key: const ValueKey('mocktest-hero-overline'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _heroOverlineStyle,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              l10n.mockTestHeroTitle,
              key: const ValueKey('mocktest-hero-title'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _headingPracticeCompactStyle,
            ),
          ],
        ),
      );
    }

    return Container(
      key: const ValueKey('mocktest-hero-card'),
      height: _heroHeightFull,
      decoration: const BoxDecoration(
        borderRadius: _heroRadius,
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [ColorPalette.loginBgBottom, AppColors.actionAccent],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 14,
            top: 13,
            width: _heroTextMaxWidth,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                test.chapterTitle.toUpperCase(),
                key: const ValueKey('mocktest-hero-overline'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _heroOverlineStyle,
              ),
            ),
          ),
          Positioned(
            left: 14,
            top: 42,
            width: _heroTextMaxWidth,
            child: Text(
              l10n.mockTestHeroTitle,
              key: const ValueKey('mocktest-hero-title'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _headingPracticeStyle,
            ),
          ),
          Positioned(
            left: 14,
            top: 90,
            width: _heroTextMaxWidth,
            child: Text(
              l10n.mockTestHeroSubline(test.syllabusLabel, test.chapterNumber),
              key: const ValueKey('mocktest-hero-subline'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.bodySmall.copyWith(
                letterSpacing: -0.2,
                color: AppColors.textOnAction,
              ),
            ),
          ),
          Positioned(
            left: _heroTileLeft,
            top: _heroTileTop,
            width: _heroTileSize,
            height: _heroTileSize,
            child: ExcludeSemantics(
              child: Image.asset(
                'assets/images/practice/practice_flag_tile.png',
                key: const ValueKey('mocktest-hero-tile'),
                width: _heroTileSize,
                height: _heroTileSize,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentedProgressBar extends StatelessWidget {
  const _SegmentedProgressBar({
    required this.currentNumber,
    required this.total,
    required this.semanticsLabel,
  });

  final int currentNumber;
  final int total;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      excludeSemantics: true,
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) const SizedBox(width: _segmentGap),
            Expanded(
              child: Container(
                key: ValueKey('mocktest-segment-$i'),
                height: _segmentHeight,
                decoration: BoxDecoration(
                  color: i < currentNumber
                      ? AppColors.actionAccent
                      : AppColors.borderDefault,
                  borderRadius: _pillRadius,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InlineExplanationCard extends StatelessWidget {
  const _InlineExplanationCard({
    super.key,
    required this.correctOptionText,
    required this.explanation,
  });

  final String correctOptionText;
  final String explanation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final heading = l10n.reviewCorrectAnswerHeading(correctOptionText);

    return Semantics(
      container: true,
      label: '$heading. $explanation',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
        decoration: const BoxDecoration(
          color: AppColors.subjectBiology,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ExcludeSemantics(
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: const BoxDecoration(
                      color: ColorPalette.reviewExplanationCheck,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const CustomPaint(
                      size: Size(12, 8.5),
                      painter: CheckMarkPainter(color: AppColors.textOnAction),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    heading,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyStrong,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              explanation,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.optionKey,
    required this.circleKey,
    required this.checkKey,
    required this.letter,
    required this.label,
    required this.isSelected,
    required this.isAnswered,
    required this.isCorrect,
    required this.semanticsLabel,
    required this.onTap,
  });

  final Key optionKey;
  final Key circleKey;
  final Key checkKey;
  final String letter;
  final String label;
  final bool isSelected;
  final bool isAnswered;
  final bool isCorrect;
  final String semanticsLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final showCorrect = isAnswered && isCorrect;
    final showWrong = isAnswered && isSelected && !isCorrect;

    final Color bgColor;
    final Color borderColor;
    final Color circleColor;
    final Color letterColor;
    if (showCorrect) {
      bgColor = AppColors.subjectBiology;
      borderColor = AppColors.successBorder;
      circleColor = AppColors.successInk;
      letterColor = AppColors.textOnAction;
    } else if (showWrong) {
      bgColor = AppColors.errorSurface;
      borderColor = AppColors.errorBorder;
      circleColor = ColorPalette.reviewWrongInk;
      letterColor = AppColors.textOnAction;
    } else {
      bgColor = AppColors.surfaceCard;
      borderColor = AppColors.borderDefault;
      circleColor = AppColors.actionSubtle;
      letterColor = AppColors.textPrimary;
    }

    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: isSelected,
      button: onTap != null,
      label: semanticsLabel,
      excludeSemantics: true,
      child: Material(
        key: optionKey,
        color: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: _optionRadius,
          side: BorderSide(color: borderColor),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: _optionRadius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: _optionMinHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s8),
              child: Row(
                children: [
                  const SizedBox(width: _letterCircleLeft),
                  ExcludeSemantics(
                    child: Container(
                      key: circleKey,
                      width: _letterCircleSize,
                      height: _letterCircleSize,
                      decoration: BoxDecoration(
                        color: circleColor,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        letter,
                        style: AppTypography.labelDefault.copyWith(
                          fontWeight: FontWeight.w700,
                          color: letterColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: _letterToTextGap),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyDefault.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  if (showCorrect) ...[
                    const SizedBox(width: AppSpacing.s8),
                    ExcludeSemantics(
                      child: Padding(
                        padding: const EdgeInsets.only(right: _checkEndPadding),
                        child: CustomPaint(
                          key: checkKey,
                          size: const Size(15, 10.3),
                          painter: const CheckMarkPainter(
                            color: AppColors.successInk,
                          ),
                        ),
                      ),
                    ),
                  ] else if (showWrong) ...[
                    const SizedBox(width: AppSpacing.s8),
                    ExcludeSemantics(
                      child: Padding(
                        padding: const EdgeInsets.only(right: _checkEndPadding),
                        child: CustomPaint(
                          key: checkKey,
                          size: const Size(12, 12),
                          painter: const CrossMarkPainter(
                            color: ColorPalette.reviewWrongInk,
                          ),
                        ),
                      ),
                    ),
                  ] else
                    const SizedBox(width: AppSpacing.s16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
