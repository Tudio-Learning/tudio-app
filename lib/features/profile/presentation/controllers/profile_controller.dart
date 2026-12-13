import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/app_config.dart';
import '../../../../app/router/route_guards.dart';
import '../../../authentication/presentation/controllers/auth_controller.dart';
import '../../data/repositories/draft_profile_repository.dart';
import '../../domain/entities/profile_entities.dart';
import '../../domain/repositories/profile_repository.dart';

@immutable
class ProfileState {
  const ProfileState({
    this.profile,
    this.consent,
    this.entitlement,
    this.isLoading = false,
    this.errorMessage,
  });

  final StudentProfile? profile;
  final GuardianConsentState? consent;
  final AcademicEntitlement? entitlement;
  final bool isLoading;
  final String? errorMessage;

  ProfileState copyWith({
    StudentProfile? profile,
    GuardianConsentState? consent,
    AcademicEntitlement? entitlement,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      consent: consent ?? this.consent,
      entitlement: entitlement ?? this.entitlement,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.environment.isProduction) {
    throw StateError(
      'DraftProfileRepository must not be used in production builds.',
    );
  }
  return DraftProfileRepository();
});

class ProfileController extends Notifier<ProfileState> {
  @override
  ProfileState build() {
    // Reset profile/entitlement state whenever auth account changes or logs out.
    ref.watch(authControllerProvider.select((s) => s.accountId));
    return const ProfileState();
  }

  Future<bool> saveOnboardingProfile({
    required String name,
    required String district,
    required String school,
    required int classLevel,
    required String dateOfBirthIso,
    required String gender,
  }) async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(profileRepositoryProvider)
        .saveProfile(
          name: name,
          district: district,
          school: school,
          classLevel: classLevel,
          dateOfBirthIso: dateOfBirthIso,
          gender: gender,
        );

    if (coordinator.sessionGeneration != startGen) {
      return false;
    }

    return result.when(
      success: (profile) {
        state = state.copyWith(
          profile: profile,
          isLoading: false,
          clearError: true,
        );
        return true;
      },
      failure: (err) {
        state = state.copyWith(isLoading: false, errorMessage: err.userMessage);
        return false;
      },
    );
  }

  Future<bool> requestConsent({
    required String guardianPhone,
    required String policyVersion,
  }) async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(profileRepositoryProvider)
        .requestGuardianConsent(
          guardianPhone: guardianPhone,
          policyVersion: policyVersion,
        );

    if (coordinator.sessionGeneration != startGen) return false;

    return result.when(
      success: (consent) {
        state = state.copyWith(consent: consent, isLoading: false);
        return true;
      },
      failure: (err) {
        state = state.copyWith(isLoading: false, errorMessage: err.userMessage);
        return false;
      },
    );
  }

  Future<bool> verifyConsent(String otp) async {
    final challengeId = state.consent?.challengeId;
    if (challengeId == null) {
      state = state.copyWith(errorMessage: 'Request guardian consent first.');
      return false;
    }

    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(profileRepositoryProvider)
        .verifyGuardianConsent(challengeId: challengeId, otp: otp);

    if (coordinator.sessionGeneration != startGen) return false;

    return result.when(
      success: (consent) async {
        state = state.copyWith(consent: consent, isLoading: false);
        await refreshEntitlement();
        return true;
      },
      failure: (err) {
        state = state.copyWith(
          consent: GuardianConsentState(
            status: GuardianConsentStatus.denied,
            policyVersion: state.consent?.policyVersion ?? '2027-02-v1',
          ),
          isLoading: false,
          errorMessage: err.userMessage,
        );
        return false;
      },
    );
  }

  Future<void> refreshEntitlement() async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;

    final result = await ref.read(profileRepositoryProvider).fetchEntitlement();
    if (coordinator.sessionGeneration != startGen) return;

    result.when(
      success: (entitlement) {
        state = state.copyWith(entitlement: entitlement, clearError: true);
        final currentGuard = ref.read(routeGuardStateProvider);
        ref
            .read(routeGuardStateProvider.notifier)
            .setState(
              RouteGuardState(
                authStatus: currentGuard.authStatus,
                onboardingStatus:
                    state.consent?.status == GuardianConsentStatus.granted
                    ? OnboardingStatus.completed
                    : currentGuard.onboardingStatus,
                entitlementStatus: entitlement.status,
              ),
            );
      },
      failure: (err) {
        state = state.copyWith(errorMessage: err.userMessage);
      },
    );
  }
}

final profileControllerProvider =
    NotifierProvider<ProfileController, ProfileState>(ProfileController.new);
