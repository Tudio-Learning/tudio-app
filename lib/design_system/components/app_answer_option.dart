import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _optionRadius = AppRadius.lgAll;

enum AppAnswerState { idle, selected, correct }

/// Multiple-choice answer option row with letter marker and state styling.
class AppAnswerOption extends StatelessWidget {
  const AppAnswerOption({
    super.key,
    required this.letterLabel,
    required this.answerText,
    required this.state,
    required this.semanticsLabel,
    required this.onTap,
  });

  final String letterLabel;
  final String answerText;
  final AppAnswerState state;
  final String semanticsLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = switch (state) {
      AppAnswerState.idle => AppColors.surfaceCard,
      AppAnswerState.selected => AppColors.actionSelected,
      AppAnswerState.correct => AppColors.resultCorrect,
    };
    final borderColor = switch (state) {
      AppAnswerState.idle => AppColors.borderDefault,
      AppAnswerState.selected => AppColors.borderFocus,
      AppAnswerState.correct => AppColors.successBorder,
    };
    final markerBackground = switch (state) {
      AppAnswerState.idle => AppColors.actionSubtle,
      AppAnswerState.selected => AppColors.actionAccent,
      AppAnswerState.correct => AppColors.successInk,
    };
    final markerTextColor = state == AppAnswerState.idle
        ? AppColors.textBrand
        : AppColors.textOnAction;
    final checkColor = state == AppAnswerState.correct
        ? AppColors.successInk
        : AppColors.actionAccent;

    return Semantics(
      button: true,
      selected: state == AppAnswerState.selected,
      enabled: onTap != null,
      label: semanticsLabel,
      child: Material(
        color: backgroundColor,
        borderRadius: _optionRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: _optionRadius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.control56),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: _optionRadius,
                border: Border.all(color: borderColor),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                  vertical: AppSpacing.s12,
                ),
                child: Row(
                  children: [
                    Container(
                      width: AppSizes.control32,
                      height: AppSizes.control32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: markerBackground,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        letterLabel,
                        style: AppTypography.labelDefault.copyWith(
                          color: markerTextColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: Text(answerText, style: AppTypography.bodyDefault),
                    ),
                    if (state != AppAnswerState.idle) ...[
                      const SizedBox(width: AppSpacing.s12),
                      Icon(
                        Icons.check,
                        size: AppSizes.icon20,
                        color: checkColor,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
