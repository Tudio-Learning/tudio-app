import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_voice_card.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppVoiceCard', () {
    testWidgets('featured variant renders artwork, texts, and fires onPlay', (
      tester,
    ) async {
      var played = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppVoiceCard(
              variant: AppVoiceCardVariant.featured,
              title: 'Meera Teacher',
              metaLabel: 'Malayalam · Calm pace',
              playLabel: 'Play',
              artwork: const Icon(Icons.headphones),
              onPlay: () => played = true,
            ),
          ),
        ),
      );

      expect(find.text('Meera Teacher'), findsOneWidget);
      expect(find.text('Malayalam · Calm pace'), findsOneWidget);
      expect(find.text('Play'), findsOneWidget);
      expect(find.byIcon(Icons.headphones), findsOneWidget);

      await tester.tap(find.text('Play'));
      expect(played, isTrue);
    });

    testWidgets('compact variant renders surfaceCard and fires onPlay', (
      tester,
    ) async {
      var played = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppVoiceCard(
              variant: AppVoiceCardVariant.compact,
              title: 'Arjun Sir',
              metaLabel: 'English · Crisp pace',
              playLabel: 'Preview',
              artwork: const Icon(Icons.mic),
              onPlay: () => played = true,
            ),
          ),
        ),
      );

      expect(find.text('Arjun Sir'), findsOneWidget);
      expect(find.text('English · Crisp pace'), findsOneWidget);
      expect(find.text('Preview'), findsOneWidget);
      expect(find.byIcon(Icons.mic), findsOneWidget);

      final containers = tester
          .widgetList<Container>(find.byType(Container))
          .toList();
      expect(
        (containers.first.decoration as BoxDecoration).color,
        AppColors.surfaceCard,
      );

      await tester.tap(find.text('Preview'));
      expect(played, isTrue);
    });
  });
}
