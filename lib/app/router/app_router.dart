import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../design_system/components/placeholder_screen.dart';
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

  return PlaceholderScreen(title: meta.title);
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
