import '../../../../core/security/session_coordinator.dart';
import '../../../../core/storage/local_database/local_outbox.dart';
import '../../domain/repositories/offline_downloads_repository.dart';

/// Synchronizes bounded outbox batches for the active account/environment,
/// honoring [SessionCoordinator.sessionGeneration] and revision-safe ACKs.
class OutboxSyncService {
  OutboxSyncService({
    required LocalOutbox outbox,
    required OfflineDownloadsRepository repository,
    required SessionCoordinator sessionCoordinator,
  }) : this._(outbox, repository, sessionCoordinator);

  OutboxSyncService._(this._outbox, this._repository, this._sessionCoordinator);

  final LocalOutbox _outbox;
  final OfflineDownloadsRepository _repository;
  final SessionCoordinator _sessionCoordinator;

  Future<int> flushPending({
    required String accountId,
    required String environment,
    int batchSize = 20,
  }) async {
    final startGen = _sessionCoordinator.sessionGeneration;
    final pending = await _outbox.getPendingForAccount(
      accountId: accountId,
      environment: environment,
      limit: batchSize,
    );
    if (pending.isEmpty) return 0;

    // Capture exact revisions prior to transmission.
    final sentRevisions = {
      for (final op in pending) op.operationId: op.revision,
    };

    final result = await _repository.syncOutboxBatch(operations: pending);
    if (_sessionCoordinator.sessionGeneration != startGen) {
      // Account logged out or switched while sync was in flight.
      return 0;
    }

    return result.when(
      success: (_) async {
        var acked = 0;
        for (final entry in sentRevisions.entries) {
          final applied = await _outbox.acknowledge(
            operationId: entry.key,
            accountId: accountId,
            acknowledgedRevision: entry.value,
          );
          if (applied) acked++;
        }
        return acked;
      },
      failure: (_) => 0,
    );
  }
}
