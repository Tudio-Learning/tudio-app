import '../../../../app/router/route_guards.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/api_result.dart';
import '../../../authentication/domain/entities/auth_entities.dart';
import '../../domain/entities/profile_entities.dart';
import '../../domain/repositories/profile_repository.dart';

/// Explicit development-only fixture repository for profile, consent, and
/// February free Class 10 entitlement. Must NOT be used in production.
class DraftProfileRepository implements ProfileRepository {
  StudentProfile? _stored;
  GuardianConsentState _consent = const GuardianConsentState(
    status: GuardianConsentStatus.required,
    policyVersion: '2027-02-v1',
    noticeText:
        'Guardian consent is required before activating learning access.',
  );

  @override
  Future<ApiResult<StudentProfile>> fetchProfile() async {
    return ApiSuccess(
      _stored ??
          const StudentProfile(
            accountId: 'draft-student-1',
            name: 'Asha',
            district: 'Ernakulam',
            school: 'GHSS Kochi',
            classLevel: 10,
            dateOfBirthIso: '2011-05-10',
            gender: 'female',
            academicYear: '2026-2027',
          ),
    );
  }

  @override
  Future<ApiResult<StudentProfile>> saveProfile({
    required String name,
    required String district,
    required String school,
    required int classLevel,
    required String dateOfBirthIso,
    required String gender,
  }) async {
    if (name.trim().isEmpty ||
        district.trim().isEmpty ||
        school.trim().isEmpty) {
      return const ApiFailure(
        ValidationException(userMessage: 'All profile fields are required.'),
      );
    }
    _stored = StudentProfile(
      accountId: 'draft-student-1',
      name: name.trim(),
      district: district.trim(),
      school: school.trim(),
      classLevel: classLevel,
      dateOfBirthIso: dateOfBirthIso,
      gender: gender,
      academicYear: '2026-2027',
    );
    return ApiSuccess(_stored!);
  }

  @override
  Future<ApiResult<GuardianConsentState>> requestGuardianConsent({
    required String guardianPhone,
    required String policyVersion,
  }) async {
    if (PhoneNormalizer.normalizeIndianMobile(guardianPhone) == null) {
      return const ApiFailure(
        ValidationException(
          userMessage: 'Enter a valid guardian mobile number.',
        ),
      );
    }
    _consent = GuardianConsentState(
      status: GuardianConsentStatus.pending,
      policyVersion: policyVersion,
      challengeId: 'draft-consent-challenge',
      noticeText: _consent.noticeText,
    );
    return ApiSuccess(_consent);
  }

  @override
  Future<ApiResult<GuardianConsentState>> verifyGuardianConsent({
    required String challengeId,
    required String otp,
  }) async {
    if (otp == '000000') {
      _consent = GuardianConsentState(
        status: GuardianConsentStatus.denied,
        policyVersion: _consent.policyVersion,
      );
      return const ApiFailure(
        ForbiddenException(
          userMessage:
              'Guardian consent was denied. You can retry with consent.',
        ),
      );
    }
    if (otp.trim().length != 6) {
      return const ApiFailure(
        ValidationException(userMessage: 'Enter a valid 6-digit consent OTP.'),
      );
    }
    _consent = GuardianConsentState(
      status: GuardianConsentStatus.granted,
      policyVersion: _consent.policyVersion,
    );
    return ApiSuccess(_consent);
  }

  @override
  Future<ApiResult<AcademicEntitlement>> fetchEntitlement() async {
    final classLevel = _stored?.classLevel ?? 10;
    final granted =
        classLevel == 10 && _consent.status == GuardianConsentStatus.granted;
    return ApiSuccess(
      AcademicEntitlement(
        accountId: 'draft-student-1',
        status: granted ? EntitlementStatus.granted : EntitlementStatus.denied,
        classLevel: classLevel,
        academicYear: '2026-2027',
        isFreeLaunchAccess: classLevel == 10,
      ),
    );
  }
}
