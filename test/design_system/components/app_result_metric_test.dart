import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_result_metric.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppResultMetric', () {
    testWidgets('renders value, label, and all tone backgrounds', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: Column(
              children: [
                AppResultMetric(
                  value: '18',
                  label: 'Correct',
                  tone: AppResultTone.correct,
                ),
                AppResultMetric(
                  value: '2',
                  label: 'Incorrect',
                  tone: AppResultTone.incorrect,
                ),
                AppResultMetric(
                  value: '20',
                  label: 'Total',
                  tone: AppResultTone.neutral,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('18'), findsOneWidget);
      expect(find.text('Correct'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('Incorrect'), findsOneWidget);
      expect(find.text('20'), findsOneWidget);
      expect(find.text('Total'), findsOneWidget);

      final containers = tester
          .widgetList<Container>(find.byType(Container))
          .toList();
      expect(
        (containers[0].decoration as BoxDecoration).color,
        AppColors.resultCorrect,
      );
      expect(
        (containers[1].decoration as BoxDecoration).color,
        AppColors.resultIncorrect,
      );
      expect(
        (containers[2].decoration as BoxDecoration).color,
        AppColors.actionSelected,
      );
    });
  });
}
