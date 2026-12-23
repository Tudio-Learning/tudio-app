import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/color_palette.dart';
import '../typography/app_typography.dart';

// TODO(design-system): confirm 28px card radius & 14px tile radius in AppRadius.
const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(28));
const BorderRadius _tileRadius = BorderRadius.all(Radius.circular(14));
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

const double _minHeight = 84;
const double _tileSize = 40;
const double _pillMinWidth = 55;
const double _pillHeight = 29;
const double _barHeight = 5;

/// Overall revision progress banner card for Figma "16 · Revision Zone".
class AppOverallProgressCard extends StatelessWidget {
  const AppOverallProgressCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.percent,
    required this.percentLabel,
    required this.icon,
    this.cardKey,
    this.tileKey,
    this.pillKey,
    this.barTrackKey,
    this.barFillKey,
    this.semanticsLabel,
  });

  final String title;
  final String subtitle;

  /// Progress percentage `0..100` (clamped internally to `0.0..1.0`).
  final double percent;
  final String percentLabel;
  final Widget icon;
  final Key? cardKey;
  final Key? tileKey;
  final Key? pillKey;
  final Key? barTrackKey;
  final Key? barFillKey;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final factor = (percent / 100.0).clamp(0.0, 1.0);

    return Semantics(
      label: semanticsLabel ?? '$title, $subtitle, $percentLabel',
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: _minHeight),
        child: DecoratedBox(
          key: cardKey,
          decoration: const BoxDecoration(
            borderRadius: _cardRadius,
            gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                ColorPalette.subjectHeroBgBottom,
                AppColors.actionAccent,
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 14, 14),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: Container(
                    key: tileKey,
                    width: _tileSize,
                    height: _tileSize,
                    decoration: const BoxDecoration(
                      color: AppColors.subjectPhysics,
                      borderRadius: _tileRadius,
                    ),
                    alignment: Alignment.center,
                    child: icon,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.headingCard.copyWith(
                                    fontSize: 17,
                                    height: 21 / 17,
                                    color: AppColors.textOnAction,
                                  ),
                                ),
                                Text(
                                  subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.bodySmall.copyWith(
                                    color: AppColors.textOnAction,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            key: pillKey,
                            constraints: const BoxConstraints(
                              minWidth: _pillMinWidth,
                              minHeight: _pillHeight,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: const BoxDecoration(
                              color: AppColors.surfaceCard,
                              borderRadius: _pillRadius,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              percentLabel,
                              style: AppTypography.bodyStrong.copyWith(
                                color: AppColors.textBrand,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return ClipRRect(
                            borderRadius: _pillRadius,
                            child: Stack(
                              children: [
                                Container(
                                  key: barTrackKey,
                                  width: constraints.maxWidth,
                                  height: _barHeight,
                                  color: AppColors.surfaceCard.withValues(
                                    alpha: 0.35,
                                  ),
                                ),
                                Container(
                                  key: barFillKey,
                                  width: constraints.maxWidth * factor,
                                  height: _barHeight,
                                  decoration: const BoxDecoration(
                                    color: AppColors.surfaceCard,
                                    borderRadius: _pillRadius,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
