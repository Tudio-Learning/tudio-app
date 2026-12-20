import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/feature_flags.dart';
import 'route_names.dart';

enum AuthSessionStatus { loading, unauthenticated, authenticated }

enum OnboardingStatus { unknown, incomplete, completed }

/// Server-verified entitlement state.
///
/// Client flags must never grant content access; when backend verification is
/// unavailable, the app must show a safe loading/error/locked state rather
/// than unrestricted content.
enum EntitlementStatus { loading, granted, denied, unavailable }

@immutable
class RouteGuardState {
  const RouteGuardState({
    required this.authStatus,
    required this.onboardingStatus,
    required this.entitlementStatus,
  });

  /// Default unauthenticated initial state.
  const RouteGuardState.initial()
    : authStatus = AuthSessionStatus.unauthenticated,
      onboardingStatus = OnboardingStatus.incomplete,
      entitlementStatus = EntitlementStatus.unavailable;

  final AuthSessionStatus authStatus;
  final OnboardingStatus onboardingStatus;
  final EntitlementStatus entitlementStatus;
}

/// Evaluates whether [targetLocation] is allowed under [guardState] and [flags].
///
/// Returns a redirect path when navigation should be rerouted, or `null` when
/// the route itself can handle rendering (including unavailable/locked states).
String? evaluateRouteRedirect({
  required String targetLocation,
  required RouteGuardState guardState,
  required FeatureFlags flags,
}) {
  if (targetLocation.startsWith('/subjects/')) {
    if (guardState.authStatus == AuthSessionStatus.loading) {
      return RoutePaths.splash;
    }
    if (guardState.authStatus != AuthSessionStatus.authenticated) {
      return RoutePaths.login;
    }
    if (guardState.onboardingStatus != OnboardingStatus.completed) {
      return RoutePaths.onboardingGender;
    }
    return null;
  }

  final metadata = AppRouteRegistry.findByPath(targetLocation);
  if (metadata == null) {
    return RoutePaths.home;
  }

  // June-only / disabled-flag routes stay registered so they can render a safe
  // unavailable placeholder without exposing disabled features.
  if (!metadata.isEnabledFor(flags)) {
    return null;
  }

  if (guardState.authStatus == AuthSessionStatus.loading) {
    return targetLocation == RoutePaths.splash ? null : RoutePaths.splash;
  }

  if (metadata.requiresAuth &&
      guardState.authStatus != AuthSessionStatus.authenticated) {
    return RoutePaths.login;
  }

  if (metadata.requiresOnboarding &&
      guardState.authStatus == AuthSessionStatus.authenticated &&
      guardState.onboardingStatus != OnboardingStatus.completed) {
    return RoutePaths.onboardingGender;
  }

  return null;
}

class RouteGuardNotifier extends Notifier<RouteGuardState> {
  @override
  RouteGuardState build() {
    return const RouteGuardState.initial();
  }

  void setState(RouteGuardState next) {
    state = next;
  }
}

final routeGuardStateProvider =
    NotifierProvider<RouteGuardNotifier, RouteGuardState>(
      RouteGuardNotifier.new,
    );
