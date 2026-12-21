import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';
import 'app_subject_tone.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _tileRadius = AppRadius.lgAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _chipRadius = AppRadius.mdAll;

/// Two-up subject tile with tone background and bottom-right icon chip.
class AppSubjectTile extends StatelessWidget {
  const AppSubjectTile({
    super.key,
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.minHeight = AppSizes.control62,
    this.padding = const EdgeInsets.all(AppSpacing.s16),
    this.chipSize = AppSizes.control36,
    this.compact = false,
    this.semanticsLabel,
  });

  final AppSubjectTone tone;
  final String title;
  final String subtitle;
  final Widget icon;
  final VoidCallback? onTap;
  final double minHeight;
  final EdgeInsetsGeometry padding;
  final double chipSize;
  final bool compact;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final iconChip = Container(
      width: chipSize,
      height: chipSize,
      padding: const EdgeInsets.all(AppSpacing.s6),
      decoration: const BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: _chipRadius,
      ),
      child: Center(child: icon),
    );

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticsLabel ?? title,
      child: Material(
        color: tone.backgroundColor,
        borderRadius: _tileRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: _tileRadius,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: minHeight),
            child: compact
                ? Stack(
                    children: [
                      Padding(
                        padding: padding,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(title, style: AppTypography.bodyStrong),
                            const SizedBox(height: AppSpacing.s4),
                            Padding(
                              padding: EdgeInsets.only(right: chipSize + 2),
                              child: Text(
                                subtitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.labelMetadata.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: AppSpacing.s6,
                        bottom: AppSpacing.s8,
                        child: iconChip,
                      ),
                    ],
                  )
                : Padding(
                    padding: padding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(title, style: AppTypography.headingCard),
                            const SizedBox(height: AppSpacing.s4),
                            Text(
                              subtitle,
                              style: AppTypography.labelMetadata.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.s16),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: iconChip,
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
