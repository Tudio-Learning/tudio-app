import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_revision_subject_row.dart';
import 'package:tudio_app/design_system/components/app_subject_tone.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppRevisionSubjectRow', () {
    testWidgets(
      'renders title, clamped progress, percent pill, and fires tap',
      (tester) async {
        var tapped = false;

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(
              body: AppRevisionSubjectRow(
                tone: AppSubjectTone.chemistry,
                icon: const Icon(Icons.science),
                title: 'Chemistry',
                progress: -0.3,
                percentLabel: '0%',
                onTap: () => tapped = true,
              ),
            ),
          ),
        );

        expect(find.text('Chemistry'), findsOneWidget);
        expect(find.text('0%'), findsOneWidget);
        expect(find.byIcon(Icons.science), findsOneWidget);
        expect(find.byIcon(Icons.chevron_right), findsOneWidget);

        final material = tester.widget<Material>(
          find.descendant(
            of: find.byType(AppRevisionSubjectRow),
            matching: find.byType(Material),
          ),
        );
        expect(material.color, AppColors.subjectChemistry);

        final bar = tester.widget<LinearProgressIndicator>(
          find.byType(LinearProgressIndicator),
        );
        expect(bar.value, 0.0);

        await tester.tap(find.byType(AppRevisionSubjectRow));
        expect(tapped, isTrue);
      },
    );
  });
}
