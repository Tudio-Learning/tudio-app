import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.lgAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// Card prompting the student to resume an in-progress audio lesson.
class AppContinueLessonCard extends StatelessWidget {
  const AppContinueLessonCard({
    super.key,
    required this.overline,
    required this.title,
    required this.metaLabel,
    required this.actionLabel,
    required this.onPressed,
    this.semanticsLabel,
  });

  final String overline;
  final String title;
  final String metaLabel;
  final String actionLabel;
  final VoidCallback? onPressed;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: _cardRadius,
        border: Border.all(color: AppColors.borderDefault),
      ),
      child: Row(
        children: [
          Container(
            width: AppSizes.control40,
            height: AppSizes.control40,
            decoration: const BoxDecoration(
              color: AppColors.actionAccent,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.play_arrow,
              size: AppSizes.icon20,
              color: AppColors.textOnAction,
            ),
          ),
          const SizedBox(width: AppSpacing.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  overline,
                  style: AppTypography.labelOverline.copyWith(
                    color: AppColors.actionAccent,
                  ),
                ),
                const SizedBox(height: AppSpacing.s2),
                Text(title, style: AppTypography.bodyStrong),
                const SizedBox(height: AppSpacing.s2),
                Text(
                  metaLabel,
                  style: AppTypography.labelMetadata.copyWith(
                    color: AppColors.textQuiet,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s12),
          Semantics(
            button: true,
            enabled: onPressed != null,
            label: semanticsLabel ?? actionLabel,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(AppSizes.control44, AppSizes.control44),
                backgroundColor: AppColors.actionAccent,
                foregroundColor: AppColors.textOnAction,
                elevation: 0,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                  vertical: AppSpacing.s8,
                ),
                shape: const RoundedRectangleBorder(borderRadius: _pillRadius),
              ),
              child: Text(
                actionLabel,
                style: AppTypography.labelDefault.copyWith(
                  color: AppColors.textOnAction,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
