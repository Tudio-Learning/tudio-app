import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_profile_settings_row.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppProfileSettingsRow', () {
    testWidgets('renders icon, label, chevron, and fires onTap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppProfileSettingsRow(
              icon: const Icon(Icons.history),
              label: 'Revision history',
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Revision history'), findsOneWidget);
      expect(find.byIcon(Icons.history), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);

      await tester.tap(find.byType(AppProfileSettingsRow));
      expect(tapped, isTrue);
    });
  });
}
