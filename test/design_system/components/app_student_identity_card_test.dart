import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_student_identity_card.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppStudentIdentityCard', () {
    testWidgets('renders badge, wrapping name, meta, and artwork', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppStudentIdentityCard(
              badgeLabel: 'CLASS 10 · KERALA SCERT',
              name: 'അനന്യ കൃഷ്ണൻ / Ananya Krishnan',
              metaLabel: 'Academic year 2026–27',
              artwork: Icon(Icons.person),
            ),
          ),
        ),
      );

      expect(find.text('CLASS 10 · KERALA SCERT'), findsOneWidget);
      expect(find.text('അനന്യ കൃഷ്ണൻ / Ananya Krishnan'), findsOneWidget);
      expect(find.text('Academic year 2026–27'), findsOneWidget);
      expect(find.byIcon(Icons.person), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
