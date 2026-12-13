import '../../../../core/network/api_result.dart';
import '../entities/profile_entities.dart';

/// Profile, guardian consent, and server-authoritative entitlement boundary.
abstract interface class ProfileRepository {
  Future<ApiResult<StudentProfile>> fetchProfile();

  Future<ApiResult<StudentProfile>> saveProfile({
    required String name,
    required String district,
    required String school,
    required int classLevel,
    required String dateOfBirthIso,
    required String gender,
  });

  Future<ApiResult<GuardianConsentState>> requestGuardianConsent({
    required String guardianPhone,
    required String policyVersion,
  });

  Future<ApiResult<GuardianConsentState>> verifyGuardianConsent({
    required String challengeId,
    required String otp,
  });

  /// Requests/reconciles the server-authoritative entitlement (including
  /// automatic free Class 10 access for February 2027).
  Future<ApiResult<AcademicEntitlement>> fetchEntitlement();
}
