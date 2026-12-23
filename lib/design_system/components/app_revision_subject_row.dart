import 'dart:math' as math;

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
    this.cardKey,
    this.tileKey,
    this.pillKey,
    this.titleStyle,
    this.minHeight = AppSizes.control56,
    this.borderRadius,
    this.rotateTile = false,
    this.percentPillMinWidth,
    this.percentPillHeight,
    this.semanticsLabel,
  });

  final AppSubjectTone tone;
  final Widget icon;
  final String title;
  final double progress;
  final String percentLabel;
  final VoidCallback? onTap;
  final Key? cardKey;
  final Key? tileKey;
  final Key? pillKey;
  final TextStyle? titleStyle;
  final double minHeight;
  final BorderRadius? borderRadius;
  final bool rotateTile;
  final double? percentPillMinWidth;
  final double? percentPillHeight;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final clampedProgress = progress.clamp(0.0, 1.0);
    final resolvedRadius = borderRadius ?? _rowRadius;
    final resolvedTitleStyle = titleStyle ?? AppTypography.headingCard;
    final chip = Container(
      key: tileKey,
      width: AppSizes.control36,
      height: AppSizes.control36,
      decoration: const BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: _chipRadius,
      ),
      child: Center(child: icon),
    );

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticsLabel ?? '$title, $percentLabel',
      excludeSemantics: true,
      child: Material(
        key: cardKey,
        color: tone.backgroundColor,
        borderRadius: resolvedRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: resolvedRadius,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: minHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.s12,
              ),
              child: Row(
                children: [
                  ExcludeSemantics(
                    child: rotateTile
                        ? Transform.rotate(
                            angle: -12 * math.pi / 180,
                            child: chip,
                          )
                        : chip,
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(title, style: resolvedTitleStyle),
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
                  Container(
                    key: pillKey,
                    constraints: BoxConstraints(
                      minWidth: percentPillMinWidth ?? 0,
                      minHeight: percentPillHeight ?? 0,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s12,
                      vertical: AppSpacing.s4,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: _pillRadius,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      percentLabel,
                      style: AppTypography.labelDefault,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  const ExcludeSemantics(
                    child: Icon(
                      Icons.chevron_right,
                      size: AppSizes.icon20,
                      color: AppColors.textSecondary,
                    ),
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
