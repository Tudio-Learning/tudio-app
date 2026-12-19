import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_home_header.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppHomeHeader', () {
    testWidgets('renders name, subtitle, bell, avatar, and fires callbacks', (
      tester,
    ) async {
      var bellTapped = false;
      var avatarTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppHomeHeader(
              name: 'Ananya Krishnan',
              subtitle: 'Class 10 · Kerala SCERT',
              bellSemanticsLabel: 'Notifications',
              avatarSemanticsLabel: 'Profile',
              onBellTap: () => bellTapped = true,
              onAvatarTap: () => avatarTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Ananya Krishnan'), findsOneWidget);
      expect(find.text('Class 10 · Kerala SCERT'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Notifications'));
      expect(bellTapped, isTrue);

      await tester.tap(find.bySemanticsLabel('Profile'));
      expect(avatarTapped, isTrue);
    });
  });
}
