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
    this.semanticsLabel,
  });

  final String badgeLabel;
  final String name;
  final String metaLabel;
  final Widget artwork;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel ?? name,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSizes.control62),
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
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.headingScreen.copyWith(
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
              Container(
                width: _artworkSize,
                height: _artworkSize,
                decoration: const BoxDecoration(
                  color: AppColors.actionSubtle,
                  borderRadius: _chipRadius,
                ),
                child: Center(child: artwork),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
