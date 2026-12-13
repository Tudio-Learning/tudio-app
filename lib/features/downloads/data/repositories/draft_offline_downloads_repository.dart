import '../../../../core/network/api_result.dart';
import '../../../../core/storage/local_database/local_outbox.dart';
import '../../domain/entities/offline_entities.dart';
import '../../domain/repositories/offline_downloads_repository.dart';

/// Explicit development-only fixture for offline grants and outbox sync.
/// Must NOT be used in `AppEnvironment.production`.
class DraftOfflineDownloadsRepository implements OfflineDownloadsRepository {
  @override
  Future<ApiResult<OfflineGrant>> requestOfflineGrant({
    required String contentId,
    required String contentVersion,
    required String deviceId,
  }) async {
    final now = DateTime.now().toUtc();
    return ApiSuccess(
      OfflineGrant(
        grantId: 'grant-$contentId',
        accountId: 'draft-student-1',
        deviceId: deviceId,
        contentId: contentId,
        contentVersion: contentVersion,
        issuedAtUtc: now,
        expiresAtUtc: now.add(const Duration(days: 30)),
        lastSeenUtc: now,
        signatureValid: true,
      ),
    );
  }

  @override
  Future<ApiResult<void>> syncOutboxBatch({
    required List<OutboxOperation> operations,
  }) async {
    return const ApiSuccess(null);
  }
}
