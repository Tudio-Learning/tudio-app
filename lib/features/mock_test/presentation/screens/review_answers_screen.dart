import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/components/app_screen_bar.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/color_palette.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/mock_test.dart';
import '../widgets/mock_test_icons.dart';

// DERIVED: matches MockTestScreen question prompt (22/25 w800, -0.13 tracking).
const TextStyle _questionTextStyle = TextStyle(
  fontFamily: AppTypography.interFontFamily,
  fontSize: 22,
  height: 25 / 22,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.13,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textPrimary,
);

const BorderRadius _questionCardRadius = BorderRadius.all(Radius.circular(24));
const BorderRadius _optionRadius = BorderRadius.all(Radius.circular(14));
const BorderRadius _explanationRadius = BorderRadius.all(Radius.circular(20));
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

const double _topBarLeftCompensated = 18;
const double _topBarTopOffsetFromSafeArea = 6;
const double _topBarSafeAreaThreshold = 40;
const double _topBarTitleGap = 11;
const double _badgeMinWidth = 114;
const double _badgeHeight = 30;
const double _badgeVerticalShift = 2; // lands badge at T47
const double _overlineTopGap = 23; // 85 + 23 = 108
const double _headingTopGap = 7; // 123 + 7 = 130
const double _firstBlockTopGap = 25; // 172 + 25 = 197
const double _blockGap = 24;
const double _questionCardBaseHeight = 89;
const double _optionMinHeight = 48;
const double _optionGap = 7;
const double _cardToOptionsGap = 16;
const double _optionsToExplanationGap = 16;
const double _explanationBaseHeight = 97;
const double _explanationCheckSize = 30;
const double _letterCircleSize = 30;
const double _letterCircleLeft = 10;
const double _letterToTextGap = 14;
const double _trailingEndPadding = 21; // 370 - 21 = 349
const double _ctaHeight = 54;
const double _ctaFadeHeight = 28;
const double _primaryArrowSize = 22;
const double _primaryArrowEndPadding = 15;

const List<String> _optionLetters = ['A', 'B', 'C', 'D'];

/// Review Answers screen matching Figma "13 · Review answers".
class ReviewAnswersScreen extends StatelessWidget {
  const ReviewAnswersScreen({
    super.key,
    required this.test,
    required this.attempt,
    this.onBackToResults,
  });

  final MockTest test;
  final MockAttempt attempt;

  /// Temporary hook: pops by default until the Results screen (Figma 12) exists.
  final VoidCallback? onBackToResults;

  void _handleBack(BuildContext context) {
    if (onBackToResults != null) {
      onBackToResults!();
      return;
    }
    if (context.canPop()) {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.paddingOf(context);
    final isMl = Localizations.localeOf(context).languageCode == 'ml';
    final topBarTop = padding.top >= _topBarSafeAreaThreshold
        ? math.max(0.0, padding.top - _topBarTopOffsetFromSafeArea)
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final ctaBottomMargin = math.max(padding.bottom + 4.0, 24.0);
    final ctaDockHeight = ctaBottomMargin + _ctaHeight;

    final headingStyle = isMl
        ? AppTypography.displayHero.copyWith(
            fontFamily: AppTypography.malayalamFontFamily,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
            leadingDistribution: TextLeadingDistribution.even,
          )
        : AppTypography.displayHero.copyWith(
            letterSpacing: -1.15,
            leadingDistribution: TextLeadingDistribution.even,
          );

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: Stack(
        fit: StackFit.expand,
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: ctaDockHeight + 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: _topBarLeftCompensated,
                    right: AppSpacing.screenInset,
                    top: topBarTop,
                  ),
                  child: AppScreenBar(
                    title: l10n.reviewBarTitle,
                    backButtonKey: const ValueKey('review-back-button'),
                    titleKey: const ValueKey('review-bar-title'),
                    leadingGap: _topBarTitleGap,
                    trailingGap: AppSpacing.s8,
                    backSemanticsLabel: l10n.mockTestBackSemantics,
                    titleStyle: AppTypography.bodyStrong.copyWith(
                      letterSpacing: 0.23,
                    ),
                    onBack: () => _handleBack(context),
                    trailing: Padding(
                      padding: const EdgeInsets.only(
                        bottom: _badgeVerticalShift,
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minWidth: _badgeMinWidth,
                          minHeight: _badgeHeight,
                        ),
                        child: AppContextBadge(
                          key: const ValueKey('review-badge'),
                          label: l10n.reviewBadgeLabel,
                          labelStyle: AppTypography.labelDefault.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          horizontalPadding: 16,
                          verticalPadding: 7,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: _overlineTopGap),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenInset,
                  ),
                  child: Text(
                    l10n.reviewOverline(
                      test.subjectDisplayName,
                      test.chapterNumber,
                    ),
                    key: const ValueKey('review-overline'),
                    style: AppTypography.labelOverline.copyWith(
                      fontSize: 11,
                      height: 15 / 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.13,
                      color: AppColors.actionAccent,
                    ),
                  ),
                ),
                const SizedBox(height: _headingTopGap),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenInset,
                  ),
                  child: Text(
                    l10n.reviewHeading,
                    key: const ValueKey('review-heading'),
                    style: headingStyle,
                  ),
                ),
                const SizedBox(height: _firstBlockTopGap),
                for (var q = 0; q < test.questions.length; q++) ...[
                  if (q > 0) const SizedBox(height: _blockGap),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenInset,
                    ),
                    child: _ReviewQuestionBlock(
                      questionIndex: q,
                      question: test.questions[q],
                      userAnswerIndex: q < attempt.answers.length
                          ? attempt.answers[q]
                          : null,
                    ),
                  ),
                ],
              ],
            ),
          ),
          // Docked CTA with soft fade above it.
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
                      key: const ValueKey('review-cta-button'),
                      label: l10n.reviewBackToResults,
                      labelStyle: AppTypography.bodyStrong.copyWith(
                        letterSpacing: 0.1,
                      ),
                      trailingIcon: Icons.chevron_left,
                      arrowSize: _primaryArrowSize,
                      arrowEndPadding: _primaryArrowEndPadding,
                      onPressed: () => _handleBack(context),
                    ),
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

class _ReviewQuestionBlock extends StatelessWidget {
  const _ReviewQuestionBlock({
    required this.questionIndex,
    required this.question,
    required this.userAnswerIndex,
  });

  final int questionIndex;
  final MockQuestion question;
  final int? userAnswerIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final number = questionIndex + 1;
    final textScaler = MediaQuery.textScalerOf(context);

    // Compute exact line count for the question card height formula (89 + 25 * lines).
    final qPainter = TextPainter(
      text: TextSpan(text: question.text, style: _questionTextStyle),
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
    )..layout(maxWidth: 322);
    final qLines = math.max(1, qPainter.computeLineMetrics().length);
    final minCardHeight = _questionCardBaseHeight + 25.0 * qLines;

    final correctText = question.options[question.correctIndex];
    final explanationHeading = l10n.reviewCorrectAnswerHeading(correctText);
    final explanationBodyStyle = AppTypography.bodySmall.copyWith(
      letterSpacing: -0.06,
      color: AppColors.textSecondary,
    );
    final expPainter = TextPainter(
      text: TextSpan(text: question.explanation, style: explanationBodyStyle),
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
    )..layout(maxWidth: 322);
    final expLines = math.max(2, expPainter.computeLineMetrics().length);
    final minExplanationHeight = _explanationBaseHeight + 17.0 * (expLines - 2);

    return Column(
      key: ValueKey('review-block-$questionIndex'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          key: ValueKey('review-question-card-$questionIndex'),
          constraints: BoxConstraints(minHeight: minCardHeight),
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 18),
          decoration: const BoxDecoration(
            color: AppColors.actionSelected,
            borderRadius: _questionCardRadius,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                key: ValueKey('review-question-pill-$questionIndex'),
                constraints: const BoxConstraints(minWidth: 105, minHeight: 26),
                padding: const EdgeInsets.symmetric(
                  horizontal: 17,
                  vertical: 5,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.surfaceCard,
                  borderRadius: _pillRadius,
                ),
                child: Text(
                  l10n.reviewQuestionPill(number),
                  key: ValueKey('review-question-pill-text-$questionIndex'),
                  style: AppTypography.labelDefault.copyWith(
                    height: 15 / 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textBrand,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                question.text,
                key: ValueKey('review-question-text-$questionIndex'),
                style: _questionTextStyle,
              ),
            ],
          ),
        ),
        const SizedBox(height: _cardToOptionsGap),
        for (var i = 0; i < question.options.length; i++) ...[
          if (i > 0) const SizedBox(height: _optionGap),
          _ReviewOptionCard(
            optionKey: ValueKey('review-option-$questionIndex-$i'),
            circleKey: ValueKey('review-option-circle-$questionIndex-$i'),
            trailingKey: ValueKey('review-option-icon-$questionIndex-$i'),
            letter: _optionLetters[i],
            label: question.options[i],
            isCorrect: i == question.correctIndex,
            isUserChoice: i == userAnswerIndex,
            semanticsLabel: l10n.reviewOptionSemantics(
              letter: _optionLetters[i],
              text: question.options[i],
              position: i + 1,
              total: question.options.length,
              isCorrect: i == question.correctIndex,
              isUserChoice: i == userAnswerIndex,
            ),
          ),
        ],
        const SizedBox(height: _optionsToExplanationGap),
        Semantics(
          container: true,
          label: '$explanationHeading. ${question.explanation}',
          excludeSemantics: true,
          child: Container(
            key: ValueKey('review-explanation-card-$questionIndex'),
            constraints: BoxConstraints(minHeight: minExplanationHeight),
            padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
            decoration: const BoxDecoration(
              color: AppColors.subjectBiology,
              borderRadius: _explanationRadius,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Container(
                        key: ValueKey(
                          'review-explanation-check-$questionIndex',
                        ),
                        width: _explanationCheckSize,
                        height: _explanationCheckSize,
                        decoration: const BoxDecoration(
                          color: ColorPalette.reviewExplanationCheck,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const CustomPaint(
                          size: Size(13, 9),
                          painter: CheckMarkPainter(
                            color: AppColors.textOnAction,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 9.7),
                    Expanded(
                      child: Text(
                        explanationHeading,
                        key: ValueKey(
                          'review-explanation-heading-$questionIndex',
                        ),
                        style: AppTypography.bodyStrong.copyWith(
                          letterSpacing: 0.28,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.only(left: 2.3),
                  child: Text(
                    question.explanation,
                    key: ValueKey('review-explanation-body-$questionIndex'),
                    style: explanationBodyStyle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ReviewOptionCard extends StatelessWidget {
  const _ReviewOptionCard({
    required this.optionKey,
    required this.circleKey,
    required this.trailingKey,
    required this.letter,
    required this.label,
    required this.isCorrect,
    required this.isUserChoice,
    required this.semanticsLabel,
  });

  final Key optionKey;
  final Key circleKey;
  final Key trailingKey;
  final String letter;
  final String label;
  final bool isCorrect;
  final bool isUserChoice;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final isWrong = isUserChoice && !isCorrect;

    final Color bgColor;
    final Color borderColor;
    final Color circleColor;
    final Color letterColor;
    if (isCorrect) {
      bgColor = AppColors.subjectBiology;
      borderColor = AppColors.successBorder;
      circleColor = AppColors.successInk;
      letterColor = AppColors.textOnAction;
    } else if (isWrong) {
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
      selected: isUserChoice,
      label: semanticsLabel,
      excludeSemantics: true,
      child: Material(
        key: optionKey,
        color: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: _optionRadius,
          side: BorderSide(color: borderColor),
        ),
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
                if (isCorrect) ...[
                  const SizedBox(width: AppSpacing.s8),
                  ExcludeSemantics(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        right: _trailingEndPadding,
                      ),
                      child: CustomPaint(
                        key: trailingKey,
                        size: const Size(15, 10.3),
                        painter: const CheckMarkPainter(
                          color: AppColors.successInk,
                        ),
                      ),
                    ),
                  ),
                ] else if (isWrong) ...[
                  const SizedBox(width: AppSpacing.s8),
                  ExcludeSemantics(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        right: _trailingEndPadding,
                      ),
                      child: CustomPaint(
                        key: trailingKey,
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
    );
  }
}
