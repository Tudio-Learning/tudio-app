import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/app/app.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/app/router/app_router.dart';
import 'package:tudio_app/app/router/route_guards.dart';
import 'package:tudio_app/app/router/route_names.dart';
import 'package:tudio_app/design_system/components/placeholder_screen.dart';
import 'package:tudio_app/features/audio_lessons/presentation/screens/choose_voice_screen.dart';
import 'package:tudio_app/features/authentication/presentation/screens/otp_verification_screen.dart';
import 'package:tudio_app/features/authentication/presentation/screens/phone_login_screen.dart';
import 'package:tudio_app/features/authentication/presentation/screens/splash_screen.dart';
import 'package:tudio_app/features/daily_gk/presentation/screens/explore_landing_screen.dart';
import 'package:tudio_app/features/home/presentation/screens/home_dashboard_screen.dart';
import 'package:tudio_app/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:tudio_app/features/profile/presentation/screens/academic_setup_screen.dart';
import 'package:tudio_app/features/profile/presentation/screens/personal_setup_screen.dart';
import 'package:tudio_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:tudio_app/features/revise/presentation/screens/revise_screen.dart';
import 'package:tudio_app/features/subjects/presentation/screens/subjects_screen.dart';

class _TestRouteGuardNotifier extends RouteGuardNotifier {
  _TestRouteGuardNotifier(this._initial);

  final RouteGuardState _initial;

  @override
  RouteGuardState build() => _initial;
}

AppConfig _febConfig() => AppConfig(
  environment: AppEnvironment.development,
  apiBaseUrl: 'https://dev-api.tudio.example.com',
  apiVersionPrefix: '/api/v1',
  featureFlags: FeatureFlags.february2027Defaults(),
  enableVerboseLogging: false,
  connectTimeout: const Duration(seconds: 5),
  receiveTimeout: const Duration(seconds: 5),
);

void main() {
  group('Route guards', () {
    testWidgets('redirects unauthenticated user from /home to /login', (
      tester,
    ) async {
      final container = ProviderContainer(
        overrides: [
          appConfigProvider.overrideWithValue(_febConfig()),
          routeGuardStateProvider.overrideWith(
            () => _TestRouteGuardNotifier(
              const RouteGuardState(
                authStatus: AuthSessionStatus.unauthenticated,
                onboardingStatus: OnboardingStatus.incomplete,
                entitlementStatus: EntitlementStatus.unavailable,
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const TudioApp(),
        ),
      );
      await tester.pumpAndSettle();

      container.read(appRouterProvider).go(RoutePaths.home);
      await tester.pumpAndSettle();

      expect(find.byType(PhoneLoginScreen), findsOneWidget);
    });

    testWidgets(
      'redirects authenticated user with incomplete onboarding to /onboarding/gender',
      (tester) async {
        final container = ProviderContainer(
          overrides: [
            appConfigProvider.overrideWithValue(_febConfig()),
            routeGuardStateProvider.overrideWith(
              () => _TestRouteGuardNotifier(
                const RouteGuardState(
                  authStatus: AuthSessionStatus.authenticated,
                  onboardingStatus: OnboardingStatus.incomplete,
                  entitlementStatus: EntitlementStatus.granted,
                ),
              ),
            ),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const TudioApp(),
          ),
        );
        await tester.pumpAndSettle();

        container.read(appRouterProvider).go(RoutePaths.home);
        await tester.pumpAndSettle();

        expect(find.byType(PersonalSetupScreen), findsOneWidget);
      },
    );

    testWidgets(
      'June-only routes show unavailable message in February 2027 config',
      (tester) async {
        final container = ProviderContainer(
          overrides: [
            appConfigProvider.overrideWithValue(_febConfig()),
            routeGuardStateProvider.overrideWith(
              () => _TestRouteGuardNotifier(
                const RouteGuardState(
                  authStatus: AuthSessionStatus.authenticated,
                  onboardingStatus: OnboardingStatus.completed,
                  entitlementStatus: EntitlementStatus.granted,
                ),
              ),
            ),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const TudioApp(),
          ),
        );
        await tester.pumpAndSettle();

        final router = container.read(appRouterProvider);

        for (final path in const [
          RoutePaths.videoLessonList,
          RoutePaths.protectedVideoPlayer,
          RoutePaths.subscriptionPlans,
          RoutePaths.payment,
          RoutePaths.onboardingStream,
        ]) {
          final meta = AppRouteRegistry.findByPath(path)!;
          router.go(path);
          await tester.pumpAndSettle();
          expect(
            find.text('${meta.title} (Unavailable in February 2027)'),
            findsOneWidget,
          );
        }
      },
    );
  });

  group('All 70 registered routes smoke test', () {
    testWidgets(
      'every registered route resolves and displays its expected placeholder title',
      (tester) async {
        final container = ProviderContainer(
          overrides: [
            appConfigProvider.overrideWithValue(_febConfig()),
            routeGuardStateProvider.overrideWith(
              () => _TestRouteGuardNotifier(
                const RouteGuardState(
                  authStatus: AuthSessionStatus.authenticated,
                  onboardingStatus: OnboardingStatus.completed,
                  entitlementStatus: EntitlementStatus.granted,
                ),
              ),
            ),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const TudioApp(),
          ),
        );
        await tester.pumpAndSettle();

        final router = container.read(appRouterProvider);
        final flags = _febConfig().featureFlags;

        expect(AppRouteRegistry.all.length, 70);

        for (final meta in AppRouteRegistry.all) {
          router.go(meta.path);
          if (meta.path == RoutePaths.splash) {
            await tester.pump();
            await tester.pump();
          } else {
            await tester.pumpAndSettle();
          }

          final expectedTitle = meta.isEnabledFor(flags)
              ? meta.title
              : '${meta.title} (Unavailable in February 2027)';

          const implementedRoutes = {
            RoutePaths.login,
            RoutePaths.otpVerification,
            RoutePaths.accountDeletion,
            RoutePaths.home,
            RoutePaths.learn,
            RoutePaths.subjectList,
            RoutePaths.chapterList,
            RoutePaths.audioPlayer,
            RoutePaths.notesViewer,
            RoutePaths.downloads,
            RoutePaths.testAttempt,
            RoutePaths.testResult,
            RoutePaths.explore,
          };

          if (meta.path == RoutePaths.splash) {
            expect(
              find.byType(SplashScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display SplashScreen',
            );
          } else if (meta.path == RoutePaths.login) {
            expect(
              find.byType(PhoneLoginScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display PhoneLoginScreen',
            );
          } else if (meta.path == RoutePaths.otpVerification) {
            expect(
              find.byType(OtpVerificationScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display OtpVerificationScreen',
            );
          } else if (meta.path == RoutePaths.onboardingGender) {
            expect(
              find.byType(PersonalSetupScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display PersonalSetupScreen',
            );
          } else if (meta.path == RoutePaths.home) {
            expect(
              find.byType(HomeDashboardScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display HomeDashboardScreen',
            );
          } else if (meta.path == RoutePaths.notifications) {
            expect(
              find.byType(NotificationsScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display NotificationsScreen',
            );
          } else if (meta.path == RoutePaths.learn) {
            expect(
              find.byType(SubjectsScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display SubjectsScreen',
            );
          } else if (meta.path == RoutePaths.teacherVoiceSelection) {
            expect(
              find.byType(ChooseVoiceScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display ChooseVoiceScreen',
            );
          } else if (meta.path == RoutePaths.explore) {
            expect(
              find.byType(ExploreLandingScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display ExploreLandingScreen',
            );
          } else if (meta.path == RoutePaths.tests) {
            expect(
              find.byType(ReviseScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display ReviseScreen',
            );
          } else if (meta.path == RoutePaths.profile) {
            expect(
              find.byType(ProfileScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display ProfileScreen',
            );
          } else if (meta.path == RoutePaths.onboardingSyllabus) {
            expect(
              find.byType(AcademicSetupScreen),
              findsOneWidget,
              reason: 'Route ${meta.path} should display AcademicSetupScreen',
            );
          } else if (implementedRoutes.contains(meta.path)) {
            expect(
              find.text(expectedTitle),
              findsOneWidget,
              reason: 'Route ${meta.path} should display "$expectedTitle"',
            );
          } else {
            expect(
              find.descendant(
                of: find.byType(PlaceholderScreen),
                matching: find.text(expectedTitle),
              ),
              findsOneWidget,
              reason: 'Route ${meta.path} should display "$expectedTitle"',
            );
          }
        }
      },
    );

    testWidgets('five-tab bottom navigation switches between shell tabs', (
      tester,
    ) async {
      final container = ProviderContainer(
        overrides: [
          appConfigProvider.overrideWithValue(_febConfig()),
          routeGuardStateProvider.overrideWith(
            () => _TestRouteGuardNotifier(
              const RouteGuardState(
                authStatus: AuthSessionStatus.authenticated,
                onboardingStatus: OnboardingStatus.completed,
                entitlementStatus: EntitlementStatus.granted,
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const TudioApp(),
        ),
      );
      await tester.pumpAndSettle();

      container.read(appRouterProvider).go(RoutePaths.home);
      await tester.pumpAndSettle();
      expect(find.byType(HomeDashboardScreen), findsOneWidget);

      await tester.tap(find.text('Learn'));
      await tester.pumpAndSettle();
      expect(find.byType(SubjectsScreen), findsOneWidget);

      await tester.tap(find.text('Revise'));
      await tester.pumpAndSettle();
      expect(find.byType(ReviseScreen), findsOneWidget);

      await tester.tap(find.text('GK'));
      await tester.pumpAndSettle();
      expect(find.byType(ExploreLandingScreen), findsOneWidget);

      await tester.tap(find.text('Profile').last);
      await tester.pumpAndSettle();
      expect(find.byType(ProfileScreen), findsOneWidget);
    });

    testWidgets(
      'guard update during OTP verification does not reset router to splash',
      (tester) async {
        final container = ProviderContainer(
          overrides: [appConfigProvider.overrideWithValue(_febConfig())],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const TudioApp(),
          ),
        );
        await tester.pumpAndSettle();

        final router = container.read(appRouterProvider);
        router.go(RoutePaths.otpVerification);
        await tester.pumpAndSettle();

        container
            .read(routeGuardStateProvider.notifier)
            .setState(
              const RouteGuardState(
                authStatus: AuthSessionStatus.authenticated,
                onboardingStatus: OnboardingStatus.incomplete,
                entitlementStatus: EntitlementStatus.loading,
              ),
            );
        router.go(RoutePaths.onboardingGender);
        await tester.pumpAndSettle();

        expect(find.byType(PersonalSetupScreen), findsOneWidget);
      },
    );
  });
}
