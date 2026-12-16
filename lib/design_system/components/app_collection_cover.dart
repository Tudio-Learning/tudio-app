import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_gradients.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.lgAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _chipRadius = AppRadius.mdAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

// Artwork chip dimension larger than AppSizes.control62 for collection cover.
const double _artworkSize = 72;
// Compact corner badge size smaller than AppSizes.control32.
const double _cornerBadgeSize = 24;

/// Gradient collection hero cover with pill overline, title, meta, and artwork.
class AppCollectionCover extends StatelessWidget {
  const AppCollectionCover({
    super.key,
    required this.overline,
    required this.title,
    required this.metaLabel,
    required this.artwork,
    this.cornerBadge,
    this.semanticsLabel,
  });

  final String overline;
  final String title;
  final String metaLabel;
  final Widget artwork;
  final Widget? cornerBadge;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel ?? title,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s20),
        decoration: const BoxDecoration(
          gradient: AppGradients.brandLaunch,
          borderRadius: _cardRadius,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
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
                        overline,
                        style: AppTypography.labelOverline.copyWith(
                          color: AppColors.textBrand,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  Text(
                    title,
                    style: AppTypography.displayHero.copyWith(
                      color: AppColors.textOnAction,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s6),
                  Text(
                    metaLabel,
                    style: AppTypography.labelMetadata.copyWith(
                      color: AppColors.textOnAction,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s16),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: _artworkSize,
                  height: _artworkSize,
                  decoration: const BoxDecoration(
                    color: AppColors.subjectPhysics,
                    borderRadius: _chipRadius,
                  ),
                  child: Center(child: artwork),
                ),
                if (cornerBadge != null)
                  Positioned(
                    top: -AppSpacing.s6,
                    right: -AppSpacing.s6,
                    child: Container(
                      width: _cornerBadgeSize,
                      height: _cornerBadgeSize,
                      decoration: const BoxDecoration(
                        color: AppColors.subjectLanguage,
                        shape: BoxShape.circle,
                      ),
                      child: Center(child: cornerBadge),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
