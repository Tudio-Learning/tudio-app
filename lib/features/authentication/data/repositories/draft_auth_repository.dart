import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/api_result.dart';
import '../../domain/entities/auth_entities.dart';
import '../../domain/repositories/auth_repository.dart';

/// Explicit development-only fixture repository for Phase 2 UI and state tests.
///
/// Must NEVER be used in `AppEnvironment.production`.
class DraftAuthRepository implements AuthRepository {
  final List<RegisteredDevice> _devices = [
    RegisteredDevice(
      deviceId: 'dev-current',
      deviceName: 'Current Android/iOS Device',
      lastActiveUtc: DateTime.utc(2026, 12, 13),
      isCurrentDevice: true,
    ),
    RegisteredDevice(
      deviceId: 'dev-secondary',
      deviceName: 'Tablet Device',
      lastActiveUtc: DateTime.utc(2026, 12, 12),
      isCurrentDevice: false,
    ),
  ];

  @override
  Future<ApiResult<OtpChallenge>> requestOtp({
    required String phoneNumber,
  }) async {
    final normalized = PhoneNormalizer.normalizeIndianMobile(phoneNumber);
    if (normalized == null) {
      return const ApiFailure(
        ValidationException(
          userMessage: 'Enter a valid 10-digit mobile number.',
        ),
      );
    }
    final now = DateTime.now().toUtc();
    return ApiSuccess(
      OtpChallenge(
        challengeId: 'draft-challenge-${now.millisecondsSinceEpoch}',
        normalizedPhone: normalized,
        expiresAtUtc: now.add(const Duration(minutes: 5)),
        resendAvailableAtUtc: now.add(const Duration(seconds: 30)),
        attemptsRemaining: 3,
        purpose: 'login',
      ),
    );
  }

  @override
  Future<ApiResult<AuthSessionTokens>> verifyOtp({
    required String challengeId,
    required String phoneNumber,
    required String otp,
  }) async {
    if (otp.trim().length != 6 || !RegExp(r'^\d{6}$').hasMatch(otp.trim())) {
      return const ApiFailure(
        ValidationException(userMessage: 'Enter the 6-digit OTP.'),
      );
    }
    return const ApiSuccess(
      AuthSessionTokens(
        accountId: 'draft-student-1',
        accessToken: 'draft-access-token',
        refreshToken: 'draft-refresh-token',
        onboardingCompleted: false,
      ),
    );
  }

  @override
  Future<ApiResult<String>> refreshToken({required String refreshToken}) async {
    if (refreshToken.isEmpty) {
      return const ApiFailure(AuthException());
    }
    return const ApiSuccess('draft-refreshed-access-token');
  }

  @override
  Future<ApiResult<void>> logout() async {
    return const ApiSuccess(null);
  }

  @override
  Future<ApiResult<List<RegisteredDevice>>> fetchDevices() async {
    return ApiSuccess(List<RegisteredDevice>.unmodifiable(_devices));
  }

  @override
  Future<ApiResult<void>> revokeDevice({required String deviceId}) async {
    _devices.removeWhere((d) => d.deviceId == deviceId);
    return const ApiSuccess(null);
  }

  @override
  Future<ApiResult<DeletionReceipt>> requestAccountDeletion({
    required String reauthChallengeId,
    required String reauthOtp,
    required String idempotencyKey,
  }) async {
    if (reauthOtp.trim().length != 6) {
      return const ApiFailure(
        ValidationException(
          userMessage: 'Valid 6-digit reauthentication OTP is required.',
        ),
      );
    }
    return ApiSuccess(
      DeletionReceipt(
        receiptId: 'del-$idempotencyKey',
        status: 'accepted_pending_processing',
        submittedAtUtc: DateTime.now().toUtc(),
        retentionNotice: 'Your account deletion request is accepted. Protected data is queued for removal per policy.',
      ),
    );
  }
}
