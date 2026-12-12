import 'package:flutter/foundation.dart';

enum DownloadStatus {
  queued,
  downloading,
  paused,
  completed,
  failed,
  expired,
  revoked,
}

@immutable
class DownloadTask {
  const DownloadTask({
    required this.taskId,
    required this.contentId,
    required this.contentType,
    required this.status,
    this.progress = 0.0,
    this.bytesDownloaded = 0,
    this.totalBytes = 0,
  });

  final String taskId;
  final String contentId;
  final String contentType;
  final DownloadStatus status;
  final double progress;
  final int bytesDownloaded;
  final int totalBytes;
}

@immutable
class StorageQuotaInfo {
  const StorageQuotaInfo({
    required this.usedBytes,
    required this.maxAllowedBytes,
  });

  final int usedBytes;
  final int maxAllowedBytes;
}

/// Offline entitlement/license state stored securely (never in plain prefs).
@immutable
class OfflineLicense {
  const OfflineLicense({
    required this.contentId,
    required this.expiresAtUtc,
    required this.lastValidatedAtUtc,
    required this.isRevoked,
  });

  final String contentId;
  final DateTime expiresAtUtc;
  final DateTime lastValidatedAtUtc;
  final bool isRevoked;

  bool isValidAt(DateTime nowUtc) =>
      !isRevoked && nowUtc.isBefore(expiresAtUtc);
}

/// Download & offline license management boundary.
abstract interface class DownloadManager {
  Stream<List<DownloadTask>> watchTasks();
  Future<void> enqueueDownload({
    required String contentId,
    required String contentType,
  });
  Future<void> pauseDownload(String taskId);
  Future<void> resumeDownload(String taskId);
  Future<void> deleteDownload(String contentId);
  Future<StorageQuotaInfo> getStorageQuota();
  Future<OfflineLicense?> revalidateOfflineLicense(String contentId);
  Future<void> revokeExpiredLicenses();
}
