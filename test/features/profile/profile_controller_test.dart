import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/app/router/route_guards.dart';
import 'package:tudio_app/features/profile/domain/entities/profile_entities.dart';
import 'package:tudio_app/features/profile/presentation/controllers/profile_controller.dart';

void main() {
  test(
    'guardian consent denial can be recovered and grants Class 10 entitlement',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final profileNotifier = container.read(
        profileControllerProvider.notifier,
      );
      final saved = await profileNotifier.saveOnboardingProfile(
        name: 'Asha',
        district: 'Ernakulam',
        school: 'GHSS Kochi',
        classLevel: 10,
        dateOfBirthIso: '2011-05-10',
        gender: 'female',
      );
      expect(saved, isTrue);

      final requested = await profileNotifier.requestConsent(
        guardianPhone: '9876543211',
        policyVersion: '2027-02-v1',
      );
      expect(requested, isTrue);

      // Simulate guardian OTP denial.
      final denied = await profileNotifier.verifyConsent('000000');
      expect(denied, isFalse);
      expect(
        container.read(profileControllerProvider).consent?.status,
        GuardianConsentStatus.denied,
      );

      // Retry with valid consent OTP.
      await profileNotifier.requestConsent(
        guardianPhone: '9876543211',
        policyVersion: '2027-02-v1',
      );
      final granted = await profileNotifier.verifyConsent('654321');
      expect(granted, isTrue);

      final state = container.read(profileControllerProvider);
      expect(state.consent?.status, GuardianConsentStatus.granted);
      expect(state.entitlement?.status, EntitlementStatus.granted);
      expect(state.entitlement?.isFreeLaunchAccess, isTrue);
    },
  );

  test(
    'profileRepositoryProvider rejects DraftProfileRepository in production',
    () {
      final prodConfig = AppConfig(
        environment: AppEnvironment.production,
        apiBaseUrl: 'https://api.tudio.example.com',
        apiVersionPrefix: '/api/v1',
        featureFlags: FeatureFlags.february2027Defaults(),
        enableVerboseLogging: false,
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      );
      final container = ProviderContainer(
        overrides: [appConfigProvider.overrideWithValue(prodConfig)],
      );
      addTearDown(container.dispose);

      expect(
        () => container.read(profileRepositoryProvider),
        throwsA(isA<Object>()),
      );
    },
  );
}
