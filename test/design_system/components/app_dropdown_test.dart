import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_dropdown.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppDropdown', () {
    testWidgets('renders label and selects an item', (tester) async {
      String? selected;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return AppDropdown<String>(
                  labelText: 'District',
                  hintText: 'Select district',
                  value: selected,
                  items: const [
                    AppDropdownItem(value: 'ekm', label: 'Ernakulam'),
                    AppDropdownItem(value: 'tvm', label: 'Thiruvananthapuram'),
                  ],
                  onChanged: (value) => setState(() => selected = value),
                );
              },
            ),
          ),
        ),
      );

      expect(find.text('District'), findsOneWidget);
      expect(find.text('Select district'), findsOneWidget);

      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Ernakulam').last);
      await tester.pumpAndSettle();

      expect(selected, 'ekm');
      expect(find.text('Ernakulam'), findsOneWidget);
    });
  });
}
