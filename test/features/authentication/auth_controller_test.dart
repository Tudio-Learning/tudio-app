import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/core/errors/app_exception.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/core/storage/local_database/local_outbox.dart';
import 'package:tudio_app/core/storage/secure_storage.dart';
import 'package:tudio_app/features/authentication/domain/entities/auth_entities.dart';
import 'package:tudio_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:tudio_app/features/authentication/presentation/controllers/auth_controller.dart';

class _MockSecureStorage extends Mock implements SecureStorageService {}

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  test(
    'PhoneNormalizer normalizes valid Indian numbers and rejects invalid',
    () {
      expect(
        PhoneNormalizer.normalizeIndianMobile('9876543210'),
        '+919876543210',
      );
      expect(
        PhoneNormalizer.normalizeIndianMobile('+91 98765-43210'),
        '+919876543210',
      );
      expect(PhoneNormalizer.normalizeIndianMobile('12345'), isNull);
    },
  );

  test('OTP verify stores tokens and updates auth state', () async {
    final storage = _MockSecureStorage();
    when(() => storage.write(any(), any())).thenAnswer((_) async {});
    when(() => storage.delete(any())).thenAnswer((_) async {});
    when(() => storage.read(any())).thenAnswer((_) async => null);

    final container = ProviderContainer(
      overrides: [secureStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);

    final notifier = container.read(authControllerProvider.notifier);
    final otpRequested = await notifier.requestOtp('9876543210');
    expect(otpRequested, isTrue);

    final verified = await notifier.verifyOtp('123456');
    expect(verified, isTrue);

    final state = container.read(authControllerProvider);
    expect(state.status, AuthLifecycleStatus.authenticatedIncompleteOnboarding);
    expect(state.accountId, 'draft-student-1');
    verify(
      () => storage.write(SecureStorageKeys.accessToken, 'draft-access-token'),
    ).called(1);
  });

  test(
    'stale OTP verify response after logout does not restore session',
    () async {
      final storage = _MockSecureStorage();
      final repo = _MockAuthRepository();
      when(() => storage.write(any(), any())).thenAnswer((_) async {});
      when(() => storage.delete(any())).thenAnswer((_) async {});
      when(() => storage.read(any())).thenAnswer((_) async => null);
      when(repo.logout).thenAnswer((_) async => const ApiSuccess(null));
      when(() => repo.requestOtp(phoneNumber: '+919876543210')).thenAnswer(
        (_) async => ApiSuccess(
          OtpChallenge(
            challengeId: 'c1',
            normalizedPhone: '+919876543210',
            expiresAtUtc: DateTime.utc(2027),
            resendAvailableAtUtc: DateTime.utc(2027),
            attemptsRemaining: 3,
            purpose: 'login',
          ),
        ),
      );

      final verifyCompleter = Completer<ApiResult<AuthSessionTokens>>();
      when(
        () => repo.verifyOtp(
          challengeId: 'c1',
          phoneNumber: '+919876543210',
          otp: '123456',
        ),
      ).thenAnswer((_) => verifyCompleter.future);

      final container = ProviderContainer(
        overrides: [
          secureStorageProvider.overrideWithValue(storage),
          authRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(authControllerProvider.notifier);
      await notifier.requestOtp('9876543210');

      final verifyFuture = notifier.verifyOtp('123456');
      await notifier.logout();

      verifyCompleter.complete(
        const ApiSuccess(
          AuthSessionTokens(
            accountId: 'stale-account',
            accessToken: 'stale-token',
            refreshToken: 'stale-refresh',
            onboardingCompleted: true,
          ),
        ),
      );

      expect(await verifyFuture, isFalse);
      expect(
        container.read(authControllerProvider).status,
        AuthLifecycleStatus.signedOut,
      );
      verifyNever(
        () => storage.write(SecureStorageKeys.accessToken, 'stale-token'),
      );
    },
  );

  test('revoking current device logs out and clears account outbox', () async {
    final storage = _MockSecureStorage();
    when(() => storage.write(any(), any())).thenAnswer((_) async {});
    when(() => storage.delete(any())).thenAnswer((_) async {});
    when(() => storage.read(any())).thenAnswer((_) async => null);

    final outbox = InMemoryLocalOutbox();
    await outbox.enqueue(
      const OutboxOperation(
        operationId: 'op-1',
        accountId: 'draft-student-1',
        environment: 'development',
        kind: 'progress',
        revision: 1,
        payload: {'sec': 10},
      ),
    );

    final container = ProviderContainer(
      overrides: [
        secureStorageProvider.overrideWithValue(storage),
        localOutboxProvider.overrideWithValue(outbox),
      ],
    );
    addTearDown(container.dispose);

    final notifier = container.read(authControllerProvider.notifier);
    await notifier.requestOtp('9876543210');
    await notifier.verifyOtp('123456');
    await notifier.loadDevices();

    final currentDevice = container
        .read(authControllerProvider)
        .devices
        .firstWhere((d) => d.isCurrentDevice);
    await notifier.revokeDevice(currentDevice);

    expect(
      container.read(authControllerProvider).status,
      AuthLifecycleStatus.signedOut,
    );
    expect(
      await outbox.getPendingForAccount(
        accountId: 'draft-student-1',
        environment: 'development',
      ),
      isEmpty,
    );
  });

  test('offline account deletion is not reported as accepted', () async {
    final storage = _MockSecureStorage();
    final repo = _MockAuthRepository();
    when(() => storage.delete(any())).thenAnswer((_) async {});
    when(
      () => repo.requestAccountDeletion(
        reauthChallengeId: any(named: 'reauthChallengeId'),
        reauthOtp: any(named: 'reauthOtp'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async => const ApiFailure(NetworkException()));

    final container = ProviderContainer(
      overrides: [
        secureStorageProvider.overrideWithValue(storage),
        authRepositoryProvider.overrideWithValue(repo),
      ],
    );
    addTearDown(container.dispose);

    final ok = await container
        .read(authControllerProvider.notifier)
        .submitAccountDeletion(
          reauthChallengeId: 'r1',
          reauthOtp: '123456',
          idempotencyKey: 'k1',
        );

    expect(ok, isFalse);
    final state = container.read(authControllerProvider);
    expect(state.deletionReceipt, isNull);
    expect(state.errorMessage, contains('NOT accepted while offline'));
  });

  test('authRepositoryProvider rejects DraftAuthRepository in production', () {
    final prodConfig = AppConfig(
      environment: AppEnvironment.production,
      apiBaseUrl: 'https://api.tudio.example.com',
      apiVersionPrefix: '/api/v1',
      featureFlags: FeatureFlags.february2027Defaults(),
      enableVerboseLogging: false,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    );
    final container = ProviderContainer(
      overrides: [appConfigProvider.overrideWithValue(prodConfig)],
    );
    addTearDown(container.dispose);

    expect(
      () => container.read(authRepositoryProvider),
      throwsA(isA<Object>()),
    );
  });
}
