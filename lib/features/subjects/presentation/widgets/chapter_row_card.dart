import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_sizes.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../data/subject_catalog.dart';
import 'sine_wave_painter.dart';

// Figma "07 · Physics chapters" row geometry (350x68, r18).
const double chapterRowHeight = 68;
const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(18));
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));
const double _iconCircleSize = 40;
const double _leftInsetBorderCompensated = 12; // aligns iconCircle at x=32
const double _rightInsetPillCompensated = 12; // aligns pills at L280
const double _rightInsetChevronCompensated = 17; // centers 20px box at x=346
const double _iconToTextGap = 9; // 12 + 40 + 9 = 61 card-relative (x=81)
const double _textToPillGap =
    1; // gives 198px title width for row 2 ("Magnetic Effect of Current")
const double _textToChevronGap = 8; // ends at x=332 (chevron left 340 - 8)
const double _verticalPadding = 10;
const double _titleSubtitleGap = 8;
const double _pillWidth = 78;
const double _pillHeight = 26;
const double _chevronBoxSize = AppSizes.icon20;

/// Chapter or mock-test row card matching Figma "07 · Physics chapters".
class ChapterRowCard extends StatelessWidget {
  const ChapterRowCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.statusLabel,
    required this.iconWidget,
    this.isMockTests = false,
    this.isMalayalamScript = false,
    this.semanticsPosition,
    this.pillLabel,
    this.pillColor,
    this.onTap,
    this.iconCircleKey,
    this.titleKey,
    this.subtitleKey,
    this.pillKey,
    this.chevronKey,
  });

  final String title;
  final String subtitle;
  final String statusLabel;
  final Widget iconWidget;
  final bool isMockTests;
  final bool isMalayalamScript;
  final String? semanticsPosition;
  final String? pillLabel;
  final Color? pillColor;
  final VoidCallback? onTap;
  final Key? iconCircleKey;
  final Key? titleKey;
  final Key? subtitleKey;
  final Key? pillKey;
  final Key? chevronKey;

  /// Builds the leading glyph inside the 40x40 icon circle.
  static Widget buildChapterIcon({
    required SubjectChapter chapter,
    required String subjectAssetPath,
  }) {
    // DERIVED rule: completed -> check; otherwise chapter icon or subject PNG.
    if (chapter.status == ChapterStatus.completed) {
      // Placeholder icon: export check glyph from Figma if exact stroke match is needed.
      return const Icon(
        Icons.check,
        size: AppSizes.icon20,
        color: AppColors.textBrand,
      );
    }
    switch (chapter.iconKind) {
      case ChapterIconKind.sineWave:
        return const CustomPaint(
          size: Size(20, 18),
          painter: SineWavePainter(strokeWidth: 2),
        );
      case ChapterIconKind.lightning:
      case ChapterIconKind.subjectAsset:
        return Image.asset(
          subjectAssetPath,
          width: 20,
          height: 20,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasPill = pillLabel != null && pillColor != null;
    final cardColor = isMockTests
        ? AppColors.subjectChemistry
        : AppColors.surfaceCard;
    // DERIVED: Malayalam row titles use Noto Sans Malayalam Regular 16/21, tracking 0.
    final titleStyle = isMalayalamScript && !isMockTests
        ? AppTypography.malayalamBody
        : AppTypography.bodyStrong;
    final semanticsLabel = semanticsPosition == null
        ? '$title, $statusLabel'
        : '$title, $statusLabel, $semanticsPosition';

    return Semantics(
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      label: semanticsLabel,
      child: Material(
        color: cardColor,
        shape: isMockTests
            ? const RoundedRectangleBorder(borderRadius: _cardRadius)
            : const RoundedRectangleBorder(
                borderRadius: _cardRadius,
                side: BorderSide(color: AppColors.borderDefault),
              ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: _cardRadius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: chapterRowHeight),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                isMockTests ? 12 : _leftInsetBorderCompensated,
                _verticalPadding,
                hasPill
                    ? (isMockTests ? 12 : _rightInsetPillCompensated)
                    : (isMockTests ? 17 : _rightInsetChevronCompensated),
                _verticalPadding,
              ),
              child: Row(
                children: [
                  ExcludeSemantics(
                    child: Container(
                      key: iconCircleKey,
                      width: _iconCircleSize,
                      height: _iconCircleSize,
                      decoration: const BoxDecoration(
                        color: AppColors.actionSubtle,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: iconWidget,
                    ),
                  ),
                  const SizedBox(width: _iconToTextGap),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          key: titleKey,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: titleStyle,
                        ),
                        const SizedBox(height: _titleSubtitleGap),
                        Text(
                          subtitle,
                          key: subtitleKey,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.labelMetadata.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: hasPill ? _textToPillGap : _textToChevronGap),
                  if (hasPill)
                    ExcludeSemantics(
                      child: Container(
                        key: pillKey,
                        width: _pillWidth,
                        height: _pillHeight,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: pillColor,
                          borderRadius: _pillRadius,
                        ),
                        child: Text(
                          pillLabel!,
                          maxLines: 1,
                          style: AppTypography.labelDefault.copyWith(
                            color: AppColors.textBrand,
                          ),
                        ),
                      ),
                    )
                  else
                    ExcludeSemantics(
                      child: SizedBox(
                        key: chevronKey,
                        width: _chevronBoxSize,
                        height: _chevronBoxSize,
                        child: const Icon(
                          Icons.chevron_right,
                          size: AppSizes.icon20,
                          color: AppColors.textBrand,
                        ),
                      ),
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
