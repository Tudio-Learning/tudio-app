import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_class_tile.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppClassTile', () {
    testWidgets('renders unselected state and fires onTap', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppClassTile(
              overlineLabel: 'CLASS',
              numberLabel: '8',
              selected: false,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('CLASS'), findsOneWidget);
      expect(find.text('8'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsNothing);

      final semantics = tester.getSemantics(find.byType(AppClassTile));
      expect(semantics.flagsCollection.isSelected, Tristate.isFalse);

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(AppClassTile),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, AppColors.actionSubtle);

      await tester.tap(find.byType(AppClassTile));
      expect(tapped, isTrue);
    });

    testWidgets('renders selected state with check badge and semantics', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppClassTile(
              overlineLabel: 'CLASS',
              numberLabel: '10',
              selected: true,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('10'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget);

      final semantics = tester.getSemantics(find.byType(AppClassTile));
      expect(semantics.flagsCollection.isSelected, Tristate.isTrue);

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(AppClassTile),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, AppColors.actionPrimary);
    });
    testWidgets('supports custom minWidth and minHeight', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppClassTile(
              overlineLabel: 'CLASS',
              numberLabel: '10',
              selected: true,
              minWidth: 110,
              minHeight: 84,
              onTap: () {},
            ),
          ),
        ),
      );

      final size = tester.getSize(find.byType(AppClassTile));
      expect(size.width, closeTo(110, 0.5));
      expect(size.height, closeTo(84, 0.5));
    });
  });
}
