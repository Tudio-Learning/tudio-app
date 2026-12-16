import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_search_field.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppSearchField', () {
    testWidgets('renders placeholder, search icon, and forwards changes', (
      tester,
    ) async {
      String? query;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppSearchField(
              hintText: 'Search subjects, chapters or lessons',
              onChanged: (value) => query = value,
            ),
          ),
        ),
      );

      expect(
        find.text('Search subjects, chapters or lessons'),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.search), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Physics');
      expect(query, 'Physics');
    });
  });
}
