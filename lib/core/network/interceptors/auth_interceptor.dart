import 'package:dio/dio.dart';

/// Contract for reading/refreshing session tokens without coupling the network
/// layer to a concrete auth repository implementation.
abstract interface class AuthTokenDelegate {
  Future<String?> getAccessToken();
  Future<String?> refreshAccessToken();
  Future<void> clearSession();
}

/// Attaches the bearer token to outgoing requests and provides a single-flight
/// 401 token refresh boundary.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({required AuthTokenDelegate tokenDelegate})
    : this._(tokenDelegate);

  AuthInterceptor._(this._tokenDelegate);

  final AuthTokenDelegate _tokenDelegate;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenDelegate.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      // Token refresh boundary: concrete refresh/retry logic will be wired
      // once the NestJS auth refresh endpoint contract is finalized.
      final refreshed = await _tokenDelegate.refreshAccessToken();
      if (refreshed == null || refreshed.isEmpty) {
        await _tokenDelegate.clearSession();
      }
    }
    handler.next(err);
  }
}
