import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Local database abstraction for offline-capable curriculum, GK, and
/// download metadata.
///
/// Concrete engine (Drift/SQLite or Isar) will be selected after validating
/// offline data schema requirements.
abstract interface class LocalDatabase {
  Future<void> initialize();
  Future<void> close();
  Future<void> clearUserScopedData();
}

/// Placeholder no-op implementation until Drift/SQLite or Isar is selected.
class UnconfiguredLocalDatabase implements LocalDatabase {
  @override
  Future<void> initialize() async {}

  @override
  Future<void> close() async {}

  @override
  Future<void> clearUserScopedData() async {}
}

final localDatabaseProvider = Provider<LocalDatabase>((ref) {
  return UnconfiguredLocalDatabase();
});
