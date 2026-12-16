import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _tileRadius = AppRadius.lgAll;

enum AppResultTone { correct, incorrect, neutral }

/// Assessment result summary tile showing a large metric value and label.
class AppResultMetric extends StatelessWidget {
  const AppResultMetric({
    super.key,
    required this.value,
    required this.label,
    required this.tone,
    this.semanticsLabel,
  });

  final String value;
  final String label;
  final AppResultTone tone;
  final String? semanticsLabel;

  Color get _backgroundColor => switch (tone) {
    AppResultTone.correct => AppColors.resultCorrect,
    AppResultTone.incorrect => AppColors.resultIncorrect,
    AppResultTone.neutral => AppColors.actionSelected,
  };

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel ?? '$value $label',
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSizes.control62),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.s16),
          decoration: BoxDecoration(
            color: _backgroundColor,
            borderRadius: _tileRadius,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(value, style: AppTypography.headingScreen),
              const SizedBox(height: AppSpacing.s4),
              Text(
                label,
                style: AppTypography.labelMetadata.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
