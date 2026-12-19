import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_key_takeaway.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppKeyTakeaway', () {
    testWidgets('renders overline and body inside surfaceRaisedTint', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppKeyTakeaway(
              overline: 'KEY TAKEAWAY',
              text: 'Periyar is the longest river in Kerala.',
            ),
          ),
        ),
      );

      expect(find.text('KEY TAKEAWAY'), findsOneWidget);
      expect(
        find.text('Periyar is the longest river in Kerala.'),
        findsOneWidget,
      );

      final card = tester.widget<Container>(find.byType(Container).first);
      expect(
        (card.decoration as BoxDecoration).color,
        AppColors.surfaceRaisedTint,
      );
    });
  });
}
