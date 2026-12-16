import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_progress_card.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppProgressCard', () {
    testWidgets('renders label, percentLabel, and clamps progress 0..1', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: Column(
              children: [
                AppProgressCard(
                  label: 'Chapter progress',
                  percentLabel: '100%',
                  progress: 1.5,
                ),
                AppProgressCard(
                  label: 'Not started',
                  percentLabel: '0%',
                  progress: -0.2,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Chapter progress'), findsOneWidget);
      expect(find.text('100%'), findsOneWidget);
      expect(find.text('Not started'), findsOneWidget);
      expect(find.text('0%'), findsOneWidget);

      final bars = tester
          .widgetList<LinearProgressIndicator>(
            find.byType(LinearProgressIndicator),
          )
          .toList();
      expect(bars[0].value, 1.0);
      expect(bars[1].value, 0.0);
    });
  });
}
