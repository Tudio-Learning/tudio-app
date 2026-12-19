import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_bottom_nav_dock.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_sizes.dart';

void main() {
  const fiveItems = [
    AppBottomNavItem(
      label: 'Home',
      icon: Icon(Icons.home_outlined),
      semanticLabel: 'Home tab',
    ),
    AppBottomNavItem(
      label: 'GK',
      icon: Icon(Icons.public),
      semanticLabel: 'GK tab',
    ),
    AppBottomNavItem(
      label: 'Learn',
      icon: Icon(Icons.menu_book_outlined),
      semanticLabel: 'Learn tab',
    ),
    AppBottomNavItem(
      label: 'Revise',
      icon: Icon(Icons.quiz_outlined),
      semanticLabel: 'Revise tab',
    ),
    AppBottomNavItem(
      label: 'Profile',
      icon: Icon(Icons.person_outline),
      semanticLabel: 'Profile tab',
    ),
  ];

  group('AppBottomNavDock', () {
    testWidgets('renders 5 items, selects tapped tab, and taps raised center', (
      tester,
    ) async {
      int? tappedIndex;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: Center(
              child: AppBottomNavDock(
                items: fiveItems,
                selectedIndex: 0,
                onSelected: (index) => tappedIndex = index,
              ),
            ),
          ),
        ),
      );

      final homeSemantics = tester.getSemantics(
        find.bySemanticsLabel('Home tab'),
      );
      expect(homeSemantics.flagsCollection.isSelected, Tristate.isTrue);

      final learnSemantics = tester.getSemantics(
        find.bySemanticsLabel('Learn tab'),
      );
      expect(learnSemantics.flagsCollection.isSelected, Tristate.isFalse);

      // Verify raised center circle size is control54 and tap its top half.
      final centerIcon = find.byIcon(Icons.menu_book_outlined);
      final circleRect = tester.getRect(centerIcon);
      await tester.tapAt(Offset(circleRect.center.dx, circleRect.top - 4));
      expect(tappedIndex, 2);

      // Verify tapping another tab fires onSelected.
      await tester.tap(find.text('Profile'));
      expect(tappedIndex, 4);

      final centerCircle = find.ancestor(
        of: centerIcon,
        matching: find.byType(Container),
      );
      expect(tester.getSize(centerCircle.first).width, AppSizes.control54);
      expect(tester.getSize(centerCircle.first).height, AppSizes.control54);
    });

    testWidgets('supports 2 items and centerIndex null without raised circle', (
      tester,
    ) async {
      int? tappedIndex;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppBottomNavDock(
              items: fiveItems.take(2).toList(),
              selectedIndex: 1,
              centerIndex: null,
              onSelected: (index) => tappedIndex = index,
            ),
          ),
        ),
      );

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('GK'), findsOneWidget);

      await tester.tap(find.text('Home'));
      expect(tappedIndex, 0);
    });

    testWidgets(
      'matches Figma 390x844 dock rects and handles 1.5x / long labels',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        int? tapped;
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(
              body: Stack(
                children: [
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 22,
                    child: AppBottomNavDock(
                      dockKey: const ValueKey('figma-dock'),
                      raisedCircleKey: const ValueKey('figma-raised'),
                      dockHeight: 57,
                      dockRadius: const BorderRadius.all(Radius.circular(29)),
                      dockHorizontalPadding: 6,
                      iconSize: 18,
                      raisedCircleSize: 48,
                      raisedIconSize: 20,
                      raisedOverhang: 24,
                      items: fiveItems,
                      selectedIndex: 0,
                      onSelected: (index) => tapped = index,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );

        final dockRect = tester.getRect(
          find.byKey(const ValueKey('figma-dock')),
        );
        final raisedRect = tester.getRect(
          find.byKey(const ValueKey('figma-raised')),
        );

        expect(dockRect.left, closeTo(16, 1.5));
        expect(dockRect.top, closeTo(765, 1.5));
        expect(dockRect.width, closeTo(358, 1.5));
        expect(dockRect.height, closeTo(57, 1.5));
        expect(raisedRect.width, closeTo(48, 1.5));
        expect(raisedRect.height, closeTo(48, 1.5));

        await tester.tapAt(Offset(raisedRect.center.dx, raisedRect.top + 4));
        expect(tapped, 2);

        // Verify no overflow at 1.5x text scale on compact 360x640 with long label.
        tester.view.physicalSize = const Size(360, 640);
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(360, 640),
              textScaler: TextScaler.linear(1.5),
            ),
            child: MaterialApp(
              theme: AppTheme.light,
              home: Scaffold(
                body: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: AppBottomNavDock(
                    items: const [
                      AppBottomNavItem(
                        label: 'ഹോം പേജ്',
                        icon: Icon(Icons.home_outlined),
                        semanticLabel: 'Home',
                      ),
                      AppBottomNavItem(
                        label: 'പൊതുവിജ്ഞാനം',
                        icon: Icon(Icons.public),
                        semanticLabel: 'GK',
                      ),
                      AppBottomNavItem(
                        label: 'പഠിക്കുക',
                        icon: Icon(Icons.menu_book_outlined),
                        semanticLabel: 'Learn',
                      ),
                      AppBottomNavItem(
                        label: 'പുനരവലോകനം',
                        icon: Icon(Icons.history),
                        semanticLabel: 'Revise',
                      ),
                      AppBottomNavItem(
                        label: 'പ്രൊഫൈൽ',
                        icon: Icon(Icons.person_outline),
                        semanticLabel: 'Profile',
                      ),
                    ],
                    selectedIndex: 0,
                    onSelected: (_) {},
                  ),
                ),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
      },
    );
  });
}
