import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../design_system/components/placeholder_screen.dart';
import '../../features/assessments/presentation/screens/test_attempt_screen.dart';
import '../../features/assessments/presentation/screens/test_result_screen.dart';
import '../../features/audio_lessons/presentation/screens/audio_player_screen.dart';
import '../../features/authentication/presentation/screens/otp_verification_screen.dart';
import '../../features/authentication/presentation/screens/phone_login_screen.dart';
import '../../features/authentication/presentation/screens/splash_screen.dart';
import '../../features/curriculum/presentation/screens/chapter_list_screen.dart';
import '../../features/curriculum/presentation/screens/subject_list_screen.dart';
import '../../features/daily_gk/presentation/screens/explore_landing_screen.dart';
import '../../features/downloads/presentation/screens/downloads_screen.dart';
import '../../features/home/presentation/screens/home_dashboard_screen.dart';
import '../../features/notes/presentation/screens/notes_viewer_screen.dart';
import '../../features/profile/presentation/screens/account_deletion_screen.dart';
import '../config/app_config.dart';
import '../config/feature_flags.dart';
import 'app_shell.dart';
import 'route_guards.dart';
import 'route_names.dart';

const Set<String> _shellTabPaths = {
  RoutePaths.home,
  RoutePaths.learn,
  RoutePaths.tests,
  RoutePaths.explore,
  RoutePaths.profile,
};

Widget _buildGuardedPlaceholder(
  RouteMetadata meta,
  FeatureFlags flags,
  RouteGuardState guardState,
) {
  if (!meta.isEnabledFor(flags)) {
    return PlaceholderScreen(
      title: '${meta.title} (Unavailable in February 2027)',
    );
  }

  if (meta.requiresEntitlement &&
      guardState.entitlementStatus != EntitlementStatus.granted) {
    return PlaceholderScreen(
      title: '${meta.title} (Access Verification Required)',
    );
  }

  switch (meta.path) {
    case RoutePaths.splash:
      return const SplashScreen();
    case RoutePaths.login:
      return const PhoneLoginScreen();
    case RoutePaths.otpVerification:
      return const OtpVerificationScreen();
    case RoutePaths.accountDeletion:
      return const AccountDeletionScreen();
    case RoutePaths.home:
      return const HomeDashboardScreen();
    case RoutePaths.learn:
      return const SubjectListScreen(title: 'Learn Landing');
    case RoutePaths.subjectList:
      return const SubjectListScreen();
    case RoutePaths.chapterList:
      return const ChapterListScreen();
    case RoutePaths.audioPlayer:
      return const AudioPlayerScreen();
    case RoutePaths.notesViewer:
      return const NotesViewerScreen();
    case RoutePaths.downloads:
      return const DownloadsScreen();
    case RoutePaths.testAttempt:
      return const TestAttemptScreen();
    case RoutePaths.testResult:
      return const TestResultScreen();
    case RoutePaths.explore:
      return const ExploreLandingScreen();
    default:
      return PlaceholderScreen(title: meta.title);
  }
}

GoRoute _routeFromMetadata(
  RouteMetadata meta,
  FeatureFlags flags,
  RouteGuardState guardState,
) {
  return GoRoute(
    name: meta.name,
    path: meta.path,
    builder: (context, state) =>
        _buildGuardedPlaceholder(meta, flags, guardState),
  );
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final flags = ref.watch(featureFlagsProvider);
  final guardState = ref.watch(routeGuardStateProvider);

  RouteMetadata metaFor(String path) => AppRouteRegistry.findByPath(path)!;

  final standaloneRoutes = AppRouteRegistry.all
      .where((meta) => !_shellTabPaths.contains(meta.path))
      .map((meta) => _routeFromMetadata(meta, flags, guardState))
      .toList();

  return GoRouter(
    initialLocation: RoutePaths.splash,
    redirect: (context, state) {
      return evaluateRouteRedirect(
        targetLocation: state.uri.path,
        guardState: guardState,
        flags: flags,
      );
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              _routeFromMetadata(metaFor(RoutePaths.home), flags, guardState),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _routeFromMetadata(metaFor(RoutePaths.learn), flags, guardState),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _routeFromMetadata(metaFor(RoutePaths.tests), flags, guardState),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _routeFromMetadata(
                metaFor(RoutePaths.explore),
                flags,
                guardState,
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _routeFromMetadata(
                metaFor(RoutePaths.profile),
                flags,
                guardState,
              ),
            ],
          ),
        ],
      ),
      ...standaloneRoutes,
    ],
  );
});
