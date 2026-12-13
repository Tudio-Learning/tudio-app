import 'package:flutter/foundation.dart';

enum OutboxStatus { pending, inFlight, acknowledged, retryable, rejected }

/// Account- and environment-scoped durable outbox record.
///
/// Uses [revision] so an older server ACK never overwrites a newer local edit.
@immutable
class OutboxOperation {
  const OutboxOperation({
    required this.operationId,
    required this.accountId,
    required this.environment,
    required this.kind,
    required this.revision,
    required this.payload,
    this.status = OutboxStatus.pending,
  });

  final String operationId;
  final String accountId;
  final String environment;
  final String kind;
  final int revision;
  final Map<String, Object?> payload;
  final OutboxStatus status;

  OutboxOperation copyWith({
    int? revision,
    Map<String, Object?>? payload,
    OutboxStatus? status,
  }) {
    return OutboxOperation(
      operationId: operationId,
      accountId: accountId,
      environment: environment,
      kind: kind,
      revision: revision ?? this.revision,
      payload: payload ?? this.payload,
      status: status ?? this.status,
    );
  }
}

/// Persistent outbox boundary for listening progress, reading progress, and
/// queued sync operations.
abstract interface class LocalOutbox {
  Future<void> enqueue(OutboxOperation operation);
  Future<List<OutboxOperation>> getPendingForAccount({
    required String accountId,
    required String environment,
    int limit = 20,
  });

  /// Marks [operationId] acknowledged ONLY if its stored revision matches
  /// [acknowledgedRevision]. Prevents stale ACKs from dropping newer edits.
  Future<bool> acknowledge({
    required String operationId,
    required String accountId,
    required int acknowledgedRevision,
  });

  Future<void> clearForAccount(String accountId);
}

/// Deterministic in-memory outbox for Phase 1 contract & race-condition tests.
/// Production builds require a transactional SQLite/Drift implementation.
class InMemoryLocalOutbox implements LocalOutbox {
  final Map<String, OutboxOperation> _store = {};

  @override
  Future<void> enqueue(OutboxOperation operation) async {
    _store[operation.operationId] = operation;
  }

  @override
  Future<List<OutboxOperation>> getPendingForAccount({
    required String accountId,
    required String environment,
    int limit = 20,
  }) async {
    return _store.values
        .where(
          (op) =>
              op.accountId == accountId &&
              op.environment == environment &&
              (op.status == OutboxStatus.pending ||
                  op.status == OutboxStatus.retryable),
        )
        .take(limit)
        .toList(growable: false);
  }

  @override
  Future<bool> acknowledge({
    required String operationId,
    required String accountId,
    required int acknowledgedRevision,
  }) async {
    final current = _store[operationId];
    if (current == null || current.accountId != accountId) {
      return false;
    }
    if (current.revision != acknowledgedRevision) {
      // Newer local edit exists; do not discard it on an older ACK.
      return false;
    }
    _store[operationId] = current.copyWith(status: OutboxStatus.acknowledged);
    return true;
  }

  @override
  Future<void> clearForAccount(String accountId) async {
    _store.removeWhere((_, op) => op.accountId == accountId);
  }
}
