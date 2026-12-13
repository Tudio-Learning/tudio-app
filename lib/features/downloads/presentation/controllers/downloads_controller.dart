import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/app_config.dart';
import '../../../authentication/presentation/controllers/auth_controller.dart';
import '../../data/repositories/draft_offline_downloads_repository.dart';
import '../../domain/entities/offline_entities.dart';
import '../../domain/repositories/offline_downloads_repository.dart';

@immutable
class DownloadsState {
  const DownloadsState({
    this.items = const [],
    this.maxQuotaBytes = 500 * 1024 * 1024,
    this.errorMessage,
  });

  final List<OfflineAssetRecord> items;
  final int maxQuotaBytes;
  final String? errorMessage;

  int get usedBytes => items
      .where((i) => i.status == OfflineDownloadStatus.ready)
      .fold<int>(0, (sum, i) => sum + i.sizeBytes);

  DownloadsState copyWith({
    List<OfflineAssetRecord>? items,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DownloadsState(
      items: items ?? this.items,
      maxQuotaBytes: maxQuotaBytes,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final offlineDownloadsRepositoryProvider = Provider<OfflineDownloadsRepository>((
  ref,
) {
  final config = ref.watch(appConfigProvider);
  if (config.environment.isProduction) {
    throw StateError(
      'DraftOfflineDownloadsRepository must not be used in production builds.',
    );
  }
  return DraftOfflineDownloadsRepository();
});

class DownloadsController extends Notifier<DownloadsState> {
  @override
  DownloadsState build() {
    // Isolate offline library state per account; clear on logout/account switch.
    ref.watch(authControllerProvider.select((s) => s.accountId));
    return const DownloadsState();
  }

  Future<bool> enqueueAndVerifyDownload({
    required String contentId,
    required String title,
    required String contentType,
    required String contentVersion,
    required int sizeBytes,
    required String expectedChecksum,
    required String actualChecksum,
    required String deviceId,
    DateTime? nowUtc,
  }) async {
    if (!OfflinePathSanitizer.isSafeContentId(contentId)) {
      state = state.copyWith(errorMessage: 'Invalid content identifier.');
      return false;
    }

    if (state.usedBytes + sizeBytes > state.maxQuotaBytes) {
      state = state.copyWith(
        errorMessage: 'Insufficient offline storage quota.',
      );
      return false;
    }

    final accountId = ref.read(authControllerProvider).accountId;
    if (accountId == null) {
      state = state.copyWith(errorMessage: 'Sign in to download content.');
      return false;
    }

    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;

    final grantResult = await ref
        .read(offlineDownloadsRepositoryProvider)
        .requestOfflineGrant(
          contentId: contentId,
          contentVersion: contentVersion,
          deviceId: deviceId,
        );

    if (coordinator.sessionGeneration != startGen) return false;

    return grantResult.when(
      success: (grant) {
        final validation = OfflineGrantValidator.validate(
          grant: grant,
          activeAccountId: accountId,
          activeDeviceId: deviceId,
          expectedContentVersion: contentVersion,
          nowUtc: nowUtc ?? DateTime.now().toUtc(),
        );

        if (validation != GrantValidationResult.valid) {
          _upsert(
            OfflineAssetRecord(
              contentId: contentId,
              title: title,
              contentType: contentType,
              contentVersion: contentVersion,
              accountId: accountId,
              status: OfflineDownloadStatus.expiredOrLocked,
              expectedChecksum: expectedChecksum,
              sizeBytes: sizeBytes,
              grant: grant,
              errorMessage: 'Offline access locked (${validation.name}).',
            ),
          );
          return false;
        }

        // Atomic verification: checksum mismatch must fail, never mark ready.
        if (actualChecksum != expectedChecksum) {
          _upsert(
            OfflineAssetRecord(
              contentId: contentId,
              title: title,
              contentType: contentType,
              contentVersion: contentVersion,
              accountId: accountId,
              status: OfflineDownloadStatus.failed,
              expectedChecksum: expectedChecksum,
              sizeBytes: sizeBytes,
              grant: grant,
              errorMessage: 'Download integrity verification failed.',
            ),
          );
          return false;
        }

        _upsert(
          OfflineAssetRecord(
            contentId: contentId,
            title: title,
            contentType: contentType,
            contentVersion: contentVersion,
            accountId: accountId,
            status: OfflineDownloadStatus.ready,
            expectedChecksum: expectedChecksum,
            sizeBytes: sizeBytes,
            grant: grant,
          ),
        );
        return true;
      },
      failure: (err) {
        state = state.copyWith(errorMessage: err.userMessage);
        return false;
      },
    );
  }

  void revalidateAll({
    required String activeDeviceId,
    required DateTime nowUtc,
  }) {
    final accountId = ref.read(authControllerProvider).accountId;
    if (accountId == null) return;

    final updated = state.items
        .map((item) {
          final grant = item.grant;
          if (grant == null) return item;
          final res = OfflineGrantValidator.validate(
            grant: grant,
            activeAccountId: accountId,
            activeDeviceId: activeDeviceId,
            expectedContentVersion: item.contentVersion,
            nowUtc: nowUtc,
          );
          if (res != GrantValidationResult.valid) {
            return item.copyWith(
              status: OfflineDownloadStatus.expiredOrLocked,
              errorMessage: 'Offline access expired or locked (${res.name}).',
            );
          }
          return item;
        })
        .toList(growable: false);

    state = state.copyWith(items: updated);
  }

  void removeDownload(String contentId) {
    state = state.copyWith(
      items: state.items
          .where((i) => i.contentId != contentId)
          .toList(growable: false),
    );
  }

  void _upsert(OfflineAssetRecord record) {
    final next = [
      ...state.items.where((i) => i.contentId != record.contentId),
      record,
    ];
    state = state.copyWith(items: next, clearError: true);
  }
}

final downloadsControllerProvider =
    NotifierProvider<DownloadsController, DownloadsState>(
      DownloadsController.new,
    );
