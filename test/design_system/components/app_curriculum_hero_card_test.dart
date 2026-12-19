import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_curriculum_hero_card.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppCurriculumHeroCard', () {
    testWidgets('renders pill, title, subtitle, and artwork without clipping', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: SizedBox(
              width: 350,
              child: AppCurriculumHeroCard(
                pillKey: ValueKey('hero-pill'),
                pillLabel: 'YOUR CURRICULUM',
                title: 'Choose your\nlearning path',
                subtitle: 'Personalize your study experience.',
                artwork: SizedBox(
                  key: ValueKey('hero-art'),
                  width: 66,
                  height: 66,
                ),
              ),
            ),
          ),
        ),
      );

      expect(find.text('YOUR CURRICULUM'), findsOneWidget);
      expect(find.text('Choose your\nlearning path'), findsOneWidget);
      expect(find.text('Personalize your study experience.'), findsOneWidget);
      expect(find.byKey(const ValueKey('hero-pill')), findsOneWidget);
      expect(find.byKey(const ValueKey('hero-art')), findsOneWidget);

      final size = tester.getSize(find.byType(AppCurriculumHeroCard));
      expect(size.width, closeTo(350, 0.5));
      expect(size.height, greaterThanOrEqualTo(154));
    });
  });
}
