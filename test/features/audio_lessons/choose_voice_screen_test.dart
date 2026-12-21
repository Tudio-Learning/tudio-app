import 'dart:io';
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';
import 'package:tudio_app/features/audio_lessons/presentation/controllers/choose_voice_controller.dart';
import 'package:tudio_app/features/audio_lessons/presentation/screens/choose_voice_screen.dart';
import 'package:tudio_app/features/curriculum/domain/entities/catalog_entities.dart';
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

Widget _buildVoiceApp({
  Locale locale = const Locale('en'),
  ValueChanged<TeacherVoice>? onPreview,
  void Function(TeacherVoice voice, String languageCode)? onContinue,
  MediaQueryData? mediaQueryData,
}) {
  Widget screen = ChooseVoiceScreen(
    onPreview: onPreview,
    onContinue: onContinue,
  );
  if (mediaQueryData != null) {
    screen = MediaQuery(data: mediaQueryData, child: screen);
  }
  return ProviderScope(
    child: MaterialApp(
      theme: AppTheme.forLocale(locale),
      home: Localizations(
        locale: locale,
        delegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        child: screen,
      ),
    ),
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
  });

  group('formatVoiceDuration', () {
    test('formats durations as mm:ss and clamps negative values', () {
      expect(formatVoiceDuration(765), '12:45');
      expect(formatVoiceDuration(580), '09:40');
      expect(formatVoiceDuration(0), '00:00');
      expect(formatVoiceDuration(-5), '00:00');
    });
  });

  group('ChooseVoiceNotifier', () {
    test('defaults to Meera and ml, keeps canonical order and selection across language', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      var state = container.read(chooseVoiceProvider);
      expect(state.languageCode, 'ml');
      expect(state.selectedVoice.shortName, 'Meera');
      expect(state.otherVoices.map((v) => v.shortName).toList(), [
        'Arun',
        'Lakshmi',
        'Raghavan',
        'Divya',
      ]);

      final notifier = container.read(chooseVoiceProvider.notifier);
      notifier.selectVoice('voice-ml-raghavan');
      state = container.read(chooseVoiceProvider);
      expect(state.selectedVoice.shortName, 'Raghavan');
      expect(state.otherVoices.map((v) => v.shortName).toList(), [
        'Meera',
        'Arun',
        'Lakshmi',
        'Divya',
      ]);

      notifier.setLanguage('en');
      state = container.read(chooseVoiceProvider);
      expect(state.languageCode, 'en');
      expect(state.selectedVoice.shortName, 'Raghavan');
      expect(state.selectedVoice.languageCode, 'en');
    });
  });

  group('ChooseVoiceScreen', () {
    testWidgets('at 390x844 with 47/34 safe area matches Figma rects', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(_buildVoiceApp());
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
        find.byKey(const ValueKey('voice-back-button')),
      );
      check('back.left', 18, backRect.left);
      check('back.top', 41, backRect.top);
      check('back.width', 44, backRect.width);
      check('back.height', 44, backRect.height);

      final badgeRect = tester.getRect(
        find.byKey(const ValueKey('voice-chapter-badge')),
      );
      check('badge.left', 256, badgeRect.left);
      check('badge.top', 47, badgeRect.top);
      check('badge.width', 114, badgeRect.width);
      check('badge.height', 30, badgeRect.height);

      final headingRect = tester.getRect(
        find.byKey(const ValueKey('voice-heading')),
      );
      check('heading.left', 20, headingRect.left);
      check('heading.top', 131, headingRect.top);
      check('heading.width', 350, headingRect.width);
      check('heading.height', 86, headingRect.height);

      final chipMlRect = tester.getRect(
        find.byKey(const ValueKey('voice-chip-ml')),
      );
      check('chipMl.left', 20, chipMlRect.left);
      check('chipMl.top', 268, chipMlRect.top);
      check('chipMl.width', 116, chipMlRect.width);
      check('chipMl.height', 36, chipMlRect.height);

      final chipEnRect = tester.getRect(
        find.byKey(const ValueKey('voice-chip-en')),
      );
      check('chipEn.left', 145, chipEnRect.left);
      check('chipEn.top', 268, chipEnRect.top);
      check('chipEn.width', 98, chipEnRect.width);
      check('chipEn.height', 36, chipEnRect.height);

      final featuredRect = tester.getRect(
        find.byKey(const ValueKey('voice-featured-card')),
      );
      check('featured.left', 20, featuredRect.left);
      check('featured.top', 321, featuredRect.top);
      check('featured.width', 350, featuredRect.width);
      check('featured.height', 116, featuredRect.height);

      final headsetRect = tester.getRect(
        find.byKey(const ValueKey('voice-featured-headset')),
      );
      check(
        'headset.centerX',
        285.8,
        headsetRect.center.dx - featuredRect.left,
      );
      check('headset.centerY', 60.5, headsetRect.center.dy - featuredRect.top);

      final featuredPlayRect = tester.getRect(
        find.byKey(const ValueKey('voice-featured-play')),
      );
      check('featuredPlay.left', 35, featuredPlayRect.left);
      check('featuredPlay.top', 395, featuredPlayRect.top);
      check('featuredPlay.width', 89, featuredPlayRect.width);
      check('featuredPlay.height', 28, featuredPlayRect.height);

      const expectedRows = <(String, double)>[
        ('arun', 446),
        ('lakshmi', 516),
        ('raghavan', 586),
        ('divya', 656),
      ];
      for (final spec in expectedRows) {
        final rect = tester.getRect(
          find.byKey(ValueKey('voice-row-${spec.$1}')),
        );
        check('row.${spec.$1}.left', 20, rect.left);
        check('row.${spec.$1}.top', spec.$2, rect.top);
        check('row.${spec.$1}.width', 350, rect.width);
        check('row.${spec.$1}.height', 63, rect.height);
      }

      final continueRect = tester.getRect(
        find.byKey(const ValueKey('voice-continue-button')),
      );
      check('continue.left', 20, continueRect.left);
      check('continue.top', 752, continueRect.top);
      check('continue.width', 350, continueRect.width);
      check('continue.height', 54, continueRect.height);

      // ignore: avoid_print
      print(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));
    });

    testWidgets(
      'selects voice, preserves tints, switches language, fires preview & continue',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        TeacherVoice? previewed;
        TeacherVoice? continuedVoice;
        String? continuedLang;

        await tester.pumpWidget(
          _buildVoiceApp(
            onPreview: (v) => previewed = v,
            onContinue: (v, l) {
              continuedVoice = v;
              continuedLang = l;
            },
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Continue with Meera'), findsOneWidget);
        expect(find.text('Lakshmi Ma’am'), findsOneWidget);

        // Verify tint for Lakshmi stays violet.
        final lakshmiAvatar = tester.widget<Container>(
          find.byKey(const ValueKey('voice-avatar-lakshmi')),
        );
        expect(
          (lakshmiAvatar.decoration as BoxDecoration).color,
          AppColors.subjectChemistry,
        );

        // Preview does not change selection.
        await tester.tap(find.byKey(const ValueKey('voice-play-arun')));
        await tester.pump();
        expect(previewed?.shortName, 'Arun');
        expect(find.text('Continue with Meera'), findsOneWidget);

        // Selecting Prof. Raghavan uses explicit shortName "Raghavan" (never "Prof.").
        await tester.ensureVisible(
          find.byKey(const ValueKey('voice-row-raghavan')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('voice-row-raghavan')));
        await tester.pumpAndSettle();
        expect(find.text('Continue with Raghavan'), findsOneWidget);
        expect(find.byKey(const ValueKey('voice-row-meera')), findsOneWidget);

        // Switch language to English and confirm semantics.
        await tester.tap(find.byKey(const ValueKey('voice-chip-en')));
        await tester.pumpAndSettle();
        final enSemantics = tester.getSemantics(
          find.byKey(const ValueKey('voice-chip-en')),
        );
        expect(enSemantics.flagsCollection.isSelected, Tristate.isTrue);
        expect(enSemantics.flagsCollection.isButton, isTrue);

        await tester.tap(find.byKey(const ValueKey('voice-continue-button')));
        await tester.pump();
        expect(continuedVoice?.shortName, 'Raghavan');
        expect(continuedLang, 'en');
      },
    );

    testWidgets(
      'renders cleanly in ml locale with 0 letterSpacing and no overflow on small windows',
      (tester) async {
        for (final size in const [Size(360, 640), Size(390, 500)]) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(
            _buildVoiceApp(
              locale: const Locale('ml'),
              mediaQueryData: MediaQueryData(
                size: size,
                textScaler: const TextScaler.linear(1.5),
              ),
            ),
          );
          await tester.pumpAndSettle();

          final heading = tester.widget<Text>(
            find.byKey(const ValueKey('voice-heading')),
          );
          expect(heading.style?.letterSpacing, 0);
          expect(tester.takeException(), isNull);
        }
      },
    );
  });
}
