import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.lgAll;

/// Assessment answer explanation card with success tint and leading check.
class AppAnswerExplanation extends StatelessWidget {
  const AppAnswerExplanation({
    super.key,
    required this.heading,
    required this.body,
    this.semanticsLabel,
  });

  final String heading;
  final String body;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel ?? heading,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s16),
        decoration: const BoxDecoration(
          color: AppColors.resultCorrect,
          borderRadius: _cardRadius,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: AppSizes.control32,
              height: AppSizes.control32,
              decoration: const BoxDecoration(
                color: AppColors.successBorder,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                size: AppSizes.icon16,
                color: AppColors.textOnAction,
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(heading, style: AppTypography.bodyStrong),
                  const SizedBox(height: AppSpacing.s4),
                  Text(
                    body,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
