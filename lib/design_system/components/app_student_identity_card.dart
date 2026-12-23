import 'dart:math' as math;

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

// Artwork chip dimension larger than AppSizes.control62 for identity banner.
const double _artworkSize = 64;

/// Profile identity gradient card showing badge, student name, meta, and avatar.
class AppStudentIdentityCard extends StatelessWidget {
  const AppStudentIdentityCard({
    super.key,
    required this.badgeLabel,
    required this.name,
    required this.metaLabel,
    required this.artwork,
    this.cardKey,
    this.pillKey,
    this.nameKey,
    this.metaKey,
    this.avatarTileKey,
    this.borderRadius,
    this.gradient,
    this.minHeight = AppSizes.control62,
    this.nameStyle,
    this.avatarTileColor = AppColors.actionSubtle,
    this.avatarTileSize = _artworkSize,
    this.avatarTileRadius,
    this.rotateAvatarTile = false,
    this.semanticsLabel,
  });

  final String badgeLabel;
  final String name;
  final String metaLabel;
  final Widget artwork;
  final Key? cardKey;
  final Key? pillKey;
  final Key? nameKey;
  final Key? metaKey;
  final Key? avatarTileKey;
  final BorderRadius? borderRadius;
  final Gradient? gradient;
  final double minHeight;
  final TextStyle? nameStyle;
  final Color avatarTileColor;
  final double avatarTileSize;
  final BorderRadius? avatarTileRadius;
  final bool rotateAvatarTile;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final resolvedRadius = borderRadius ?? _cardRadius;
    final resolvedGradient = gradient ?? AppGradients.brandLaunch;
    final resolvedNameStyle =
        nameStyle ??
        AppTypography.headingScreen.copyWith(color: AppColors.textOnAction);
    final resolvedTileRadius = avatarTileRadius ?? _chipRadius;

    final tileBox = Container(
      key: avatarTileKey,
      width: avatarTileSize,
      height: avatarTileSize,
      decoration: BoxDecoration(
        color: avatarTileColor,
        borderRadius: resolvedTileRadius,
      ),
    );

    return Semantics(
      label: semanticsLabel ?? '$name. $badgeLabel. $metaLabel',
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight),
        child: Container(
          key: cardKey,
          padding: const EdgeInsets.all(AppSpacing.s20),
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
                    DecoratedBox(
                      key: pillKey,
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
                          badgeLabel,
                          style: AppTypography.labelDefault.copyWith(
                            color: AppColors.textBrand,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    Text(
                      name,
                      key: nameKey,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: resolvedNameStyle,
                    ),
                    const SizedBox(height: AppSpacing.s6),
                    Text(
                      metaLabel,
                      key: metaKey,
                      style: AppTypography.labelMetadata.copyWith(
                        color: AppColors.textOnAction,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s16),
              ExcludeSemantics(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    rotateAvatarTile
                        ? Transform.rotate(
                            angle: 12 * math.pi / 180,
                            child: tileBox,
                          )
                        : tileBox,
                    artwork,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
