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
    this.padding = const EdgeInsets.all(AppSpacing.s16),
    this.playCircleSize = AppSizes.control40,
    this.actionMinHeight = AppSizes.control44,
    this.actionHorizontalPadding = AppSpacing.s16,
    this.semanticsLabel,
  });

  final String overline;
  final String title;
  final String metaLabel;
  final String actionLabel;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry padding;
  final double playCircleSize;
  final double actionMinHeight;
  final double actionHorizontalPadding;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: _cardRadius,
        border: Border.all(color: AppColors.borderDefault),
      ),
      child: Row(
        children: [
          Container(
            width: playCircleSize,
            height: playCircleSize,
            decoration: const BoxDecoration(
              color: AppColors.actionAccent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.play_arrow,
              size: playCircleSize * 0.55,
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
                minimumSize: Size(AppSizes.control44, actionMinHeight),
                backgroundColor: AppColors.actionAccent,
                foregroundColor: AppColors.textOnAction,
                elevation: 0,
                shadowColor: Colors.transparent,
                padding: EdgeInsets.symmetric(
                  horizontal: actionHorizontalPadding,
                  vertical: AppSpacing.s6,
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
