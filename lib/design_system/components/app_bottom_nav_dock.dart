import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_elevation.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

// Space above the dock surface so the raised center circle stays within hit bounds.
const double _raisedTopOverhang = 16;

/// Destination item model for [AppBottomNavDock].
class AppBottomNavItem {
  const AppBottomNavItem({
    required this.label,
    required this.icon,
    required this.semanticLabel,
    this.pillKey,
    this.labelKey,
  });

  final String label;
  final Widget icon;
  final String semanticLabel;
  final Key? pillKey;
  final Key? labelKey;
}

/// Floating pill bottom navigation dock with an optional raised center action.
class AppBottomNavDock extends StatelessWidget {
  const AppBottomNavDock({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.centerIndex = 2,
    this.dockKey,
    this.raisedCircleKey,
    this.dockHeight = AppSizes.control56,
    this.dockRadius = _pillRadius,
    this.dockHorizontalPadding = AppSpacing.s8,
    this.dockVerticalPadding = AppSpacing.s6,
    this.iconSize = AppSizes.icon20,
    this.raisedCircleSize = AppSizes.control54,
    this.raisedIconSize = AppSizes.icon24,
    this.raisedOverhang = _raisedTopOverhang,
    this.raisedRingColor,
    this.raisedRingWidth = 0,
    this.semanticsLabel,
  }) : assert(items.length >= 2, 'items must contain at least 2 destinations.'),
       assert(
         selectedIndex >= 0 && selectedIndex < items.length,
         'selectedIndex must be within items bounds.',
       ),
       assert(
         centerIndex == null ||
             (centerIndex >= 0 && centerIndex < items.length),
         'centerIndex must be null or within items bounds.',
       );

  final List<AppBottomNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final int? centerIndex;
  final Key? dockKey;
  final Key? raisedCircleKey;
  final double dockHeight;
  final BorderRadius dockRadius;
  final double dockHorizontalPadding;
  final double dockVerticalPadding;
  final double iconSize;
  final double raisedCircleSize;
  final double raisedIconSize;
  final double raisedOverhang;
  final Color? raisedRingColor;
  final double raisedRingWidth;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final hasCenter = centerIndex != null;

    final stack = Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Padding(
          padding: EdgeInsets.only(top: hasCenter ? raisedOverhang : 0),
          child: Container(
            key: dockKey,
            constraints: BoxConstraints(minHeight: dockHeight),
            padding: EdgeInsets.symmetric(
              horizontal: dockHorizontalPadding,
              vertical: dockVerticalPadding,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceCard,
              borderRadius: dockRadius,
              border: Border.all(color: AppColors.borderDefault),
              boxShadow: AppElevation.floatingDock,
            ),
            child: Row(
              children: List.generate(items.length, (index) {
                if (hasCenter && index == centerIndex) {
                  // Reserve horizontal slot in the dock; interactive raised
                  // widget sits above in the Stack so taps on the top half hit.
                  return const Expanded(child: SizedBox.shrink());
                }
                return Expanded(
                  child: _DockTabItem(
                    item: items[index],
                    selected: index == selectedIndex,
                    iconSize: iconSize,
                    onTap: () => onSelected(index),
                  ),
                );
              }),
            ),
          ),
        ),
        if (hasCenter)
          Positioned.fill(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(items.length, (index) {
                if (index != centerIndex) {
                  return const Expanded(
                    child: IgnorePointer(child: SizedBox.shrink()),
                  );
                }
                return Expanded(
                  child: _RaisedCenterItem(
                    item: items[index],
                    selected: index == selectedIndex,
                    circleKey: raisedCircleKey,
                    circleSize: raisedCircleSize,
                    iconSize: raisedIconSize,
                    ringColor: raisedRingColor,
                    ringWidth: raisedRingWidth,
                    onTap: () => onSelected(index),
                  ),
                );
              }),
            ),
          ),
      ],
    );

    if (semanticsLabel == null) {
      return stack;
    }
    return Semantics(container: true, label: semanticsLabel, child: stack);
  }
}

class _DockTabItem extends StatelessWidget {
  const _DockTabItem({
    required this.item,
    required this.selected,
    required this.iconSize,
    required this.onTap,
  });

  final AppBottomNavItem item;
  final bool selected;
  final double iconSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foregroundColor = selected
        ? AppColors.actionAccent
        : AppColors.textSecondary;

    return Semantics(
      container: true,
      button: true,
      selected: selected,
      label: item.semanticLabel,
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: AppSizes.control44,
          minHeight: AppSizes.control44,
        ),
        child: Material(
          key: item.pillKey,
          color: selected ? AppColors.actionSelected : Colors.transparent,
          borderRadius: _pillRadius,
          child: InkWell(
            onTap: onTap,
            borderRadius: _pillRadius,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s6,
                vertical: AppSpacing.s4,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconTheme(
                    data: IconThemeData(size: iconSize, color: foregroundColor),
                    child: item.icon,
                  ),
                  const SizedBox(height: AppSpacing.s2),
                  Text(
                    item.label,
                    key: item.labelKey,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.labelMetadata.copyWith(
                      color: foregroundColor,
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

class _RaisedCenterItem extends StatelessWidget {
  const _RaisedCenterItem({
    required this.item,
    required this.selected,
    required this.circleKey,
    required this.circleSize,
    required this.iconSize,
    required this.ringColor,
    required this.ringWidth,
    required this.onTap,
  });

  final AppBottomNavItem item;
  final bool selected;
  final Key? circleKey;
  final double circleSize;
  final double iconSize;
  final Color? ringColor;
  final double ringWidth;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final labelColor = selected
        ? AppColors.actionAccent
        : AppColors.textSecondary;

    return Semantics(
      container: true,
      button: true,
      selected: selected,
      label: item.semanticLabel,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              key: circleKey,
              width: circleSize,
              height: circleSize,
              decoration: BoxDecoration(
                color: AppColors.actionPrimary,
                shape: BoxShape.circle,
                border: ringColor != null && ringWidth > 0
                    ? Border.all(color: ringColor!, width: ringWidth)
                    : null,
              ),
              child: Center(
                child: IconTheme(
                  data: IconThemeData(
                    size: iconSize,
                    color: AppColors.textOnAction,
                  ),
                  child: item.icon,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s2),
            Text(
              item.label,
              key: item.labelKey,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelMetadata.copyWith(color: labelColor),
            ),
          ],
        ),
      ),
    );
  }
}
