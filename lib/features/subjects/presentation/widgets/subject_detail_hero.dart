import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/color_palette.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../data/subject_catalog.dart';
import 'sine_wave_painter.dart';

// Figma "07 · Physics chapters" hero card geometry (350x186, r26).
const double subjectDetailHeroHeight = 186;
const BorderRadius _heroRadius = BorderRadius.all(Radius.circular(26));
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));
const double _pillLeft = 14;
const double _pillTop = 14;
const double _pillWidth = 144;
const double _pillHeight = 26;
const double _titleLeft = 14;
const double _titleMaxWidth = 208;
const double _titleTop = 63;
const double _sublineTop = 124;

// DERIVED: 77x77 square rotated +12 deg gives ~91.3x91.3 rotated bounding box
// matching Figma's L247.3 T144.7 91.4x90.6 (hero-relative center 273, 88).
const double _tileSize = 77;
const double _tileRotationRadians = 12 * math.pi / 180;
const BorderRadius _tileRadius = BorderRadius.all(Radius.circular(22));
const double _tileLeft = 273 - (_tileSize / 2);
const double _tileTop = 88 - (_tileSize / 2);
const double _heroGlyphSize = 44;
const double _circleSize = 40;
const double _circleLeft = 286;
const double _circleTop = 106;
const double _circleGlyphSize = 20;

/// Hero banner card for `SubjectDetailScreen`, shared by all six subjects.
class SubjectDetailHero extends StatelessWidget {
  const SubjectDetailHero({
    super.key,
    required this.subject,
    required this.title,
    required this.pillLabel,
    required this.subline,
    this.pillKey,
    this.titleKey,
    this.sublineKey,
    this.tileKey,
    this.badgeCircleKey,
  });

  final SubjectDetailData subject;
  final String title;
  final String pillLabel;
  final String subline;
  final Key? pillKey;
  final Key? titleKey;
  final Key? sublineKey;
  final Key? tileKey;
  final Key? badgeCircleKey;

  @override
  Widget build(BuildContext context) {
    final isPhysics = subject.slug == 'physics';
    final isEnglish = subject.slug == 'english';
    // DERIVED: Malayalam uses Noto Sans Malayalam w400 with letterSpacing 0.
    final titleStyle = subject.isMalayalamScript
        ? AppTypography.displayScore.copyWith(
            fontFamily: AppTypography.malayalamFontFamily,
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            color: AppColors.textOnAction,
          )
        : AppTypography.displayScore.copyWith(color: AppColors.textOnAction);
    final circleColor = isEnglish
        ? AppColors.surfaceCard
        : AppColors.subjectLanguage;

    return Container(
      height: subjectDetailHeroHeight,
      decoration: const BoxDecoration(
        borderRadius: _heroRadius,
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [ColorPalette.subjectHeroBgBottom, AppColors.actionAccent],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: _pillLeft,
            top: _pillTop,
            child: Container(
              key: pillKey,
              width: _pillWidth,
              height: _pillHeight,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: _pillRadius,
              ),
              child: Text(
                pillLabel,
                maxLines: 1,
                style: AppTypography.labelDefault.copyWith(
                  color: AppColors.textBrand,
                ),
              ),
            ),
          ),
          // DERIVED: FittedBox prevents long subject titles (e.g. Mathematics,
          // Chemistry) from overlapping the hero illustration.
          Positioned(
            left: _titleLeft,
            top: _titleTop,
            width: _titleMaxWidth,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(title, key: titleKey, maxLines: 1, style: titleStyle),
            ),
          ),
          Positioned(
            left: _titleLeft,
            top: _sublineTop,
            width: _titleMaxWidth,
            child: Text(
              subline,
              key: sublineKey,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelAction.copyWith(
                color: AppColors.textOnAction,
              ),
            ),
          ),
          // DERIVED: Subject-colored rotated tile. Physics uses painted sine wave;
          // other subjects show their Explore PNG centered at ~44px.
          Positioned(
            left: _tileLeft,
            top: _tileTop,
            child: ExcludeSemantics(
              child: Transform.rotate(
                angle: _tileRotationRadians,
                child: Container(
                  key: tileKey,
                  width: _tileSize,
                  height: _tileSize,
                  decoration: BoxDecoration(
                    color: subject.cardColor,
                    borderRadius: _tileRadius,
                  ),
                  alignment: Alignment.center,
                  child: isPhysics
                      ? const CustomPaint(
                          size: Size(48, 34),
                          painter: SineWavePainter(showHeroAccents: true),
                        )
                      : Image.asset(
                          subject.iconAsset,
                          width: _heroGlyphSize,
                          height: _heroGlyphSize,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox.shrink(),
                        ),
                ),
              ),
            ),
          ),
          // DERIVED: Corner badge circle (peach #FFE4D3, white for English).
          Positioned(
            left: _circleLeft,
            top: _circleTop,
            child: ExcludeSemantics(
              child: Container(
                key: badgeCircleKey,
                width: _circleSize,
                height: _circleSize,
                decoration: BoxDecoration(
                  color: circleColor,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  subject.iconAsset,
                  width: _circleGlyphSize,
                  height: _circleGlyphSize,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
