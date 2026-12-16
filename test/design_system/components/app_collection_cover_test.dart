import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_collection_cover.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppCollectionCover', () {
    testWidgets('renders overline pill, title, meta, artwork, and badge', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppCollectionCover(
              overline: 'DAILY GK',
              title: 'Kerala & India',
              metaLabel: '10 quick questions',
              artwork: Icon(Icons.public),
              cornerBadge: Icon(Icons.star),
            ),
          ),
        ),
      );

      expect(find.text('DAILY GK'), findsOneWidget);
      expect(find.text('Kerala & India'), findsOneWidget);
      expect(find.text('10 quick questions'), findsOneWidget);
      expect(find.byIcon(Icons.public), findsOneWidget);
      expect(find.byIcon(Icons.star), findsOneWidget);
    });
  });
}
