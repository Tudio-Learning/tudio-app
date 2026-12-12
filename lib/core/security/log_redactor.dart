/// Redacts sensitive fields (tokens, OTPs, phone numbers, media URLs, PII)
/// from logs and diagnostic output.
abstract final class LogRedactor {
  static const String redactedValue = '[REDACTED]';

  static final Set<String> _sensitiveKeys = {
    'authorization',
    'token',
    'access_token',
    'refresh_token',
    'accesstoken',
    'refreshtoken',
    'otp',
    'pin',
    'password',
    'secret',
    'phone',
    'phone_number',
    'phonenumber',
    'mobile',
    'signed_url',
    'signedurl',
    'license_key',
    'licensekey',
  };

  static bool isSensitiveKey(String key) {
    final normalized = key.trim().toLowerCase();
    return _sensitiveKeys.contains(normalized);
  }

  /// Returns a redacted copy of [headers].
  static Map<String, dynamic> redactHeaders(Map<String, dynamic> headers) {
    return headers.map((key, value) {
      if (isSensitiveKey(key)) {
        return MapEntry(key, redactedValue);
      }
      return MapEntry(key, value);
    });
  }

  /// Recursively redacts sensitive keys inside JSON-like structures.
  static dynamic redactPayload(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data.map((key, value) {
        if (isSensitiveKey(key)) {
          return MapEntry(key, redactedValue);
        }
        return MapEntry(key, redactPayload(value));
      });
    }
    if (data is Map) {
      return data.map((key, value) {
        final keyStr = key.toString();
        if (isSensitiveKey(keyStr)) {
          return MapEntry(keyStr, redactedValue);
        }
        return MapEntry(keyStr, redactPayload(value));
      });
    }
    if (data is List) {
      return data.map(redactPayload).toList();
    }
    return data;
  }
}
