import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// Figma "03 · Personal setup" (154:2654): 18px solid thumb (9px radius).
const double _thumbRadius = 9;

class _EdgeToEdgeRoundedRectSliderTrackShape
    extends RoundedRectSliderTrackShape {
  const _EdgeToEdgeRoundedRectSliderTrackShape();

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? AppSpacing.s6;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    return Rect.fromLTWH(
      offset.dx,
      trackTop,
      parentBox.size.width,
      trackHeight,
    );
  }
}

/// Integer slider with edge-aligned min/max labels and accessible semantics.
class AppAgeSlider extends StatelessWidget {
  const AppAgeSlider({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    required this.minLabel,
    required this.maxLabel,
    required this.semanticsLabel,
    required this.semanticValue,
    this.trackKey,
    this.horizontalPadding = AppSpacing.s4,
  }) : assert(max > min, 'max must be greater than min');

  final int value;
  final int min;
  final int max;
  final ValueChanged<int>? onChanged;
  final String minLabel;
  final String maxLabel;
  final String semanticsLabel;
  final String semanticValue;
  final Key? trackKey;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(min, max);
    final labelStyle = AppTypography.labelDefault.copyWith(
      color: AppColors.textSecondary,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Semantics(
            slider: true,
            label: semanticsLabel,
            value: semanticValue,
            child: SliderTheme(
              data: SliderThemeData(
                trackHeight: AppSpacing.s6,
                activeTrackColor: AppColors.actionAccent,
                inactiveTrackColor: AppColors.progressTrack,
                thumbColor: AppColors.actionAccent,
                thumbShape: const RoundSliderThumbShape(
                  enabledThumbRadius: _thumbRadius,
                ),
                overlayShape: SliderComponentShape.noOverlay,
                trackShape: const _EdgeToEdgeRoundedRectSliderTrackShape(),
                tickMarkShape: SliderTickMarkShape.noTickMark,
              ),
              child: SizedBox(
                height: 36,
                child: Slider(
                  key: trackKey,
                  value: clamped.toDouble(),
                  min: min.toDouble(),
                  max: max.toDouble(),
                  divisions: max - min,
                  semanticFormatterCallback: (_) => semanticValue,
                  onChanged: onChanged != null
                      ? (next) => onChanged!(next.round())
                      : null,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s2),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(minLabel, style: labelStyle),
              Text(maxLabel, style: labelStyle),
            ],
          ),
        ),
      ],
    );
  }
}
