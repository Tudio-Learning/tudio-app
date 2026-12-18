import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_curriculum_option.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppCurriculumOption', () {
    testWidgets('renders unselected card with leadingIcon and fires onTap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppCurriculumOption(
              title: 'Tamil Nadu State Board',
              subtitle: 'Samacheer Kalvi',
              leadingIcon: const Icon(Icons.menu_book),
              selected: false,
              selectedOverline: 'SELECTED',
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Tamil Nadu State Board'), findsOneWidget);
      expect(find.text('Samacheer Kalvi'), findsOneWidget);
      expect(find.byIcon(Icons.menu_book), findsOneWidget);
      expect(find.byIcon(Icons.check), findsNothing);
      expect(find.text('SELECTED'), findsNothing);

      final semantics = tester.getSemantics(find.byType(AppCurriculumOption));
      expect(semantics.flagsCollection.isSelected, Tristate.isFalse);

      await tester.tap(find.byType(AppCurriculumOption));
      expect(tapped, isTrue);
    });

    testWidgets('renders selected card with overline and check circle', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppCurriculumOption(
              title: 'Kerala State Syllabus',
              subtitle: 'SCERT - English & Malayalam medium',
              leadingIcon: const Icon(Icons.menu_book),
              selected: true,
              selectedOverline: 'SELECTED',
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('SELECTED'), findsOneWidget);
      expect(find.text('Kerala State Syllabus'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget);
      expect(find.byIcon(Icons.menu_book), findsNothing);

      final semantics = tester.getSemantics(find.byType(AppCurriculumOption));
      expect(semantics.flagsCollection.isSelected, Tristate.isTrue);

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(AppCurriculumOption),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, AppColors.actionSelected);
    });
    testWidgets('supports custom minHeight and iconContainerSize', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppCurriculumOption(
              title: 'Kerala State Syllabus',
              subtitle: 'SCERT · English & Malayalam medium',
              leadingIcon: const Icon(Icons.menu_book),
              selected: true,
              selectedOverline: 'SELECTED',
              minHeight: 80,
              iconContainerSize: 36,
              onTap: () {},
            ),
          ),
        ),
      );

      final size = tester.getSize(find.byType(AppCurriculumOption));
      expect(size.height, greaterThanOrEqualTo(80));
    });
  });
}
