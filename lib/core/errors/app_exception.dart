/// Typed application exceptions.
///
/// Raw server errors and stack traces must not be shown directly to users.
/// Map infrastructure failures to these typed exceptions at the data boundary.
sealed class AppException implements Exception {
  const AppException({required this.userMessage, this.code, this.cause});

  /// Safe, user-facing message (localized in presentation when needed).
  final String userMessage;

  /// Optional backend or domain error code.
  final String? code;

  /// Internal cause for non-sensitive diagnostics only.
  final Object? cause;

  @override
  String toString() => '$runtimeType(code: $code, userMessage: $userMessage)';
}

final class NetworkException extends AppException {
  const NetworkException({
    super.userMessage =
        'Unable to connect. Please check your internet connection.',
    super.code,
    super.cause,
  });
}

final class TimeoutException extends AppException {
  const TimeoutException({
    super.userMessage = 'The request timed out. Please try again.',
    super.code,
    super.cause,
  });
}

final class AuthException extends AppException {
  const AuthException({
    super.userMessage = 'Your session has expired. Please sign in again.',
    super.code,
    super.cause,
  });
}

final class ForbiddenException extends AppException {
  const ForbiddenException({
    super.userMessage = 'You do not have access to this content.',
    super.code,
    super.cause,
  });
}

final class NotFoundException extends AppException {
  const NotFoundException({
    super.userMessage = 'The requested content could not be found.',
    super.code,
    super.cause,
  });
}

final class ValidationException extends AppException {
  const ValidationException({
    super.userMessage = 'Please check your input and try again.',
    super.code,
    super.cause,
  });
}

final class ServerException extends AppException {
  const ServerException({
    super.userMessage =
        'Something went wrong on our side. Please try again later.',
    super.code,
    super.cause,
  });
}

final class StorageException extends AppException {
  const StorageException({
    super.userMessage = 'Unable to access local device storage.',
    super.code,
    super.cause,
  });
}

final class UnknownException extends AppException {
  const UnknownException({
    super.userMessage = 'An unexpected error occurred.',
    super.code,
    super.cause,
  });
}
