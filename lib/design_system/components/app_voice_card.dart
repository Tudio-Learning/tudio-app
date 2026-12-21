import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_gradients.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.lgAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _chipRadius = AppRadius.mdAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

// Artwork chip dimension larger than AppSizes.control62 for featured voice card.
const double _featuredArtworkSize = 72;

enum AppVoiceCardVariant { featured, compact }

/// Teacher voice card supporting featured gradient and compact surface variants.
class AppVoiceCard extends StatelessWidget {
  const AppVoiceCard({
    super.key,
    required this.variant,
    required this.title,
    required this.metaLabel,
    required this.playLabel,
    required this.artwork,
    required this.onPlay,
    this.onTap,
    this.semanticsLabel,
    this.playSemanticsLabel,
    this.cardKey,
    this.avatarKey,
    this.artworkKey,
    this.playKey,
    this.cardHeight,
    this.cardPadding,
    this.borderRadius,
    this.gradient,
    this.avatarColor = AppColors.subjectLanguage,
    this.titleStyle,
    this.metaStyle,
    this.playLabelStyle,
    this.playPillMinWidth,
    this.playPillHeight,
    this.playIconSize = AppSizes.icon16,
    this.wrapArtworkInChip = true,
    this.artworkLeft,
    this.artworkTop,
    this.useExactFigmaLayout = false,
  });

  final AppVoiceCardVariant variant;
  final String title;
  final String metaLabel;
  final String playLabel;
  final Widget artwork;
  final VoidCallback? onPlay;
  final VoidCallback? onTap;
  final String? semanticsLabel;
  final String? playSemanticsLabel;
  final Key? cardKey;
  final Key? avatarKey;
  final Key? artworkKey;
  final Key? playKey;
  final double? cardHeight;
  final EdgeInsetsGeometry? cardPadding;
  final BorderRadius? borderRadius;
  final Gradient? gradient;
  final Color avatarColor;
  final TextStyle? titleStyle;
  final TextStyle? metaStyle;
  final TextStyle? playLabelStyle;
  final double? playPillMinWidth;
  final double? playPillHeight;
  final double playIconSize;
  final bool wrapArtworkInChip;
  final double? artworkLeft;
  final double? artworkTop;

  /// When true, uses exact Figma "08 · Choose a voice" positions while keeping
  /// 44dp touch targets centered on the visible Play pills without shifting layout.
  final bool useExactFigmaLayout;

  @override
  Widget build(BuildContext context) {
    return variant == AppVoiceCardVariant.featured
        ? _buildFeatured()
        : _buildCompact();
  }

  Widget _buildFeatured() {
    final resolvedRadius = borderRadius ?? _cardRadius;
    final resolvedGradient = gradient ?? AppGradients.brandLaunch;
    final resolvedTitleStyle =
        titleStyle ??
        AppTypography.headingSection.copyWith(color: AppColors.textOnAction);
    final resolvedMetaStyle =
        metaStyle ??
        AppTypography.labelMetadata.copyWith(color: AppColors.textOnAction);

    if (useExactFigmaLayout) {
      final pillHeight = playPillHeight ?? 28;
      final pillHitExtra = (AppSizes.control44 - pillHeight) / 2;
      return Semantics(
        label: semanticsLabel ?? title,
        child: Container(
          key: cardKey,
          height: cardHeight ?? 116,
          decoration: BoxDecoration(
            gradient: resolvedGradient,
            borderRadius: resolvedRadius,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 15,
                top: 13,
                right: 112,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: resolvedTitleStyle,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      metaLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: resolvedMetaStyle,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 15,
                top: 74 - pillHitExtra,
                child: _PlayPill(
                  pillKey: playKey,
                  label: playLabel,
                  labelStyle: playLabelStyle,
                  iconSize: playIconSize,
                  minWidth: playPillMinWidth ?? 89,
                  visualHeight: pillHeight,
                  backgroundColor: AppColors.surfaceCard,
                  foregroundColor: AppColors.textBrand,
                  semanticsLabel: playSemanticsLabel,
                  onPressed: onPlay,
                ),
              ),
              Positioned(
                left: artworkLeft ?? 249.11,
                top: artworkTop ?? 24,
                child: ExcludeSemantics(
                  child: wrapArtworkInChip
                      ? Container(
                          key: artworkKey,
                          width: _featuredArtworkSize,
                          height: _featuredArtworkSize,
                          decoration: const BoxDecoration(
                            color: AppColors.subjectPhysics,
                            borderRadius: _chipRadius,
                          ),
                          child: Center(child: artwork),
                        )
                      : SizedBox(key: artworkKey, child: artwork),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Semantics(
      label: semanticsLabel ?? title,
      child: Container(
        key: cardKey,
        height: cardHeight,
        padding: cardPadding ?? const EdgeInsets.all(AppSpacing.s20),
        decoration: BoxDecoration(
          gradient: resolvedGradient,
          borderRadius: resolvedRadius,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: resolvedTitleStyle),
                  const SizedBox(height: AppSpacing.s4),
                  Text(metaLabel, style: resolvedMetaStyle),
                  const SizedBox(height: AppSpacing.s16),
                  _PlayPill(
                    pillKey: playKey,
                    label: playLabel,
                    labelStyle: playLabelStyle,
                    iconSize: playIconSize,
                    minWidth: playPillMinWidth,
                    visualHeight: playPillHeight,
                    backgroundColor: AppColors.surfaceCard,
                    foregroundColor: AppColors.textBrand,
                    semanticsLabel: playSemanticsLabel,
                    onPressed: onPlay,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s16),
            if (wrapArtworkInChip)
              Container(
                key: artworkKey,
                width: _featuredArtworkSize,
                height: _featuredArtworkSize,
                decoration: const BoxDecoration(
                  color: AppColors.subjectPhysics,
                  borderRadius: _chipRadius,
                ),
                child: Center(child: artwork),
              )
            else
              SizedBox(key: artworkKey, child: artwork),
          ],
        ),
      ),
    );
  }

  Widget _buildCompact() {
    final resolvedRadius = borderRadius ?? _cardRadius;
    final resolvedTitleStyle = titleStyle ?? AppTypography.bodyStrong;
    final resolvedMetaStyle =
        metaStyle ??
        AppTypography.labelMetadata.copyWith(color: AppColors.textQuiet);

    if (useExactFigmaLayout) {
      final pillHeight = playPillHeight ?? 26;
      final pillHitExtra = (AppSizes.control44 - pillHeight) / 2;
      return Semantics(
        button: onTap != null,
        enabled: onTap != null,
        label: semanticsLabel ?? '$title, $metaLabel',
        child: Material(
          color: AppColors.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: resolvedRadius,
            side: const BorderSide(color: AppColors.borderDefault),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            borderRadius: resolvedRadius,
            child: SizedBox(
              key: cardKey,
              height: cardHeight ?? 63,
              width: double.infinity,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: 12,
                    top: 14,
                    child: ExcludeSemantics(
                      child: Container(
                        key: avatarKey,
                        width: AppSizes.control40,
                        height: AppSizes.control40,
                        decoration: BoxDecoration(
                          color: avatarColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(child: artwork),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 62,
                    top: 11,
                    right: 98,
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: resolvedTitleStyle,
                    ),
                  ),
                  Positioned(
                    left: 62,
                    top: 38,
                    right: 98,
                    child: Text(
                      metaLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: resolvedMetaStyle,
                    ),
                  ),
                  Positioned(
                    right: 12,
                    top: 23 - pillHitExtra,
                    child: _PlayPill(
                      pillKey: playKey,
                      label: playLabel,
                      labelStyle: playLabelStyle,
                      iconSize: playIconSize,
                      minWidth: playPillMinWidth ?? 78,
                      visualHeight: pillHeight,
                      backgroundColor: AppColors.actionSubtle,
                      foregroundColor: AppColors.textBrand,
                      semanticsLabel: playSemanticsLabel,
                      onPressed: onPlay,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Semantics(
      label: semanticsLabel ?? title,
      child: Container(
        key: cardKey,
        height: cardHeight,
        padding: cardPadding ?? const EdgeInsets.all(AppSpacing.s16),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: resolvedRadius,
          border: Border.all(color: AppColors.borderDefault),
        ),
        child: Row(
          children: [
            Container(
              key: avatarKey,
              width: AppSizes.control40,
              height: AppSizes.control40,
              decoration: BoxDecoration(
                color: avatarColor,
                shape: BoxShape.circle,
              ),
              child: Center(child: artwork),
            ),
            const SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: resolvedTitleStyle),
                  const SizedBox(height: AppSpacing.s2),
                  Text(metaLabel, style: resolvedMetaStyle),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            _PlayPill(
              pillKey: playKey,
              label: playLabel,
              labelStyle: playLabelStyle,
              iconSize: playIconSize,
              minWidth: playPillMinWidth,
              visualHeight: playPillHeight,
              backgroundColor: AppColors.actionSubtle,
              foregroundColor: AppColors.textBrand,
              semanticsLabel: playSemanticsLabel,
              onPressed: onPlay,
            ),
          ],
        ),
      ),
    );
  }
}

class _PlayPill extends StatelessWidget {
  const _PlayPill({
    this.pillKey,
    required this.label,
    this.labelStyle,
    this.iconSize = AppSizes.icon16,
    this.minWidth,
    this.visualHeight,
    required this.backgroundColor,
    required this.foregroundColor,
    this.semanticsLabel,
    required this.onPressed,
  });

  final Key? pillKey;
  final String label;
  final TextStyle? labelStyle;
  final double iconSize;
  final double? minWidth;
  final double? visualHeight;
  final Color backgroundColor;
  final Color foregroundColor;
  final String? semanticsLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final resolvedLabelStyle = (labelStyle ?? AppTypography.labelAction)
        .copyWith(color: foregroundColor);

    final pillContent = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.play_arrow, size: iconSize, color: foregroundColor),
        const SizedBox(width: AppSpacing.s4),
        Text(label, style: resolvedLabelStyle),
      ],
    );

    final visiblePill = visualHeight != null || minWidth != null
        ? Container(
            key: pillKey,
            constraints: BoxConstraints(minWidth: minWidth ?? 0),
            height: visualHeight,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s8),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: _pillRadius,
            ),
            alignment: Alignment.center,
            child: pillContent,
          )
        : Material(
            key: pillKey,
            color: backgroundColor,
            borderRadius: _pillRadius,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.s8,
              ),
              child: pillContent,
            ),
          );

    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: semanticsLabel ?? label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSizes.control44),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: _pillRadius,
            child: Center(widthFactor: 1, child: visiblePill),
          ),
        ),
      ),
    );
  }
}
