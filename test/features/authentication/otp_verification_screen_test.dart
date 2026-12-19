import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/app/router/route_names.dart';
import 'package:tudio_app/core/errors/app_exception.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/core/storage/secure_storage.dart';
import 'package:tudio_app/design_system/components/app_otp_field.dart';
import 'package:tudio_app/design_system/components/app_primary_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/features/authentication/domain/entities/auth_entities.dart';
import 'package:tudio_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:tudio_app/features/authentication/presentation/controllers/auth_controller.dart';
import 'package:tudio_app/features/authentication/presentation/screens/otp_verification_screen.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _FakeSecureStorage implements SecureStorageService {
  final Map<String, String> _store = <String, String>{};

  @override
  Future<String?> read(String key) async => _store[key];

  @override
  Future<void> write(String key, String value) async {
    _store[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _store.remove(key);
  }

  @override
  Future<void> deleteAll() async {
    _store.clear();
  }
}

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

OtpChallenge _sampleChallenge() {
  return OtpChallenge(
    challengeId: 'challenge-1',
    normalizedPhone: '+919847012345',
    expiresAtUtc: DateTime.utc(2027),
    resendAvailableAtUtc: DateTime.utc(2027),
    attemptsRemaining: 3,
    purpose: 'login',
  );
}

Widget _buildOtpApp({
  Locale locale = const Locale('en'),
  bool useEmptyAssetManifest = false,
  AuthRepository? repository,
  MediaQueryData? mediaQueryData,
}) {
  final overrides = [
    if (repository != null)
      authRepositoryProvider.overrideWithValue(repository),
    secureStorageProvider.overrideWithValue(_FakeSecureStorage()),
  ];

  final router = GoRouter(
    initialLocation: RoutePaths.otpVerification,
    routes: [
      GoRoute(
        path: RoutePaths.login,
        builder: (context, state) =>
            const Scaffold(body: SizedBox(key: ValueKey('login-route'))),
      ),
      GoRoute(
        path: RoutePaths.otpVerification,
        builder: (context, state) {
          Widget screen = const OtpVerificationScreen();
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
        path: RoutePaths.onboardingGender,
        builder: (context, state) =>
            const Scaffold(body: SizedBox(key: ValueKey('onboarding-route'))),
      ),
      GoRoute(
        path: RoutePaths.home,
        builder: (context, state) =>
            const Scaffold(body: SizedBox(key: ValueKey('home-route'))),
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

Future<void> _seedPendingChallenge(WidgetTester tester, _MockAuthRepository r) {
  when(() => r.requestOtp(phoneNumber: '+919847012345'))
      .thenAnswer((_) async => ApiSuccess(_sampleChallenge()));
  final container = ProviderScope.containerOf(
    tester.element(find.byType(OtpVerificationScreen)),
  );
  return container
      .read(authControllerProvider.notifier)
      .requestOtp('9847012345');
}

void main() {
  group('formatIndianPhoneForDisplay', () {
    test('formats +91 10-digit E.164 numbers with spaces', () {
      expect(formatIndianPhoneForDisplay('+919847012345'), '+91 98470 12345');
      expect(formatIndianPhoneForDisplay(' +919847012345 '), '+91 98470 12345');
    });

    test('returns unformatted input when pattern does not match', () {
      expect(formatIndianPhoneForDisplay('12345'), '12345');
      expect(formatIndianPhoneForDisplay('+15551234567'), '+15551234567');
      expect(formatIndianPhoneForDisplay(''), '');
    });
  });

  group('OtpVerificationScreen', () {
    const illustrationKey = ValueKey('otp-illustration');
    const illustrationFallbackKey = ValueKey('otp-illustration-fallback');

    testWidgets('renders localized strings in en and ml and illustration', (
      tester,
    ) async {
      final repo = _MockAuthRepository();

      for (final locale in AppLocalizations.supportedLocales) {
        await tester.pumpWidget(_buildOtpApp(locale: locale, repository: repo));
        await tester.pump();
        await tester.pump();
        await _seedPendingChallenge(tester, repo);
        await tester.pump();

        expect(find.text('Verification'), findsOneWidget);
        expect(find.text('Verify your number'), findsOneWidget);
        expect(
          find.text('Enter the 6-digit code sent to\n+91 98470 12345.'),
          findsOneWidget,
        );
        expect(find.text('Resend OTP'), findsOneWidget);
        expect(find.text('Change number'), findsOneWidget);
        expect(find.text('Verify'), findsOneWidget);
        expect(find.byKey(illustrationKey), findsOneWidget);
        expect(find.byKey(illustrationFallbackKey), findsNothing);
        expect(find.bySemanticsLabel('Back'), findsOneWidget);
        expect(
          find.bySemanticsLabel('6-digit verification code'),
          findsOneWidget,
        );
      }
    });

    testWidgets('shows illustration fallback when asset manifest is empty', (
      tester,
    ) async {
      await tester.pumpWidget(_buildOtpApp(useEmptyAssetManifest: true));
      await tester.pumpAndSettle();

      expect(find.byKey(illustrationFallbackKey), findsOneWidget);
    });

    testWidgets(
      'Verify disabled until 6 digits, submits and navigates to onboarding',
      (tester) async {
        final repo = _MockAuthRepository();
        when(
          () => repo.verifyOtp(
            challengeId: 'challenge-1',
            phoneNumber: '+919847012345',
            otp: '482916',
          ),
        ).thenAnswer(
          (_) async => const ApiSuccess(
            AuthSessionTokens(
              accessToken: 'access-1',
              refreshToken: 'refresh-1',
              accountId: 'acc-1',
              onboardingCompleted: false,
            ),
          ),
        );

        await tester.pumpWidget(_buildOtpApp(repository: repo));
        await tester.pump();
        await tester.pump();
        await _seedPendingChallenge(tester, repo);
        await tester.pump();

        var verifySemantics = tester.getSemantics(
          find.byType(AppPrimaryButton),
        );
        expect(verifySemantics.flagsCollection.isButton, isTrue);
        expect(verifySemantics.flagsCollection.isEnabled, Tristate.isFalse);

        await tester.enterText(find.byType(TextField), '48291');
        await tester.pump();
        verifySemantics = tester.getSemantics(find.byType(AppPrimaryButton));
        expect(verifySemantics.flagsCollection.isEnabled, Tristate.isFalse);

        await tester.enterText(find.byType(TextField), '482916');
        await tester.pump();
        verifySemantics = tester.getSemantics(find.byType(AppPrimaryButton));
        expect(verifySemantics.flagsCollection.isEnabled, Tristate.isTrue);

        await tester.ensureVisible(find.byType(AppPrimaryButton));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(AppPrimaryButton));
        await tester.pumpAndSettle();

        verify(
          () => repo.verifyOtp(
            challengeId: 'challenge-1',
            phoneNumber: '+919847012345',
            otp: '482916',
          ),
        ).called(1);
        expect(find.byKey(const ValueKey('onboarding-route')), findsOneWidget);
      },
    );

    testWidgets('shows error message when verification fails', (tester) async {
      final repo = _MockAuthRepository();
      when(
        () => repo.verifyOtp(
          challengeId: 'challenge-1',
          phoneNumber: '+919847012345',
          otp: '000000',
        ),
      ).thenAnswer(
        (_) async => const ApiFailure(
          ValidationException(
            code: 'invalid_otp',
            userMessage: 'Incorrect OTP code.',
          ),
        ),
      );

      await tester.pumpWidget(_buildOtpApp(repository: repo));
      await tester.pump();
      await tester.pump();
      await _seedPendingChallenge(tester, repo);
      await tester.pump();

      await tester.enterText(find.byType(TextField), '000000');
      await tester.pump();
      await tester.ensureVisible(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pump();

      expect(find.text('Incorrect OTP code.'), findsOneWidget);
      expect(find.byType(AppOtpField), findsOneWidget);
    });

    testWidgets(
      'Resend OTP calls requestOtp; Change number and Back go login',
      (tester) async {
        final repo = _MockAuthRepository();
        await tester.pumpWidget(_buildOtpApp(repository: repo));
        await tester.pump();
        await tester.pump();
        await _seedPendingChallenge(tester, repo);
        await tester.pump();

        await tester.ensureVisible(
          find.byKey(const ValueKey('otp-resend-button')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('otp-resend-button')));
        await tester.pump();

        verify(() => repo.requestOtp(phoneNumber: '+919847012345')).called(2);

        await tester.tap(
          find.byKey(const ValueKey('otp-change-number-button')),
        );
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('login-route')), findsOneWidget);

        await tester.pumpWidget(_buildOtpApp(repository: repo));
        await tester.pump();
        await tester.pump();
        await tester.tap(find.byKey(const ValueKey('otp-back-button')));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('login-route')), findsOneWidget);
      },
    );

    testWidgets('renders without overflow at 360x640 with keyboard and 1.5x', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildOtpApp(
          mediaQueryData: const MediaQueryData(
            size: Size(360, 640),
            viewInsets: EdgeInsets.only(bottom: 260),
            textScaler: TextScaler.linear(1.5),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      expect(find.byType(AppOtpField), findsOneWidget);
      expect(find.byType(AppPrimaryButton), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
