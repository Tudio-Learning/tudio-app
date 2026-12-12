import '../../../../core/network/api_result.dart';

/// Authentication repository boundary (Phone OTP + server-verified session).
abstract interface class AuthRepository {
  Future<ApiResult<void>> requestOtp({required String phoneNumber});
  Future<ApiResult<void>> verifyOtp({
    required String phoneNumber,
    required String otp,
  });
  Future<ApiResult<void>> logout();
}
