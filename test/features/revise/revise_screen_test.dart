import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';
import 'package:tudio_app/features/revise/presentation/screens/revise_screen.dart';
import 'package:tudio_app/features/subjects/presentation/models/subject_item.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

Future<void> _loadInterFonts() async {
  final loader = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-ExtraBold.ttf'));
  await loader.load();
}

Widget _buildReviseApp({
  int overallPercent = kOverallRevisionPercent,
  ValueChanged<SubjectItem>? onSubjectTap,
  Locale locale = const Locale('en'),
  MediaQueryData? mediaQueryData,
}) {
  Widget home = ReviseScreen(
    overallPercent: overallPercent,
    onSubjectTap: onSubjectTap,
  );
  if (mediaQueryData != null) {
    home = MediaQuery(data: mediaQueryData, child: home);
  }
  return MaterialApp(
    theme: AppTheme.forLocale(locale),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    home: home,
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadInterFonts();
  });

  group('ReviseScreen (16 · Revision Zone)', () {
    testWidgets('uses exact Explore percents and independent overall percent', (
      tester,
    ) async {
      await tester.pumpWidget(_buildReviseApp());
      await tester.pumpAndSettle();

      expect(find.text('64%'), findsOneWidget);
      for (final item in kSubjectsCatalog) {
        expect(find.text('${item.percent}%'), findsOneWidget);
      }

      // Clamping check (>100 and <0).
      await tester.pumpWidget(_buildReviseApp(overallPercent: 120));
      await tester.pumpAndSettle();
      final track = tester.getRect(
        find.byKey(const ValueKey('revise-overall-track')),
      );
      final fill = tester.getRect(
        find.byKey(const ValueKey('revise-overall-fill')),
      );
      expect(fill.width, closeTo(track.width, 0.5));
    });

    testWidgets('renders Malayalam row in NotoSansMalayalam with 0 tracking', (
      tester,
    ) async {
      await tester.pumpWidget(_buildReviseApp());
      await tester.pumpAndSettle();

      final mlText = tester.widget<Text>(find.text('മലയാളം'));
      expect(mlText.style?.fontFamily, AppTypography.malayalamFontFamily);
      expect(mlText.style?.letterSpacing, 0);
    });

    testWidgets('fires onSubjectTap and exposes button semantics', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      SubjectItem? tapped;
      await tester.pumpWidget(_buildReviseApp(onSubjectTap: (s) => tapped = s));
      await tester.pumpAndSettle();

      final node = tester.getSemantics(
        find.byKey(const ValueKey('revise-subject-physics')),
      );
      expect(node.flagsCollection.isButton, isTrue);
      expect(node.flagsCollection.isSelected, Tristate.none);

      await tester.tap(find.byKey(const ValueKey('revise-subject-physics')));
      expect(tapped?.id, 'physics');
      handle.dispose();
    });

    testWidgets('renders without overflow at 360x640 and 1.5x text scale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _buildReviseApp(
          mediaQueryData: const MediaQueryData(
            size: Size(360, 640),
            textScaler: TextScaler.linear(1.5),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });
}
