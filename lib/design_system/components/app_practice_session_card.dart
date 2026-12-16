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

// Artwork chip dimension larger than AppSizes.control62 for practice banner.
const double _artworkSize = 64;

/// Gradient banner card introducing a practice or mock test session.
class AppPracticeSessionCard extends StatelessWidget {
  const AppPracticeSessionCard({
    super.key,
    required this.overline,
    required this.title,
    required this.metaLabel,
    required this.artwork,
    this.onTap,
    this.semanticsLabel,
  });

  final String overline;
  final String title;
  final String metaLabel;
  final Widget artwork;
  final VoidCallback? onTap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      enabled: onTap != null,
      label: semanticsLabel ?? title,
      child: Material(
        color: Colors.transparent,
        borderRadius: _cardRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: _cardRadius,
          child: Ink(
            decoration: const BoxDecoration(
              gradient: AppGradients.brandLaunch,
              borderRadius: _cardRadius,
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          overline,
                          style: AppTypography.labelOverline.copyWith(
                            color: AppColors.textOnAction,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s6),
                        Text(
                          title,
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
                      color: AppColors.subjectPhysics,
                      borderRadius: _chipRadius,
                    ),
                    child: Center(child: artwork),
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
