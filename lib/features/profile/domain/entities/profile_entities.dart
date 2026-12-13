import 'package:flutter/foundation.dart';

import '../../../../app/router/route_guards.dart';

enum GuardianConsentStatus { required, pending, granted, denied, expired }

/// Approved minimal-data student profile (Phase 2).
///
/// [academicYear] is server-assigned, never inferred from device clock.
@immutable
class StudentProfile {
  const StudentProfile({
    required this.accountId,
    required this.name,
    required this.district,
    required this.school,
    required this.classLevel,
    required this.dateOfBirthIso,
    required this.gender,
    required this.academicYear,
  });

  final String accountId;
  final String name;
  final String district;
  final String school;
  final int classLevel;
  final String dateOfBirthIso;
  final String gender;
  final String academicYear;
}

@immutable
class GuardianConsentState {
  const GuardianConsentState({
    required this.status,
    required this.policyVersion,
    this.challengeId,
    this.noticeText,
  });

  final GuardianConsentStatus status;
  final String policyVersion;
  final String? challengeId;
  final String? noticeText;
}

@immutable
class AcademicEntitlement {
  const AcademicEntitlement({
    required this.accountId,
    required this.status,
    required this.classLevel,
    required this.academicYear,
    required this.isFreeLaunchAccess,
  });

  final String accountId;
  final EntitlementStatus status;
  final int classLevel;
  final String academicYear;
  final bool isFreeLaunchAccess;
}
