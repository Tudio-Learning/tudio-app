import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';
import 'app_setup_progress.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.lgAll;

/// Assessment question card with progress bar, question type overline, and stem.
class AppQuestionCard extends StatelessWidget {
  const AppQuestionCard({
    super.key,
    required this.progressLabel,
    required this.contextLabel,
    required this.totalQuestions,
    required this.currentQuestion,
    required this.progressSemanticsLabel,
    required this.questionOverline,
    required this.questionText,
  });

  final String progressLabel;
  final String contextLabel;
  final int totalQuestions;
  final int currentQuestion;
  final String progressSemanticsLabel;
  final String questionOverline;
  final String questionText;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSizes.control62),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s20),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: _cardRadius,
          border: Border.all(color: AppColors.borderDefault),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  progressLabel,
                  style: AppTypography.labelOverline.copyWith(
                    color: AppColors.actionAccent,
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Flexible(
                  child: Text(
                    contextLabel,
                    textAlign: TextAlign.end,
                    style: AppTypography.labelMetadata.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s12),
            AppSetupProgress(
              steps: totalQuestions,
              currentStep: currentQuestion,
              semanticsLabel: progressSemanticsLabel,
            ),
            const SizedBox(height: AppSpacing.s20),
            Text(
              questionOverline,
              style: AppTypography.labelOverline.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.s8),
            Text(questionText, style: AppTypography.headingCard),
          ],
        ),
      ),
    );
  }
}
