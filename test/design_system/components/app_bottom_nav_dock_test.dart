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
  });
}
