import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_daily_gk_hero_card.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppDailyGkHeroCard', () {
    testWidgets('renders pill, title, subtitle, button, artwork, and taps', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SizedBox(
              width: 350,
              child: AppDailyGkHeroCard(
                pillKey: const ValueKey('hero-pill'),
                actionKey: const ValueKey('hero-action'),
                pillLabel: 'YOUR STUDY SPACE',
                title: 'Hi, Student!',
                subtitle: 'Ready to learn something new today?',
                actionLabel: 'Daily GK challenge',
                artwork: const SizedBox(
                  key: ValueKey('hero-earth'),
                  width: 150,
                  height: 151,
                ),
                onActionPressed: () => tapped = true,
              ),
            ),
          ),
        ),
      );

      expect(find.text('YOUR STUDY SPACE'), findsOneWidget);
      expect(find.text('Hi, Student!'), findsOneWidget);
      expect(find.text('Ready to learn something new today?'), findsOneWidget);
      expect(find.text('Daily GK challenge'), findsOneWidget);
      expect(find.byKey(const ValueKey('hero-earth')), findsOneWidget);

      final size = tester.getSize(find.byType(AppDailyGkHeroCard));
      expect(size.width, closeTo(350, 0.5));
      expect(size.height, greaterThanOrEqualTo(183));

      await tester.tap(find.byKey(const ValueKey('hero-action')));
      expect(tapped, isTrue);
    });
  });
}
