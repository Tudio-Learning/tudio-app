import '../../../../core/network/api_result.dart';
import '../entities/auth_entities.dart';

/// Authentication & device/deletion lifecycle repository boundary.
abstract interface class AuthRepository {
  Future<ApiResult<OtpChallenge>> requestOtp({required String phoneNumber});

  Future<ApiResult<AuthSessionTokens>> verifyOtp({
    required String challengeId,
    required String phoneNumber,
    required String otp,
  });

  Future<ApiResult<String>> refreshToken({required String refreshToken});

  Future<ApiResult<void>> logout();

  Future<ApiResult<List<RegisteredDevice>>> fetchDevices();

  Future<ApiResult<void>> revokeDevice({required String deviceId});

  Future<ApiResult<DeletionReceipt>> requestAccountDeletion({
    required String reauthChallengeId,
    required String reauthOtp,
    required String idempotencyKey,
  });
}
