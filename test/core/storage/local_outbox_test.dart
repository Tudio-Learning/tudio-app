import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/core/storage/local_database/local_outbox.dart';

void main() {
  test(
    'outbox isolates pending operations by account and environment',
    () async {
      final outbox = InMemoryLocalOutbox();

      await outbox.enqueue(
        const OutboxOperation(
          operationId: 'op-1',
          accountId: 'student-a',
          environment: 'development',
          kind: 'audio_progress',
          revision: 1,
          payload: {'seconds': 30},
        ),
      );
      await outbox.enqueue(
        const OutboxOperation(
          operationId: 'op-2',
          accountId: 'student-b',
          environment: 'development',
          kind: 'audio_progress',
          revision: 1,
          payload: {'seconds': 45},
        ),
      );

      final aPending = await outbox.getPendingForAccount(
        accountId: 'student-a',
        environment: 'development',
      );
      expect(aPending.length, 1);
      expect(aPending.single.operationId, 'op-1');
    },
  );

  test(
    'older server ACK does not clear a newer unsynced local revision',
    () async {
      final outbox = InMemoryLocalOutbox();

      await outbox.enqueue(
        const OutboxOperation(
          operationId: 'op-1',
          accountId: 'student-a',
          environment: 'development',
          kind: 'test_answer',
          revision: 2,
          payload: {'answer': 'B'},
        ),
      );

      // Late ACK for revision 1 must be ignored.
      final staleAckApplied = await outbox.acknowledge(
        operationId: 'op-1',
        accountId: 'student-a',
        acknowledgedRevision: 1,
      );
      expect(staleAckApplied, isFalse);

      final pending = await outbox.getPendingForAccount(
        accountId: 'student-a',
        environment: 'development',
      );
      expect(pending.length, 1);

      // Matching ACK for revision 2 clears it.
      final currentAckApplied = await outbox.acknowledge(
        operationId: 'op-1',
        accountId: 'student-a',
        acknowledgedRevision: 2,
      );
      expect(currentAckApplied, isTrue);

      final afterAck = await outbox.getPendingForAccount(
        accountId: 'student-a',
        environment: 'development',
      );
      expect(afterAck, isEmpty);
    },
  );
}
