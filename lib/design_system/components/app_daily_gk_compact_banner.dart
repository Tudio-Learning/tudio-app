import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../tokens/color_palette.dart';
import '../typography/app_typography.dart';

// TODO(design-system): confirm 25px banner radius in AppRadius.
const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(25));

// TODO(figma-value): measured ~78 deg CSS angle from ColorPalette.loginBgBottom
// to AppColors.actionAccent. Candidate to consolidate with ChooseVoiceScreen's
// 73 deg gradient into a single AppGradients entry after overlay verification.
const double _gkHeroGradientAngleDeg = 78;

LinearGradient _buildGkHeroGradient(Size size) {
  const radians = _gkHeroGradientAngleDeg * math.pi / 180.0;
  final dx = math.sin(radians);
  final dy = -math.cos(radians);
  final lineLength = (size.width * dx).abs() + (size.height * dy).abs();
  final beginX = -(dx * lineLength) / size.width;
  final beginY = -(dy * lineLength) / size.height;
  return LinearGradient(
    begin: Alignment(beginX, beginY),
    end: Alignment(-beginX, -beginY),
    colors: const [ColorPalette.loginBgBottom, AppColors.actionAccent],
  );
}

final LinearGradient _gkHeroGradient = _buildGkHeroGradient(
  const Size(350, 112),
);

// TODO(figma-value): ~30px ExtraBold title; tune tracking with overlay (0 to -1.3).
const TextStyle _defaultTitleStyle = TextStyle(
  fontFamily: AppTypography.interFontFamily,
  fontSize: 30,
  height: 32 / 30,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.9,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textOnAction,
);

// TODO(figma-value): candidate 12/16 vs 13/17; tune with overlay.
final TextStyle _defaultSubtitleStyle = AppTypography.bodySmall.copyWith(
  color: AppColors.textOnAction,
);

const double _minHeight = 112;
const double _textLeftPadding = 20;
const double _textRightClearance = 104;
const double _artTileSize = 70;
const double _artTileCenterRightInset = 60.5; // 350 - 289.5 = 60.5
const double _artTileTop = 26.8; // 61.8 - 35 = 26.8

/// Compact "Today's GK" hero banner for Figma "14 · Daily GK" (350x112, r25).
class AppDailyGkCompactBanner extends StatelessWidget {
  const AppDailyGkCompactBanner({
    super.key,
    required this.title,
    required this.subtitle,
    required this.artwork,
    this.titleStyle,
    this.subtitleStyle,
    this.cardKey,
    this.titleKey,
    this.subtitleKey,
    this.artworkKey,
    this.semanticsLabel,
  });

  final String title;
  final String subtitle;
  final Widget artwork;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final Key? cardKey;
  final Key? titleKey;
  final Key? subtitleKey;
  final Key? artworkKey;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final isMl = Localizations.localeOf(context).languageCode == 'ml';
    final resolvedTitleStyle =
        titleStyle ??
        (isMl
            ? _defaultTitleStyle.copyWith(
                fontFamily: AppTypography.malayalamFontFamily,
                fontWeight: FontWeight.w700,
                letterSpacing: 0,
              )
            : _defaultTitleStyle);
    final resolvedSubtitleStyle =
        subtitleStyle ??
        (isMl
            ? _defaultSubtitleStyle.copyWith(
                fontFamily: AppTypography.malayalamFontFamily,
                letterSpacing: 0,
              )
            : _defaultSubtitleStyle);

    return Semantics(
      label: semanticsLabel ?? '$title. $subtitle',
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: _minHeight),
        child: DecoratedBox(
          key: cardKey,
          decoration: BoxDecoration(
            gradient: _gkHeroGradient,
            borderRadius: _cardRadius,
          ),
          child: Stack(
            children: [
              Positioned(
                right: _artTileCenterRightInset - (_artTileSize / 2),
                top: _artTileTop,
                width: _artTileSize,
                height: _artTileSize,
                child: ExcludeSemantics(
                  child: KeyedSubtree(key: artworkKey, child: artwork),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  _textLeftPadding,
                  24,
                  _textRightClearance,
                  20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, key: titleKey, style: resolvedTitleStyle),
                    const SizedBox(height: AppSpacing.s12),
                    Text(
                      subtitle,
                      key: subtitleKey,
                      style: resolvedSubtitleStyle,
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
