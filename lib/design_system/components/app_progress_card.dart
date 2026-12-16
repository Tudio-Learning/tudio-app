import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.lgAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// Card displaying a progress label, percentage, and horizontal progress bar.
class AppProgressCard extends StatelessWidget {
  const AppProgressCard({
    super.key,
    required this.label,
    required this.percentLabel,
    required this.progress,
    this.semanticsLabel,
  });

  final String label;
  final String percentLabel;
  final double progress;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final clampedProgress = progress.clamp(0.0, 1.0);

    return Semantics(
      label: semanticsLabel ?? '$label $percentLabel',
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s16),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: _cardRadius,
          border: Border.all(color: AppColors.borderDefault),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(label, style: AppTypography.bodyStrong)),
                const SizedBox(width: AppSpacing.s12),
                Text(
                  percentLabel,
                  style: AppTypography.labelAction.copyWith(
                    color: AppColors.actionAccent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s12),
            ClipRRect(
              borderRadius: _pillRadius,
              child: LinearProgressIndicator(
                value: clampedProgress,
                minHeight: AppSpacing.s6,
                backgroundColor: AppColors.progressTrack,
                color: AppColors.actionAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
