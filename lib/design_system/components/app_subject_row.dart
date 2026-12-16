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

/// Full-width subject row with progress bar, percentage pill, and chevron.
class AppSubjectRow extends StatelessWidget {
  const AppSubjectRow({
    super.key,
    required this.tone,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.percentLabel,
    required this.onTap,
    this.semanticsLabel,
  });

  final AppSubjectTone tone;
  final Widget icon;
  final String title;
  final String subtitle;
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
            constraints: const BoxConstraints(minHeight: AppSizes.control62),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s16),
              child: Row(
                children: [
                  Container(
                    width: AppSizes.control40,
                    height: AppSizes.control40,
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
                        const SizedBox(height: AppSpacing.s2),
                        Text(
                          subtitle,
                          style: AppTypography.labelMetadata.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s8),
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
