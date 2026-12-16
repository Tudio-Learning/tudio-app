import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';
import 'app_subject_tone.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _rowRadius = AppRadius.lgAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _chipRadius = AppRadius.mdAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// Compact revision subject row with title, progress bar, pill, and chevron.
class AppRevisionSubjectRow extends StatelessWidget {
  const AppRevisionSubjectRow({
    super.key,
    required this.tone,
    required this.icon,
    required this.title,
    required this.progress,
    required this.percentLabel,
    required this.onTap,
    this.semanticsLabel,
  });

  final AppSubjectTone tone;
  final Widget icon;
  final String title;
  final double progress;
  final String percentLabel;
  final VoidCallback? onTap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final clampedProgress = progress.clamp(0.0, 1.0);

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticsLabel ?? title,
      child: Material(
        color: tone.backgroundColor,
        borderRadius: _rowRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: _rowRadius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.control56),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.s12,
              ),
              child: Row(
                children: [
                  Container(
                    width: AppSizes.control36,
                    height: AppSizes.control36,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: _chipRadius,
                    ),
                    child: Center(child: icon),
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(title, style: AppTypography.headingCard),
                        const SizedBox(height: AppSpacing.s6),
                        ClipRRect(
                          borderRadius: _pillRadius,
                          child: LinearProgressIndicator(
                            value: clampedProgress,
                            minHeight: AppSpacing.s4,
                            backgroundColor: AppColors.surfaceCard,
                            color: AppColors.actionAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  DecoratedBox(
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: _pillRadius,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.s12,
                        vertical: AppSpacing.s4,
                      ),
                      child: Text(
                        percentLabel,
                        style: AppTypography.labelDefault,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  const Icon(
                    Icons.chevron_right,
                    size: AppSizes.icon20,
                    color: AppColors.textSecondary,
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
