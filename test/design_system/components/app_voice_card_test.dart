import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_voice_card.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';

Future<void> _loadInterFonts() async {
  final inter = FontLoader(AppTypography.interFontFamily);
  for (final path in const [
    'assets/fonts/Inter-Medium.ttf',
    'assets/fonts/Inter-SemiBold.ttf',
    'assets/fonts/Inter-Bold.ttf',
    'assets/fonts/Inter-ExtraBold.ttf',
  ]) {
    final bytes = File(path).readAsBytesSync();
    inter.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await inter.load();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadInterFonts();
  });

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

    testWidgets(
      'featured exact Figma layout positions play pill and headset center',
      (tester) async {
        const headsetSize = 221 / 3;
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(
              body: SizedBox(
                width: 350,
                child: AppVoiceCard(
                  variant: AppVoiceCardVariant.featured,
                  useExactFigmaLayout: true,
                  wrapArtworkInChip: false,
                  cardKey: const ValueKey('featured-card'),
                  playKey: const ValueKey('featured-play'),
                  artworkKey: const ValueKey('featured-artwork'),
                  borderRadius: const BorderRadius.all(Radius.circular(24)),
                  title: 'Meera Teacher',
                  metaLabel: '12:45 · Clear & calm',
                  playLabel: 'Play',
                  playLabelStyle: AppTypography.labelDefault,
                  artworkLeft: 249.11,
                  artworkTop: 24,
                  artwork: Image.asset(
                    'assets/illustrations/voice_headset.png',
                    width: headsetSize,
                    height: headsetSize,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(
                          key: ValueKey('voice-headset-fallback'),
                          width: headsetSize,
                          height: headsetSize,
                        ),
                  ),
                  onPlay: () {},
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final cardRect = tester.getRect(
          find.byKey(const ValueKey('featured-card')),
        );
        final playRect = tester.getRect(
          find.byKey(const ValueKey('featured-play')),
        );
        final artRect = tester.getRect(
          find.byKey(const ValueKey('featured-artwork')),
        );

        expect(cardRect.size.width, closeTo(350, 1.5));
        expect(cardRect.size.height, closeTo(116, 1.5));
        expect(playRect.left - cardRect.left, closeTo(15, 1.5));
        expect(playRect.top - cardRect.top, closeTo(74, 1.5));
        expect(playRect.width, closeTo(89, 1.5));
        expect(playRect.height, closeTo(28, 1.5));

        final artCenterX = artRect.center.dx - cardRect.left;
        final artCenterY = artRect.center.dy - cardRect.top;
        expect(artCenterX, closeTo(285.8, 1.5));
        expect(artCenterY, closeTo(60.5, 1.5));
        expect(
          find.byKey(const ValueKey('voice-headset-fallback')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'compact exact Figma layout positions avatar, play pill, and fires tap/play',
      (tester) async {
        var rowTapped = false;
        var played = false;

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(
              body: SizedBox(
                width: 350,
                child: AppVoiceCard(
                  variant: AppVoiceCardVariant.compact,
                  useExactFigmaLayout: true,
                  cardKey: const ValueKey('compact-card'),
                  avatarKey: const ValueKey('compact-avatar'),
                  playKey: const ValueKey('compact-play'),
                  avatarColor: AppColors.subjectChemistry,
                  borderRadius: const BorderRadius.all(Radius.circular(18)),
                  title: 'Lakshmi Ma’am',
                  metaLabel: '13:20 · Exam focus',
                  playLabel: 'Play',
                  playLabelStyle: AppTypography.labelDefault,
                  artwork: const Icon(Icons.headphones_outlined, size: 20),
                  onTap: () => rowTapped = true,
                  onPlay: () => played = true,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final cardRect = tester.getRect(
          find.byKey(const ValueKey('compact-card')),
        );
        final avatarRect = tester.getRect(
          find.byKey(const ValueKey('compact-avatar')),
        );
        final playRect = tester.getRect(
          find.byKey(const ValueKey('compact-play')),
        );

        expect(cardRect.width, closeTo(350, 1.5));
        expect(cardRect.height, closeTo(63, 1.5));
        expect(avatarRect.left - cardRect.left, closeTo(12, 1.5));
        expect(avatarRect.top - cardRect.top, closeTo(14, 1.5));
        expect(avatarRect.width, closeTo(40, 1.5));
        expect(avatarRect.height, closeTo(40, 1.5));
        expect(playRect.left - cardRect.left, closeTo(260, 1.5));
        expect(playRect.top - cardRect.top, closeTo(23, 1.5));
        expect(playRect.width, closeTo(78, 1.5));
        expect(playRect.height, closeTo(26, 1.5));

        final avatar = tester.widget<Container>(
          find.byKey(const ValueKey('compact-avatar')),
        );
        expect(
          (avatar.decoration as BoxDecoration).color,
          AppColors.subjectChemistry,
        );

        await tester.tap(find.byKey(const ValueKey('compact-play')));
        expect(played, isTrue);

        await tester.tap(find.text('Lakshmi Ma’am'));
        expect(rowTapped, isTrue);
      },
    );
  });
}
