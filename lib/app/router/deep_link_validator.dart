import 'route_names.dart';

/// Allowlist validator for incoming deep links and notification targets.
///
/// Untrusted external URLs or unregistered paths are rejected and mapped to
/// [RoutePaths.home] so route guards can evaluate session/entitlement state.
abstract final class DeepLinkValidator {
  static String sanitizeTarget(Uri uri) {
    if (uri.hasScheme && uri.scheme != 'tudio') {
      return RoutePaths.home;
    }
    final path = uri.path;
    if (path.isEmpty || AppRouteRegistry.findByPath(path) == null) {
      return RoutePaths.home;
    }
    return path;
  }
}
