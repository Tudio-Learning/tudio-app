import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../design_system/components/app_bottom_nav_dock.dart';
import '../../design_system/tokens/app_colors.dart';
import '../../design_system/tokens/app_sizes.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';

// Maps Figma visual dock order (Home, GK, Learn, Revise, Profile)
// to existing StatefulShellRoute branch indexes (0:Home, 1:Learn, 2:Tests, 3:Explore, 4:Profile).
const List<int> _visualToBranchIndex = [0, 3, 1, 2, 4];

// Figma "05 · Home" (154:1087): L16, R374, T765, 358x57, r29, raised circle 48.
const double _dockHeight = 57;
const BorderRadius _dockRadius = BorderRadius.all(Radius.circular(29));
const double _dockIconSize = 18;
const double _raisedOverhang = 24;
const double _raisedRingWidth = 2;
const double _learnVectorWidth = 15;
const double _learnVectorHeight = 13.5;
const double _dockBottomInsetDelta = 12;

/// Shared five-tab floating dock navigation shell:
/// Visual order: Home, GK (Explore), Learn (raised), Revise (Tests), Profile.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final bottomOffset = bottomInset > 0
        ? math.max(bottomInset - _dockBottomInsetDelta, AppSpacing.s12)
        : AppSpacing.s16;
    final selectedVisualIndex = _visualToBranchIndex.indexOf(
      navigationShell.currentIndex,
    );

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          navigationShell,
          Positioned(
            left: AppSpacing.s16,
            right: AppSpacing.s16,
            bottom: bottomOffset,
            child: AppBottomNavDock(
              dockKey: const ValueKey('shell-nav-dock'),
              raisedCircleKey: const ValueKey('shell-nav-learn-circle'),
              semanticsLabel: l10n.navDockSemantics,
              selectedIndex: selectedVisualIndex < 0 ? 0 : selectedVisualIndex,
              dockHeight: _dockHeight,
              dockRadius: _dockRadius,
              dockHorizontalPadding: AppSpacing.s6,
              iconSize: _dockIconSize,
              raisedCircleSize: AppSizes.control48,
              raisedIconSize: AppSizes.icon20,
              raisedOverhang: _raisedOverhang,
              raisedRingColor: AppColors.surfaceCard,
              raisedRingWidth: _raisedRingWidth,
              onSelected: (visualIndex) {
                final branchIndex = _visualToBranchIndex[visualIndex];
                navigationShell.goBranch(
                  branchIndex,
                  initialLocation: branchIndex == navigationShell.currentIndex,
                );
              },
              items: [
                AppBottomNavItem(
                  label: l10n.navHome,
                  icon: const Icon(Icons.home_outlined),
                  semanticLabel: l10n.navHome,
                  pillKey: const ValueKey('shell-nav-home-pill'),
                ),
                AppBottomNavItem(
                  label: l10n.navGk,
                  icon: const Icon(Icons.public),
                  semanticLabel: l10n.navGk,
                  pillKey: const ValueKey('shell-nav-gk-pill'),
                ),
                AppBottomNavItem(
                  label: l10n.navLearn,
                  icon: Image.asset(
                    'assets/icons/nav_learn_book.png',
                    width: _learnVectorWidth,
                    height: _learnVectorHeight,
                    fit: BoxFit.contain,
                    color: AppColors.textOnAction,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.menu_book_outlined),
                  ),
                  semanticLabel: l10n.navLearn,
                ),
                AppBottomNavItem(
                  label: l10n.navRevise,
                  icon: const Icon(Icons.history),
                  semanticLabel: l10n.navRevise,
                  pillKey: const ValueKey('shell-nav-revise-pill'),
                ),
                AppBottomNavItem(
                  label: l10n.navProfile,
                  icon: const Icon(Icons.person_outline),
                  semanticLabel: l10n.navProfile,
                  pillKey: const ValueKey('shell-nav-profile-pill'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
