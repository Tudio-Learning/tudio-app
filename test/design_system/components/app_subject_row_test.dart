import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_subject_row.dart';
import 'package:tudio_app/design_system/components/app_subject_tone.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppSubjectRow', () {
    testWidgets('renders text, progress, percent pill, and fires onTap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppSubjectRow(
              tone: AppSubjectTone.physics,
              icon: const Icon(Icons.bolt),
              title: 'Physics',
              subtitle: '6 of 10 chapters',
              progress: 1.4,
              percentLabel: '60%',
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Physics'), findsOneWidget);
      expect(find.text('6 of 10 chapters'), findsOneWidget);
      expect(find.text('60%'), findsOneWidget);
      expect(find.byIcon(Icons.bolt), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(AppSubjectRow),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, AppColors.subjectPhysics);

      final bar = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(bar.value, 1.0);

      await tester.tap(find.byType(AppSubjectRow));
      expect(tapped, isTrue);
    });
  });
}
