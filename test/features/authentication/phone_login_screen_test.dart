import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/design_system/components/app_phone_field.dart';
import 'package:tudio_app/design_system/components/app_primary_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/color_palette.dart';
import 'package:tudio_app/features/authentication/domain/entities/auth_entities.dart';
import 'package:tudio_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:tudio_app/features/authentication/presentation/controllers/auth_controller.dart';
import 'package:tudio_app/features/authentication/presentation/screens/phone_login_screen.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _EmptyManifestAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    if (key == 'AssetManifest.bin') {
      return const StandardMessageCodec().encodeMessage(
        <String, List<Object>>{},
      )!;
    }
    throw FlutterError('Unable to load asset: $key');
  }
}

Widget _buildLoginApp({
  Locale locale = const Locale('en'),
  bool useEmptyAssetManifest = false,
  AuthRepository? repository,
  MediaQueryData? mediaQueryData,
}) {
  final overrides = [
    if (repository != null)
      authRepositoryProvider.overrideWithValue(repository),
  ];

  final router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) {
          Widget screen = const PhoneLoginScreen();
          if (mediaQueryData != null) {
            screen = MediaQuery(data: mediaQueryData, child: screen);
          }
          return Localizations(
            locale: locale,
            delegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            child: screen,
          );
        },
      ),
      GoRoute(
        path: '/otp-verification',
        builder: (context, state) =>
            const Scaffold(body: SizedBox(key: ValueKey('otp-route'))),
      ),
    ],
  );

  Widget app = ProviderScope(
    overrides: overrides,
    child: MaterialApp.router(
      theme: AppTheme.forLocale(locale),
      routerConfig: router,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
    ),
  );

  if (useEmptyAssetManifest) {
    app = DefaultAssetBundle(bundle: _EmptyManifestAssetBundle(), child: app);
  }

  return app;
}

Future<void> _loadInterFonts() async {
  final loader = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-ExtraBold.ttf'));
  await loader.load();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadInterFonts();
  });

  const heroKey = ValueKey('login-hero');
  const heroFallbackKey = ValueKey('login-hero-fallback');
  const countryCodeKey = ValueKey('login-country-code');

  group('PhoneLoginScreen', () {
    testWidgets('renders localized strings in en and ml and assets', (
      tester,
    ) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await tester.pumpWidget(_buildLoginApp(locale: locale));
        await tester.pump();
        await tester.pump();

        expect(find.text('Tudio'), findsOneWidget);
        expect(find.text('KERALA SCERT'), findsOneWidget);
        expect(find.text('Mobile number'), findsOneWidget);
        expect(
          find.text('I’ll send a verification code to this number.'),
          findsOneWidget,
        );
        expect(find.text('Continue'), findsOneWidget);
        expect(
          find.text(
            'By continuing, you agree to the Terms of Service and Privacy Policy.',
          ),
          findsOneWidget,
        );
        expect(find.byKey(heroKey), findsOneWidget);
        expect(find.byKey(countryCodeKey), findsOneWidget);
        expect(find.text('IN +91'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(AppPhoneField),
            matching: find.byType(Image),
          ),
          findsNothing,
        );
        expect(find.byKey(heroFallbackKey), findsNothing);
      }
    });

    testWidgets('shows fallbacks when asset manifest is empty', (tester) async {
      await tester.pumpWidget(_buildLoginApp(useEmptyAssetManifest: true));
      await tester.pumpAndSettle();

      expect(find.byKey(heroFallbackKey), findsOneWidget);
    });

    testWidgets(
      'disables Continue for invalid number, enables and submits for valid',
      (tester) async {
        final repo = _MockAuthRepository();
        when(() => repo.requestOtp(phoneNumber: '+919847012345')).thenAnswer(
          (_) async => ApiSuccess(
            OtpChallenge(
              challengeId: 'c1',
              normalizedPhone: '+919847012345',
              expiresAtUtc: DateTime.utc(2027),
              resendAvailableAtUtc: DateTime.utc(2027),
              attemptsRemaining: 3,
              purpose: 'login',
            ),
          ),
        );

        await tester.pumpWidget(_buildLoginApp(repository: repo));
        await tester.pump();
        await tester.pump();

        // Initially disabled.
        var buttonSemantics = tester.getSemantics(
          find.byType(AppPrimaryButton),
        );
        expect(buttonSemantics.flagsCollection.isButton, isTrue);
        expect(buttonSemantics.flagsCollection.isEnabled, Tristate.isFalse);

        // Invalid number keeps Continue disabled.
        await tester.enterText(find.byType(TextFormField), '12345');
        await tester.pump();
        buttonSemantics = tester.getSemantics(find.byType(AppPrimaryButton));
        expect(buttonSemantics.flagsCollection.isEnabled, Tristate.isFalse);

        // Valid 10-digit number enables Continue and triggers requestOtp.
        await tester.enterText(find.byType(TextFormField), '9847012345');
        await tester.pump();
        buttonSemantics = tester.getSemantics(find.byType(AppPrimaryButton));
        expect(buttonSemantics.flagsCollection.isEnabled, Tristate.isTrue);

        expect(
          find.bySemanticsLabel('Country code, India, +91'),
          findsOneWidget,
        );
        expect(find.bySemanticsLabel('Mobile number input'), findsOneWidget);

        await tester.ensureVisible(find.byType(AppPrimaryButton));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(AppPrimaryButton));
        await tester.pump();
        verify(() => repo.requestOtp(phoneNumber: '+919847012345')).called(1);
      },
    );

    testWidgets('shows error text when controller sets errorMessage', (
      tester,
    ) async {
      await tester.pumpWidget(_buildLoginApp());
      await tester.pump();
      await tester.pump();

      final container = ProviderScope.containerOf(
        tester.element(find.byType(PhoneLoginScreen)),
      );
      await container.read(authControllerProvider.notifier).requestOtp('123');
      await tester.pump();

      expect(
        find.text('Enter a valid 10-digit mobile number.'),
        findsOneWidget,
      );
    });

    testWidgets('renders without overflow with keyboard open and 1.5x scale', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildLoginApp(
          mediaQueryData: const MediaQueryData(
            size: Size(360, 640),
            viewInsets: EdgeInsets.only(bottom: 300),
            textScaler: TextScaler.linear(1.5),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      expect(find.byType(TextFormField), findsOneWidget);
      expect(find.byType(AppPrimaryButton), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'at 390x844 anchors Continue ~14px below card and terms below button',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildLoginApp());
        await tester.pump();
        await tester.pump();

        final cardRect = tester.getRect(
          find.byKey(const ValueKey('login-phone-card')),
        );
        final buttonRect = tester.getRect(
          find.byKey(const ValueKey('login-continue-button')),
        );
        final termsRect = tester.getRect(
          find.byKey(const ValueKey('login-terms-text')),
        );

        expect(buttonRect.top - cardRect.bottom, closeTo(14.0, 1.0));
        expect(termsRect.top, greaterThan(buttonRect.bottom));
      },
    );

    testWidgets('renders without overflow on compact 390x500 window', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 500);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(_buildLoginApp());
      await tester.pump();
      await tester.pump();

      expect(find.byKey(const ValueKey('login-phone-card')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('login-continue-button')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    test('buildLoginBackgroundGradient converts 202.14deg for 412x626 box', () {
      final gradient = buildLoginBackgroundGradient(const Size(412, 626));
      final begin = gradient.begin as Alignment;
      final end = gradient.end as Alignment;

      expect(begin.x, closeTo(0.6725, 0.002));
      expect(begin.y, closeTo(-1.0878, 0.002));
      expect(end.x, closeTo(-0.6725, 0.002));
      expect(end.y, closeTo(1.0878, 0.002));
      expect(gradient.stops, const [0.2964, 0.4481, 0.8794]);
      expect(gradient.colors, const [
        ColorPalette.loginBgTop,
        ColorPalette.loginBgMid,
        ColorPalette.loginBgBottom,
      ]);
      expect(gradient.tileMode, TileMode.clamp);
    });

    testWidgets('at 390x844 with 47/34 safe area matches Figma rects', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(_buildLoginApp());
      await tester.pumpAndSettle();

      final pillRect = tester.getRect(
        find.byKey(const ValueKey('login-brand-pill')),
      );
      final boardRect = tester.getRect(
        find.byKey(const ValueKey('login-board-label')),
      );
      final heroRect = tester.getRect(find.byKey(const ValueKey('login-hero')));
      final cardRect = tester.getRect(
        find.byKey(const ValueKey('login-phone-card')),
      );
      final buttonRect = tester.getRect(
        find.byKey(const ValueKey('login-continue-button')),
      );
      final termsRect = tester.getRect(
        find.byKey(const ValueKey('login-terms-text')),
      );

      expect(pillRect.left, closeTo(31, 1.5));
      expect(pillRect.top, closeTo(67, 1.5));
      expect(pillRect.width, closeTo(82, 1.5));
      expect(pillRect.height, closeTo(30, 1.5));

      expect(boardRect.right, closeTo(355, 1.5));
      expect(boardRect.top, closeTo(75, 1.5));

      expect(heroRect.left, closeTo(27, 1.5));
      expect(heroRect.top, closeTo(132, 1.5));
      expect(heroRect.right, closeTo(363, 1.5));
      expect(heroRect.bottom, closeTo(445, 1.5));

      expect(cardRect.left, closeTo(0, 1.5));
      expect(cardRect.top, closeTo(513, 1.5));
      expect(cardRect.height, closeTo(176, 1.5));
      expect(cardRect.width, closeTo(390, 1.5));

      expect(buttonRect.top, closeTo(703, 1.5));
      expect(buttonRect.left, closeTo(20, 1.5));
      expect(buttonRect.width, closeTo(350, 1.5));
      expect(buttonRect.height, closeTo(54, 1.5));

      expect(termsRect.top, closeTo(776, 1.5));
      expect(termsRect.left, closeTo(43, 1.5));
      expect(termsRect.width, closeTo(304, 1.5));
    });
  });
}
