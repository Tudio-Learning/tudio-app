import 'package:flutter/foundation.dart';

enum OfflineDownloadStatus {
  queued,
  authorizing,
  downloading,
  paused,
  verifying,
  ready,
  renewing,
  expiredOrLocked,
  failed,
  removing,
}

/// Account-, device-, and version-bound offline grant.
@immutable
class OfflineGrant {
  const OfflineGrant({
    required this.grantId,
    required this.accountId,
    required this.deviceId,
    required this.contentId,
    required this.contentVersion,
    required this.issuedAtUtc,
    required this.expiresAtUtc,
    required this.lastSeenUtc,
    required this.signatureValid,
    this.isRevoked = false,
  });

  final String grantId;
  final String accountId;
  final String deviceId;
  final String contentId;
  final String contentVersion;
  final DateTime issuedAtUtc;
  final DateTime expiresAtUtc;
  final DateTime lastSeenUtc;
  final bool signatureValid;
  final bool isRevoked;
}

@immutable
class OfflineAssetRecord {
  const OfflineAssetRecord({
    required this.contentId,
    required this.title,
    required this.contentType,
    required this.contentVersion,
    required this.accountId,
    required this.status,
    this.expectedChecksum,
    this.sizeBytes = 0,
    this.grant,
    this.errorMessage,
  });

  final String contentId;
  final String title;
  final String contentType;
  final String contentVersion;
  final String accountId;
  final OfflineDownloadStatus status;
  final String? expectedChecksum;
  final int sizeBytes;
  final OfflineGrant? grant;
  final String? errorMessage;

  OfflineAssetRecord copyWith({
    OfflineDownloadStatus? status,
    OfflineGrant? grant,
    String? errorMessage,
    bool clearError = false,
  }) {
    return OfflineAssetRecord(
      contentId: contentId,
      title: title,
      contentType: contentType,
      contentVersion: contentVersion,
      accountId: accountId,
      status: status ?? this.status,
      expectedChecksum: expectedChecksum,
      sizeBytes: sizeBytes,
      grant: grant ?? this.grant,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// Rejects path traversal and unsafe filesystem characters in content IDs.
abstract final class OfflinePathSanitizer {
  static final RegExp _safeId = RegExp(r'^[a-zA-Z0-9_-]{1,64}$');

  static bool isSafeContentId(String contentId) => _safeId.hasMatch(contentId);
}

enum GrantValidationResult {
  valid,
  invalidSignature,
  revoked,
  accountMismatch,
  deviceMismatch,
  versionMismatch,
  expired,
  clockRollbackDetected,
}

/// Conservative offline grant validator.
abstract final class OfflineGrantValidator {
  static GrantValidationResult validate({
    required OfflineGrant grant,
    required String activeAccountId,
    required String activeDeviceId,
    required String expectedContentVersion,
    required DateTime nowUtc,
  }) {
    if (!grant.signatureValid) return GrantValidationResult.invalidSignature;
    if (grant.isRevoked) return GrantValidationResult.revoked;
    if (grant.accountId != activeAccountId) {
      return GrantValidationResult.accountMismatch;
    }
    if (grant.deviceId != activeDeviceId) {
      return GrantValidationResult.deviceMismatch;
    }
    if (grant.contentVersion != expectedContentVersion) {
      return GrantValidationResult.versionMismatch;
    }
    if (nowUtc.isBefore(grant.lastSeenUtc)) {
      return GrantValidationResult.clockRollbackDetected;
    }
    if (!nowUtc.isBefore(grant.expiresAtUtc)) {
      return GrantValidationResult.expired;
    }
    return GrantValidationResult.valid;
  }
}
