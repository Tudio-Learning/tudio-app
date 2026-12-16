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
    this.semanticsLabel,
  });

  final AppVoiceCardVariant variant;
  final String title;
  final String metaLabel;
  final String playLabel;
  final Widget artwork;
  final VoidCallback? onPlay;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return variant == AppVoiceCardVariant.featured
        ? _buildFeatured()
        : _buildCompact();
  }

  Widget _buildFeatured() {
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
                  Text(
                    title,
                    style: AppTypography.headingSection.copyWith(
                      color: AppColors.textOnAction,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  Text(
                    metaLabel,
                    style: AppTypography.labelMetadata.copyWith(
                      color: AppColors.textOnAction,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s16),
                  _PlayPill(
                    label: playLabel,
                    backgroundColor: AppColors.surfaceCard,
                    foregroundColor: AppColors.textBrand,
                    onPressed: onPlay,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s16),
            Container(
              width: _featuredArtworkSize,
              height: _featuredArtworkSize,
              decoration: const BoxDecoration(
                color: AppColors.subjectPhysics,
                borderRadius: _chipRadius,
              ),
              child: Center(child: artwork),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompact() {
    return Semantics(
      label: semanticsLabel ?? title,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s16),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: _cardRadius,
          border: Border.all(color: AppColors.borderDefault),
        ),
        child: Row(
          children: [
            Container(
              width: AppSizes.control40,
              height: AppSizes.control40,
              decoration: const BoxDecoration(
                color: AppColors.subjectLanguage,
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
            _PlayPill(
              label: playLabel,
              backgroundColor: AppColors.actionSubtle,
              foregroundColor: AppColors.textBrand,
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
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onPressed,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSizes.control44),
        child: Center(
          widthFactor: 1,
          child: Material(
            color: backgroundColor,
            borderRadius: _pillRadius,
            child: InkWell(
              onTap: onPressed,
              borderRadius: _pillRadius,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                  vertical: AppSpacing.s8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.play_arrow,
                      size: AppSizes.icon16,
                      color: foregroundColor,
                    ),
                    const SizedBox(width: AppSpacing.s4),
                    Text(
                      label,
                      style: AppTypography.labelAction.copyWith(
                        color: foregroundColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
