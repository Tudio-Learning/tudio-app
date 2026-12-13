import '../../../../core/network/api_result.dart';
import '../../../../core/storage/local_database/local_outbox.dart';
import '../entities/offline_entities.dart';

abstract interface class OfflineDownloadsRepository {
  Future<ApiResult<OfflineGrant>> requestOfflineGrant({
    required String contentId,
    required String contentVersion,
    required String deviceId,
  });

  Future<ApiResult<void>> syncOutboxBatch({
    required List<OutboxOperation> operations,
  });
}
