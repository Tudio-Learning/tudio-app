import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_gradients.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): confirm 25px hero card radius in AppRadius
const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(25));
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

// Figma "05 · Home" (154:996): 350x183, earth art 150x151 at (186, 15).
const double _heroMinHeight = 183;
const double _artworkTop = 15;
const double _artworkRight = 14;
const double _textRightClearance = 154;
const double _pillMinHeight = 25;
const double _buttonMinHeight = 31;

/// Wide Daily GK / study-space hero card for "05 · Home".
class AppDailyGkHeroCard extends StatelessWidget {
  const AppDailyGkHeroCard({
    super.key,
    required this.pillLabel,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.artwork,
    required this.onActionPressed,
    this.pillKey,
    this.actionKey,
    this.semanticsLabel,
  });

  final String pillLabel;
  final String title;
  final String subtitle;
  final String actionLabel;
  final Widget artwork;
  final VoidCallback? onActionPressed;
  final Key? pillKey;
  final Key? actionKey;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel ?? '$pillLabel. $title. $subtitle',
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: _heroMinHeight),
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: AppGradients.loginBackground,
            borderRadius: _cardRadius,
          ),
          child: Stack(
            children: [
              Positioned(
                top: _artworkTop,
                right: _artworkRight,
                child: artwork,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  14,
                  14,
                  _textRightClearance,
                  14,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ConstrainedBox(
                      key: pillKey,
                      constraints: const BoxConstraints(
                        minHeight: _pillMinHeight,
                      ),
                      child: DecoratedBox(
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
                            pillLabel,
                            style: AppTypography.labelOverline.copyWith(
                              color: AppColors.textBrand,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    Text(
                      title,
                      style: AppTypography.headingSection.copyWith(
                        color: AppColors.textOnAction,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    Text(
                      subtitle,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textOnAction,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    Semantics(
                      button: true,
                      enabled: onActionPressed != null,
                      label: actionLabel,
                      child: Material(
                        key: actionKey,
                        color: AppColors.subjectPhysics,
                        borderRadius: _pillRadius,
                        child: InkWell(
                          onTap: onActionPressed,
                          borderRadius: _pillRadius,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              minHeight: _buttonMinHeight,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.s16,
                                vertical: AppSpacing.s6,
                              ),
                              child: Text(
                                actionLabel,
                                style: AppTypography.labelDefault.copyWith(
                                  color: AppColors.textBrand,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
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
