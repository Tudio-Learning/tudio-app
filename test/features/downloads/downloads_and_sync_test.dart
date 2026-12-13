import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/core/security/session_coordinator.dart';
import 'package:tudio_app/core/storage/local_database/local_outbox.dart';
import 'package:tudio_app/features/authentication/domain/entities/auth_entities.dart';
import 'package:tudio_app/features/authentication/presentation/controllers/auth_controller.dart';
import 'package:tudio_app/features/downloads/domain/entities/offline_entities.dart';
import 'package:tudio_app/features/downloads/domain/repositories/offline_downloads_repository.dart';
import 'package:tudio_app/features/downloads/domain/services/outbox_sync_service.dart';
import 'package:tudio_app/features/downloads/presentation/controllers/downloads_controller.dart';

class _DraftAuthNotifier extends AuthController {
  @override
  AuthState build() => const AuthState(
    status: AuthLifecycleStatus.ready,
    accountId: 'draft-student-1',
  );
}

class _MockOfflineRepo extends Mock implements OfflineDownloadsRepository {}

void main() {
  test('OfflinePathSanitizer rejects path traversal and invalid IDs', () {
    expect(OfflinePathSanitizer.isSafeContentId('lesson_10-ml'), isTrue);
    expect(OfflinePathSanitizer.isSafeContentId('../secret'), isFalse);
    expect(OfflinePathSanitizer.isSafeContentId('a/b'), isFalse);
  });

  test('OfflineGrantValidator detects account/device/version mismatch, expiry, and clock rollback', () {
    final t0 = DateTime.utc(2026, 12, 13, 12);
    final grant = OfflineGrant(
      grantId: 'g1',
      accountId: 'acc-1',
      deviceId: 'dev-1',
      contentId: 'c1',
      contentVersion: 'v1',
      issuedAtUtc: t0,
      expiresAtUtc: t0.add(const Duration(days: 30)),
      lastSeenUtc: t0.add(const Duration(hours: 2)),
      signatureValid: true,
    );

    expect(
      OfflineGrantValidator.validate(
        grant: grant,
        activeAccountId: 'acc-1',
        activeDeviceId: 'dev-1',
        expectedContentVersion: 'v1',
        nowUtc: t0.add(const Duration(hours: 3)),
      ),
      GrantValidationResult.valid,
    );

    expect(
      OfflineGrantValidator.validate(
        grant: grant,
        activeAccountId: 'acc-2',
        activeDeviceId: 'dev-1',
        expectedContentVersion: 'v1',
        nowUtc: t0.add(const Duration(hours: 3)),
      ),
      GrantValidationResult.accountMismatch,
    );

    // Clock rolled back before lastSeenUtc
    expect(
      OfflineGrantValidator.validate(
        grant: grant,
        activeAccountId: 'acc-1',
        activeDeviceId: 'dev-1',
        expectedContentVersion: 'v1',
        nowUtc: t0.add(const Duration(hours: 1)),
      ),
      GrantValidationResult.clockRollbackDetected,
    );

    // Expired grant
    expect(
      OfflineGrantValidator.validate(
        grant: grant,
        activeAccountId: 'acc-1',
        activeDeviceId: 'dev-1',
        expectedContentVersion: 'v1',
        nowUtc: t0.add(const Duration(days: 31)),
      ),
      GrantValidationResult.expired,
    );
  });

  test(
    'checksum mismatch fails download and never marks asset ready',
    () async {
      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith(_DraftAuthNotifier.new),
        ],
      );
      addTearDown(container.dispose);

      final ok = await container
          .read(downloadsControllerProvider.notifier)
          .enqueueAndVerifyDownload(
            contentId: 'audio-1',
            title: 'Physics Ch 1',
            contentType: 'audio',
            contentVersion: 'v1',
            sizeBytes: 1024,
            expectedChecksum: 'abc',
            actualChecksum: 'corrupted',
            deviceId: 'dev-current',
          );

      expect(ok, isFalse);
      final item = container.read(downloadsControllerProvider).items.single;
      expect(item.status, OfflineDownloadStatus.failed);
    },
  );

  test(
    'OutboxSyncService ignores stale sync when session invalidates mid-flight',
    () async {
      final outbox = InMemoryLocalOutbox();
      await outbox.enqueue(
        const OutboxOperation(
          operationId: 'op-1',
          accountId: 'acc-1',
          environment: 'development',
          kind: 'progress',
          revision: 1,
          payload: {'sec': 10},
        ),
      );

      final repo = _MockOfflineRepo();
      final syncCompleter = Completer<ApiResult<void>>();
      when(() => repo.syncOutboxBatch(operations: any(named: 'operations')))
          .thenAnswer((_) => syncCompleter.future);

      final coordinator = SessionCoordinator(
        readAccessToken: () async => 't',
        performRefresh: () async => 't',
        persistAccessToken: (_) async {},
        clearCredentials: () async {},
      );

      final syncService = OutboxSyncService(
        outbox: outbox,
        repository: repo,
        sessionCoordinator: coordinator,
      );

      final future = syncService.flushPending(
        accountId: 'acc-1',
        environment: 'development',
      );
      await coordinator.invalidateSession();
      syncCompleter.complete(const ApiSuccess(null));

      expect(await future, 0);
      final remaining = await outbox.getPendingForAccount(
        accountId: 'acc-1',
        environment: 'development',
      );
      expect(remaining.length, 1);
    },
  );

  test('offlineDownloadsRepositoryProvider rejects DraftOfflineDownloadsRepository in production', () {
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
      () => container.read(offlineDownloadsRepositoryProvider),
      throwsA(isA<Object>()),
    );
  });
}
