import 'package:flutter/foundation.dart';

/// Explicit authentication lifecycle states (Phase 2).
enum AuthLifecycleStatus {
  bootstrapping,
  signedOut,
  challengePending,
  authenticatedIncompleteOnboarding,
  ready,
  refreshing,
  revokedOrExpired,
  signingOut,
}

@immutable
class OtpChallenge {
  const OtpChallenge({
    required this.challengeId,
    required this.normalizedPhone,
    required this.expiresAtUtc,
    required this.resendAvailableAtUtc,
    required this.attemptsRemaining,
    required this.purpose,
  });

  final String challengeId;
  final String normalizedPhone;
  final DateTime expiresAtUtc;
  final DateTime resendAvailableAtUtc;
  final int attemptsRemaining;
  final String purpose;
}

@immutable
class AuthSessionTokens {
  const AuthSessionTokens({
    required this.accountId,
    required this.accessToken,
    required this.refreshToken,
    required this.onboardingCompleted,
  });

  final String accountId;
  final String accessToken;
  final String refreshToken;
  final bool onboardingCompleted;
}

@immutable
class RegisteredDevice {
  const RegisteredDevice({
    required this.deviceId,
    required this.deviceName,
    required this.lastActiveUtc,
    required this.isCurrentDevice,
  });

  final String deviceId;
  final String deviceName;
  final DateTime lastActiveUtc;
  final bool isCurrentDevice;
}

@immutable
class DeletionReceipt {
  const DeletionReceipt({
    required this.receiptId,
    required this.status,
    required this.submittedAtUtc,
    this.retentionNotice,
  });

  final String receiptId;
  final String status;
  final DateTime submittedAtUtc;
  final String? retentionNotice;
}

/// Phone number normalization helper for Indian (+91) mobile numbers.
abstract final class PhoneNormalizer {
  static String? normalizeIndianMobile(String raw) {
    final digits = raw.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (RegExp(r'^\+91[6-9]\d{9}$').hasMatch(digits)) {
      return digits;
    }
    if (RegExp(r'^91[6-9]\d{9}$').hasMatch(digits)) {
      return '+$digits';
    }
    if (RegExp(r'^[6-9]\d{9}$').hasMatch(digits)) {
      return '+91$digits';
    }
    return null;
  }
}
