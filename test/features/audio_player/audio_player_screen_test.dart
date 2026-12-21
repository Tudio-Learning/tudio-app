import 'dart:io';
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_primary_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';
import 'package:tudio_app/features/audio_player/data/chapter_audio_catalog.dart';
import 'package:tudio_app/features/audio_player/domain/entities/chapter_audio.dart';
import 'package:tudio_app/features/audio_player/presentation/controllers/playback_controller.dart';
import 'package:tudio_app/features/audio_player/presentation/screens/audio_player_screen.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

Future<void> _loadFonts() async {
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

  final malayalam = FontLoader(AppTypography.malayalamFontFamily);
  for (final path in const [
    'assets/fonts/NotoSansMalayalam-Regular.ttf',
    'assets/fonts/NotoSansMalayalam-Medium.ttf',
    'assets/fonts/NotoSansMalayalam-Bold.ttf',
  ]) {
    final bytes = File(path).readAsBytesSync();
    malayalam.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await malayalam.load();
}

Widget _buildPlayerApp({
  required ChapterAudio audio,
  PlaybackController? controller,
  String subjectName = 'Physics',
  MediaQueryData? mediaQueryData,
}) {
  Widget screen = AudioPlayerChapterScreen(
    audio: audio,
    subjectName: subjectName,
    playbackController: controller,
  );
  if (mediaQueryData != null) {
    screen = MediaQuery(data: mediaQueryData, child: screen);
  }
  return MaterialApp(
    theme: AppTheme.light,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    home: screen,
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
  });

  final physicsCh2 = findChapterAudio('physics', 2)!;

  group('formatAudioTime & TimerPlaybackController', () {
    test('formats mm:ss and h:mm:ss cleanly', () {
      expect(formatAudioTime(const Duration(seconds: 318)), '05:18');
      expect(formatAudioTime(const Duration(seconds: 765)), '12:45');
      expect(formatAudioTime(const Duration(seconds: 3661)), '1:01:01');
      expect(formatAudioTime(Duration.zero), '00:00');
    });

    test('advances by speed with fake clock and stops at duration', () {
      var now = DateTime(2026, 1, 1, 12);
      final controller = TimerPlaybackController(
        duration: const Duration(seconds: 10),
        clock: () => now,
      );
      addTearDown(controller.dispose);

      controller.play();
      now = now.add(const Duration(seconds: 2));
      controller.tickNow();
      expect(controller.state.position, const Duration(seconds: 2));
      expect(controller.state.isPlaying, isTrue);

      controller.setSpeed(2.0);
      now = now.add(const Duration(seconds: 2));
      controller.tickNow();
      expect(controller.state.position, const Duration(seconds: 6));

      now = now.add(const Duration(seconds: 10));
      controller.tickNow();
      expect(controller.state.position, const Duration(seconds: 10));
      expect(controller.state.isPlaying, isFalse);
    });

    test('cycles speeds in approved order', () {
      final controller = TimerPlaybackController(
        duration: const Duration(seconds: 60),
      );
      addTearDown(controller.dispose);

      expect(formatPlaybackSpeed(controller.state.speed), '1×');
      controller.cycleSpeed();
      expect(formatPlaybackSpeed(controller.state.speed), '1.25×');
      controller.cycleSpeed();
      expect(formatPlaybackSpeed(controller.state.speed), '1.5×');
      controller.cycleSpeed();
      expect(formatPlaybackSpeed(controller.state.speed), '2×');
      controller.cycleSpeed();
      expect(formatPlaybackSpeed(controller.state.speed), '0.75×');
    });
  });

  group('AudioPlayerChapterScreen', () {
    testWidgets('at 390x844 with 47/34 safe area matches Figma rects', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      final controller = TimerPlaybackController(
        duration: const Duration(seconds: 765),
        initialPosition: const Duration(seconds: 318),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _buildPlayerApp(audio: physicsCh2, controller: controller),
      );
      await tester.pumpAndSettle();

      const tolerance = 1.5;
      final rows = <String>['Element | Expected | Actual | Diff'];
      final mismatches = <String>[];

      void check(String label, double expected, double actual) {
        final diff = (actual - expected).abs();
        rows.add(
          '$label | ${expected.toStringAsFixed(1)} | '
          '${actual.toStringAsFixed(1)} | ${diff.toStringAsFixed(2)}',
        );
        if (diff > tolerance) {
          mismatches.add(
            '$label: expected ${expected.toStringAsFixed(1)}, '
            'actual ${actual.toStringAsFixed(1)} (diff ${diff.toStringAsFixed(2)})',
          );
        }
      }

      final backRect = tester.getRect(
        find.byKey(const ValueKey('audio-back-button')),
      );
      check('back.left', 18, backRect.left);
      check('back.top', 41, backRect.top);
      check('back.width', 44, backRect.width);
      check('back.height', 44, backRect.height);

      final badgeRect = tester.getRect(
        find.byKey(const ValueKey('audio-language-badge')),
      );
      check('badge.left', 256, badgeRect.left);
      check('badge.top', 47, badgeRect.top);
      check('badge.width', 114, badgeRect.width);
      check('badge.height', 30, badgeRect.height);

      final pillRect = tester.getRect(
        find.byKey(const ValueKey('audio-subject-pill')),
      );
      check('subjectPill.left', 119, pillRect.left);
      check('subjectPill.top', 379, pillRect.top);
      check('subjectPill.width', 152, pillRect.width);
      check('subjectPill.height', 29, pillRect.height);

      final titleRect = tester.getRect(
        find.byKey(const ValueKey('audio-title-box')),
      );
      check('title.left', 20, titleRect.left);
      check('title.top', 416, titleRect.top);
      check('title.width', 350, titleRect.width);
      check('title.height', 76, titleRect.height);

      final firstBarRect = tester.getRect(
        find.byKey(const ValueKey('audio-waveform-bar-0')),
      );
      final lastBarRect = tester.getRect(
        find.byKey(const ValueKey('audio-waveform-bar-56')),
      );
      check('waveform.firstBarLeft', 24, firstBarRect.left);
      check('waveform.lastBarRight', 363, lastBarRect.right);

      final speedRect = tester.getRect(
        find.byKey(const ValueKey('audio-speed-button')),
      );
      check('speed.left', 24, speedRect.left);
      check('speed.top', 623, speedRect.top);
      check('speed.width', 43, speedRect.width);
      check('speed.height', 38, speedRect.height);

      final prevRect = tester.getRect(
        find.byKey(const ValueKey('audio-prev-button')),
      );
      check('prev.left', 100, prevRect.left);
      check('prev.top', 620, prevRect.top);
      check('prev.width', 43, prevRect.width);
      check('prev.height', 43, prevRect.height);

      final playRect = tester.getRect(
        find.byKey(const ValueKey('audio-play-button')),
      );
      check('play.left', 164, playRect.left);
      check('play.top', 609, playRect.top);
      check('play.width', 62, playRect.width);
      check('play.height', 62, playRect.height);

      final nextRect = tester.getRect(
        find.byKey(const ValueKey('audio-next-button')),
      );
      check('next.left', 247, nextRect.left);
      check('next.top', 620, nextRect.top);
      check('next.width', 43, nextRect.width);
      check('next.height', 43, nextRect.height);

      final downloadRect = tester.getRect(
        find.byKey(const ValueKey('audio-download-button')),
      );
      check('download.left', 324, downloadRect.left);
      check('download.top', 620, downloadRect.top);
      check('download.width', 43, downloadRect.width);
      check('download.height', 43, downloadRect.height);

      final notesRect = tester.getRect(
        find.byKey(const ValueKey('audio-notes-card')),
      );
      check('notes.left', 20, notesRect.left);
      check('notes.top', 689, notesRect.top);
      check('notes.width', 350, notesRect.width);
      check('notes.height', 51, notesRect.height);

      final notesIconRect = tester.getRect(
        find.byKey(const ValueKey('audio-notes-icon-circle')),
      );
      check('notesIcon.left', 32, notesIconRect.left);
      check('notesIcon.top', 695, notesIconRect.top);
      check('notesIcon.width', 40, notesIconRect.width);
      check('notesIcon.height', 40, notesIconRect.height);

      final ctaRect = tester.getRect(
        find.byKey(const ValueKey('audio-mock-test-button')),
      );
      check('cta.left', 20, ctaRect.left);
      check('cta.top', 758, ctaRect.top);
      check('cta.width', 350, ctaRect.width);
      check('cta.height', 54, ctaRect.height);

      // ignore: avoid_print
      print(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));
    });

    testWidgets(
      'renders 57 waveform bars with 24 played at 318/765, styles, and semantics',
      (tester) async {
        final controller = TimerPlaybackController(
          duration: const Duration(seconds: 765),
          initialPosition: const Duration(seconds: 318),
        );
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          _buildPlayerApp(audio: physicsCh2, controller: controller),
        );
        await tester.pumpAndSettle();

        expect(
          find.byWidgetPredicate(
            (w) =>
                w.key is ValueKey<String> &&
                (w.key! as ValueKey<String>).value.startsWith(
                  'audio-waveform-bar-',
                ),
          ),
          findsNWidgets(57),
        );

        final bar23 = tester.widget<AnimatedContainer>(
          find.byKey(const ValueKey('audio-waveform-bar-23')),
        );
        final bar24 = tester.widget<AnimatedContainer>(
          find.byKey(const ValueKey('audio-waveform-bar-24')),
        );
        expect(
          (bar23.decoration! as BoxDecoration).color,
          AppColors.actionAccent,
        );
        expect(
          (bar24.decoration! as BoxDecoration).color,
          AppColors.borderStrong,
        );

        final title = tester.widget<Text>(
          find.byKey(const ValueKey('audio-title')),
        );
        expect(title.style?.fontSize, 36);
        expect(title.style?.fontWeight, FontWeight.w800);
        expect(title.style?.height, 38 / 36);
        expect(title.style?.letterSpacing, -1.66);

        final ctaSemantics = tester.getSemantics(find.byType(AppPrimaryButton));
        expect(ctaSemantics.flagsCollection.isEnabled, Tristate.isTrue);

        // Toggle play/pause swaps glyph.
        expect(find.byKey(const ValueKey('audio-play-icon')), findsOneWidget);
        await tester.ensureVisible(
          find.byKey(const ValueKey('audio-play-button')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('audio-play-button')));
        await tester.pump();
        expect(find.byKey(const ValueKey('audio-pause-icon')), findsOneWidget);
        controller.pause();
        await tester.pump();

        // Previous restarts when position > 3s.
        await tester.ensureVisible(
          find.byKey(const ValueKey('audio-prev-button')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('audio-prev-button')));
        await tester.pump();
        expect(controller.state.position, Duration.zero);
        expect(find.text('00:00'), findsOneWidget);
      },
    );

    testWidgets(
      'renders without overflow at 360x640 and 390x844 at 1.3x scale',
      (tester) async {
        for (final size in const [Size(360, 640), Size(390, 844)]) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(
            _buildPlayerApp(
              audio: physicsCh2,
              mediaQueryData: MediaQueryData(
                size: size,
                textScaler: const TextScaler.linear(1.3),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(
            find.byKey(const ValueKey('audio-mock-test-button')),
            findsOneWidget,
          );
        }
      },
    );
  });
}
