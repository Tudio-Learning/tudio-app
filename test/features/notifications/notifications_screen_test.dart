import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_empty_inbox.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';
import 'package:tudio_app/features/notifications/presentation/controllers/notifications_controller.dart';
import 'package:tudio_app/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

class _EmptyNotificationsNotifier extends NotificationsNotifier {
  @override
  List<NotificationItem> build() => const [];
}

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

Widget _buildNotificationsApp({
  Locale locale = const Locale('en'),
  bool empty = false,
  ValueChanged<NotificationItem>? onNotificationTap,
  MediaQueryData? mediaQueryData,
}) {
  Widget screen = NotificationsScreen(onNotificationTap: onNotificationTap);
  if (mediaQueryData != null) {
    screen = MediaQuery(data: mediaQueryData, child: screen);
  }
  return ProviderScope(
    overrides: [
      if (empty)
        notificationsProvider.overrideWith(_EmptyNotificationsNotifier.new),
    ],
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

  group('NotificationsScreen', () {
    testWidgets('at 390x844 matches exact heading rect and displayHero style', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(_buildNotificationsApp());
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
        find.byKey(const ValueKey('notif-back-button')),
      );
      check('back.left', 18, backRect.left);
      check('back.top', 41, backRect.top);
      check('back.width', 44, backRect.width);
      check('back.height', 44, backRect.height);

      final headingRect = tester.getRect(
        find.byKey(const ValueKey('notif-heading')),
      );
      check('heading.left', 20, headingRect.left);
      check('heading.top', 106, headingRect.top);
      check('heading.width', 350, headingRect.width);
      check('heading.height', 42, headingRect.height);

      for (final id in const [
        'notif-1',
        'notif-2',
        'notif-3',
        'notif-4',
        'notif-5',
        'notif-6',
      ]) {
        final rect = tester.getRect(find.byKey(ValueKey('notif-card-$id')));
        check('$id.left', 20, rect.left);
        check('$id.width', 350, rect.width);
      }

      // ignore: avoid_print
      print(rows.join('\n'));
      expect(mismatches, isEmpty, reason: mismatches.join('\n'));

      final heading = tester.widget<Text>(
        find.byKey(const ValueKey('notif-heading')),
      );
      expect(heading.style, AppTypography.displayHero);
    });

    testWidgets(
      'handles unread dots, tints, badge 3 -> 2 -> 0, tap callback, and semantics',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        NotificationItem? tapped;
        await tester.pumpWidget(
          _buildNotificationsApp(onNotificationTap: (item) => tapped = item),
        );
        await tester.pumpAndSettle();

        expect(find.text('3 NEW'), findsOneWidget);
        expect(find.byKey(const ValueKey('notif-dot-notif-1')), findsOneWidget);
        expect(find.byKey(const ValueKey('notif-dot-notif-2')), findsOneWidget);
        expect(find.byKey(const ValueKey('notif-dot-notif-3')), findsNothing);
        expect(find.byKey(const ValueKey('notif-dot-notif-4')), findsNothing);
        expect(find.byKey(const ValueKey('notif-dot-notif-5')), findsOneWidget);
        expect(find.byKey(const ValueKey('notif-dot-notif-6')), findsNothing);

        final card1Material = tester.widget<Material>(
          find.byKey(const ValueKey('notif-card-notif-1')),
        );
        final card3Material = tester.widget<Material>(
          find.byKey(const ValueKey('notif-card-notif-3')),
        );
        expect(card1Material.color, AppColors.actionSubtle);
        expect(card3Material.color, AppColors.surfaceCard);

        final card1Semantics = tester.getSemantics(
          find.byKey(const ValueKey('notif-card-notif-1')),
        );
        expect(card1Semantics.flagsCollection.isButton, isTrue);
        expect(card1Semantics.label, contains('Unread'));
        expect(card1Semantics.label, contains('New Physics audio'));

        await tester.tap(find.byKey(const ValueKey('notif-card-notif-1')));
        await tester.pumpAndSettle();
        expect(tapped?.id, 'notif-1');
        expect(find.text('2 NEW'), findsOneWidget);
        expect(find.byKey(const ValueKey('notif-dot-notif-1')), findsNothing);

        await tester.tap(find.byKey(const ValueKey('notif-mark-all-button')));
        await tester.pumpAndSettle();
        expect(find.text('0 NEW'), findsOneWidget);
        expect(find.byKey(const ValueKey('notif-dot-notif-2')), findsNothing);
        expect(find.byKey(const ValueKey('notif-dot-notif-5')), findsNothing);
      },
    );

    testWidgets('shows AppEmptyInbox when list is empty', (tester) async {
      await tester.pumpWidget(_buildNotificationsApp(empty: true));
      await tester.pumpAndSettle();

      expect(find.byType(AppEmptyInbox), findsOneWidget);
      expect(find.text('0 NEW'), findsOneWidget);
    });

    testWidgets(
      'renders without overflow at 360x640, 1.5x text scale, and ml locale',
      (tester) async {
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          _buildNotificationsApp(
            locale: const Locale('ml'),
            mediaQueryData: const MediaQueryData(
              size: Size(360, 640),
              textScaler: TextScaler.linear(1.5),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final heading = tester.widget<Text>(
          find.byKey(const ValueKey('notif-heading')),
        );
        expect(heading.style?.letterSpacing, 0);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
