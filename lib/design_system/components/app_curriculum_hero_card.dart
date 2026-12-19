import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_gradients.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once 22px card radius is confirmed
const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(22));
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

const double _heroMinHeight = 154;
// Reserves horizontal space for the 71px rotated chip (34px right margin in 350px card).
const double _artworkRightInset = 34;
const double _artworkTextClearance = 114;

// TODO(design-system): promote 32/34 ExtraBold hero title (-1.66 tracking) to AppTypography
final TextStyle _heroTitleStyle = AppTypography.headingScreen.copyWith(
  fontSize: 32,
  height: 34 / 32,
  letterSpacing: -1.66,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textOnAction,
);

/// Gradient hero banner card for "04 · Academic setup".
class AppCurriculumHeroCard extends StatelessWidget {
  const AppCurriculumHeroCard({
    super.key,
    required this.pillLabel,
    required this.title,
    required this.subtitle,
    required this.artwork,
    this.pillKey,
    this.semanticsLabel,
  });

  final String pillLabel;
  final String title;
  final String subtitle;
  final Widget artwork;
  final Key? pillKey;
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
            alignment: Alignment.centerRight,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s16,
                  14,
                  _artworkTextClearance,
                  14,
                ),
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
                          horizontal: AppSpacing.s16,
                          vertical: AppSpacing.s6,
                        ),
                        child: Text(
                          pillLabel,
                          style: AppTypography.labelDefault.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    Text(title, style: _heroTitleStyle),
                    const SizedBox(height: AppSpacing.s6),
                    Text(
                      subtitle,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textOnAction,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: _artworkRightInset),
                child: artwork,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
