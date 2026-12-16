import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_subject_tile.dart';
import 'package:tudio_app/design_system/components/app_subject_tone.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppSubjectTile', () {
    testWidgets('renders title, subtitle, icon slot, and fires onTap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppSubjectTile(
              tone: AppSubjectTone.mathematics,
              title: 'Mathematics',
              subtitle: '12 chapters',
              icon: const Icon(Icons.calculate),
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Mathematics'), findsOneWidget);
      expect(find.text('12 chapters'), findsOneWidget);
      expect(find.byIcon(Icons.calculate), findsOneWidget);

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(AppSubjectTile),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, AppColors.subjectMathematics);

      await tester.tap(find.byType(AppSubjectTile));
      expect(tapped, isTrue);
    });

    test('maps all AppSubjectTone values to expected AppColors', () {
      expect(
        AppSubjectTone.mathematics.backgroundColor,
        AppColors.subjectMathematics,
      );
      expect(AppSubjectTone.physics.backgroundColor, AppColors.subjectPhysics);
      expect(
        AppSubjectTone.chemistry.backgroundColor,
        AppColors.subjectChemistry,
      );
      expect(AppSubjectTone.biology.backgroundColor, AppColors.subjectBiology);
      expect(
        AppSubjectTone.language.backgroundColor,
        AppColors.subjectLanguage,
      );
    });
  });
}
