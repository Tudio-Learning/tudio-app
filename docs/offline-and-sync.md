# Offline & Synchronization Design — `tudio-app`

## 1. Local Persistence & Account Scoping
- **Credentials & Grants**: Stored via `SecureStorageService` (`flutter_secure_storage`). Never in `SharedPreferences`.
- **Outbox (`LocalOutbox` / `OutboxSyncService`)**: Every queued progress event is keyed by `(operationId, accountId, environment)` and carries a monotonic `revision`.
- **Revision-Safe ACKs**: `LocalOutbox.acknowledge(...)` only marks an operation acknowledged if `stored.revision == acknowledgedRevision`, preventing late responses from clearing newer edits.
- **Session Isolation**: `OutboxSyncService` checks `SessionCoordinator.sessionGeneration` before applying network ACKs; logout/account switch clears or isolates account-scoped outbox records.

## 2. Offline Grants & Clock Handling
- `OfflineGrantValidator` checks signature validity, revocation status, `accountId`, `deviceId`, `contentVersion`, expiry, and **clock rollback** (`nowUtc.isBefore(grant.lastSeenUtc)`).
- Any failure transitions the asset to `OfflineDownloadStatus.expiredOrLocked` and requires online renewal.
- `OfflinePathSanitizer` rejects path traversal (`..`, `/`, `\`) in content IDs.
- **Pending Production Gate**: Concrete Drift/SQLite schema migrations and agreed encrypted media format/key-delivery integration.
