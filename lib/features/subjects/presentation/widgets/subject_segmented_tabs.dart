import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/color_palette.dart';
import '../../../../design_system/typography/app_typography.dart';

// Figma "07 · Physics chapters" segmented control geometry (350x48, r24).
const double _trackHeight = 48;
const double _trackPaddingH = 5;
const double _trackPaddingV =
    4; // 1px border sits inside: 48 - 2 - 8 = 38px pill height
const double _pillInnerGap = 6; // 350 - 2 - 10 - 6 = 332 => 166px per pill
const BorderRadius _trackRadius = BorderRadius.all(Radius.circular(24));
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(19));
const double _bookIconWidth = 15;
const double _bookIconHeight = 14;
const double _refreshIconSize = 15;
const double _iconLabelGap = 8;

/// Reusable two-tab segmented pill control for subject detail screens.
class SubjectSegmentedTabs extends StatelessWidget {
  const SubjectSegmentedTabs({
    super.key,
    required this.selectedIndex,
    required this.firstLabel,
    required this.secondLabel,
    required this.onChanged,
    this.activePillKey,
    this.firstTabKey,
    this.secondTabKey,
    this.firstLabelKey,
    this.secondLabelKey,
  });

  final int selectedIndex;
  final String firstLabel;
  final String secondLabel;
  final ValueChanged<int> onChanged;
  final Key? activePillKey;
  final Key? firstTabKey;
  final Key? secondTabKey;
  final Key? firstLabelKey;
  final Key? secondLabelKey;

  @override
  Widget build(BuildContext context) {
    final isFirstSelected = selectedIndex == 0;

    return Container(
      height: _trackHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: _trackPaddingH,
        vertical: _trackPaddingV,
      ),
      decoration: BoxDecoration(
        color: ColorPalette.subjectTabTrack,
        borderRadius: _trackRadius,
        border: Border.all(color: ColorPalette.subjectTabBorder),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final pillWidth = (constraints.maxWidth - _pillInnerGap) / 2;
          final animDuration = MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 200);
          return Stack(
            children: [
              AnimatedPositioned(
                duration: animDuration,
                curve: Curves.easeOutCubic,
                left: isFirstSelected ? 0 : pillWidth + _pillInnerGap,
                top: 0,
                bottom: 0,
                width: pillWidth,
                child: DecoratedBox(
                  key: activePillKey,
                  decoration: const BoxDecoration(
                    borderRadius: _pillRadius,
                    gradient: LinearGradient(
                      colors: [
                        ColorPalette.subjectTabActiveStart,
                        AppColors.actionAccent,
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: isFirstSelected,
                      label: firstLabel,
                      excludeSemantics: true,
                      child: InkWell(
                        key: firstTabKey,
                        onTap: () => onChanged(0),
                        borderRadius: _pillRadius,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ExcludeSemantics(
                                child: Image.asset(
                                  'assets/icons/nav_learn_book.png',
                                  width: _bookIconWidth,
                                  height: _bookIconHeight,
                                  fit: BoxFit.contain,
                                  color: isFirstSelected
                                      ? AppColors.textOnAction
                                      : AppColors.textBrand,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Icon(
                                        Icons.menu_book_outlined,
                                        size: _bookIconWidth,
                                        color: isFirstSelected
                                            ? AppColors.textOnAction
                                            : AppColors.textBrand,
                                      ),
                                ),
                              ),
                              const SizedBox(width: _iconLabelGap),
                              Text(
                                firstLabel,
                                key: firstLabelKey,
                                style: AppTypography.labelAction.copyWith(
                                  color: isFirstSelected
                                      ? AppColors.textOnAction
                                      : AppColors.textBrand,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: !isFirstSelected,
                      label: secondLabel,
                      excludeSemantics: true,
                      child: InkWell(
                        key: secondTabKey,
                        onTap: () => onChanged(1),
                        borderRadius: _pillRadius,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ExcludeSemantics(
                                // Placeholder icon: export refresh glyph from Figma for exact stroke match.
                                child: Icon(
                                  Icons.refresh,
                                  size: _refreshIconSize,
                                  color: !isFirstSelected
                                      ? AppColors.textOnAction
                                      : AppColors.textBrand,
                                ),
                              ),
                              const SizedBox(width: _iconLabelGap),
                              Text(
                                secondLabel,
                                key: secondLabelKey,
                                style: AppTypography.labelAction.copyWith(
                                  color: !isFirstSelected
                                      ? AppColors.textOnAction
                                      : AppColors.textBrand,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
