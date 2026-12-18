import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_icon_button.dart';
import 'package:tudio_app/design_system/components/app_screen_bar.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';

void main() {
  group('AppScreenBar', () {
    testWidgets('renders title, back button, and trailing when onBack set', (
      tester,
    ) async {
      var backPressed = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppScreenBar(
              title: 'Subject library',
              backSemanticsLabel: 'Go back',
              onBack: () => backPressed = true,
              trailing: const Icon(Icons.more_horiz),
            ),
          ),
        ),
      );

      expect(find.text('Subject library'), findsOneWidget);
      expect(find.byType(AppIconButton), findsOneWidget);
      expect(find.byIcon(Icons.more_horiz), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Go back'));
      expect(backPressed, isTrue);
    });

    testWidgets('hides back button when onBack is null', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: AppScreenBar(title: 'Home')),
        ),
      );

      expect(find.text('Home'), findsOneWidget);
      expect(find.byType(AppIconButton), findsNothing);
    });
    testWidgets('applies custom titleStyle when provided', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppScreenBar(
              title: 'Set up your profile',
              titleStyle: AppTypography.bodyStrong,
            ),
          ),
        ),
      );

      final text = tester.widget<Text>(find.text('Set up your profile'));
      expect(text.style?.fontSize, AppTypography.bodyStrong.fontSize);
      expect(text.style?.fontWeight, AppTypography.bodyStrong.fontWeight);
    });
  });
}
