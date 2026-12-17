import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/config/app_config.dart';
import '../errors/app_exception.dart';
import 'api_result.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

/// Abstract HTTP client boundary used by data-layer repositories.
///
/// Presentation and domain layers must never import or call Dio directly.
abstract interface class ApiClient {
  Future<ApiResult<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic json) parser,
    CancelToken? cancelToken,
  });

  Future<ApiResult<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    required T Function(dynamic json) parser,
    CancelToken? cancelToken,
  });
}

class DioApiClient implements ApiClient {
  DioApiClient({
    required AppConfig config,
    AuthTokenDelegate? tokenDelegate,
    Dio? dio,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: config.fullApiUrl,
               connectTimeout: config.connectTimeout,
               receiveTimeout: config.receiveTimeout,
               headers: const <String, dynamic>{
                 'Accept': 'application/json',
                 'Content-Type': 'application/json',
               },
             ),
           ) {
    if (tokenDelegate != null) {
      _dio.interceptors.add(
        AuthInterceptor(tokenDelegate: tokenDelegate, retryDio: _dio),
      );
    }
    _dio.interceptors.add(
      RedactingLoggingInterceptor(enabled: config.enableVerboseLogging),
    );
  }

  final Dio _dio;

  @override
  Future<ApiResult<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic json) parser,
    CancelToken? cancelToken,
  }) async {
    return _execute(
      () => _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      ),
      parser: parser,
    );
  }

  @override
  Future<ApiResult<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    required T Function(dynamic json) parser,
    CancelToken? cancelToken,
  }) async {
    return _execute(
      () => _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: headers != null ? Options(headers: headers) : null,
        cancelToken: cancelToken,
      ),
      parser: parser,
    );
  }

  Future<ApiResult<T>> _execute<T>(
    Future<Response<dynamic>> Function() request, {
    required T Function(dynamic json) parser,
  }) async {
    try {
      final response = await request();
      return ApiSuccess<T>(parser(response.data));
    } on DioException catch (err) {
      return ApiFailure<T>(_mapDioException(err));
    } catch (err) {
      return ApiFailure<T>(UnknownException(cause: err));
    }
  }

  AppException _mapDioException(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return TimeoutException(cause: err);
      case DioExceptionType.connectionError:
        return NetworkException(cause: err);
      case DioExceptionType.badResponse:
        final status = err.response?.statusCode ?? 0;
        if (status == 401) {
          return AuthException(cause: err);
        }
        if (status == 403) {
          return ForbiddenException(cause: err);
        }
        if (status == 404) {
          return NotFoundException(cause: err);
        }
        if (status == 400 || status == 422) {
          return ValidationException(cause: err);
        }
        if (status >= 500) {
          return ServerException(cause: err);
        }
        return UnknownException(cause: err);
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return UnknownException(cause: err);
    }
  }
}

final apiClientProvider = Provider<ApiClient>((ref) {
  final config = ref.watch(appConfigProvider);
  return DioApiClient(config: config);
});
