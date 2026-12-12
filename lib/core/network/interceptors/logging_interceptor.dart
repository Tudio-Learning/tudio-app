import 'dart:developer' as developer;

import 'package:dio/dio.dart';

import '../../security/log_redactor.dart';

/// Development-only HTTP logging interceptor with automatic redaction of
/// sensitive headers and payload fields.
class RedactingLoggingInterceptor extends Interceptor {
  RedactingLoggingInterceptor({required this.enabled});

  final bool enabled;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (enabled) {
      final safeHeaders = LogRedactor.redactHeaders(options.headers);
      final safeBody = LogRedactor.redactPayload(options.data);
      developer.log(
        'HTTP ${options.method} ${options.path} | headers=$safeHeaders | body=$safeBody',
        name: 'TudioHttp',
      );
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (enabled) {
      developer.log(
        'HTTP ${response.statusCode} ${response.requestOptions.path}',
        name: 'TudioHttp',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (enabled) {
      developer.log(
        'HTTP ERROR ${err.response?.statusCode ?? 'NO_STATUS'} ${err.requestOptions.path} (${err.type.name})',
        name: 'TudioHttp',
      );
    }
    handler.next(err);
  }
}
