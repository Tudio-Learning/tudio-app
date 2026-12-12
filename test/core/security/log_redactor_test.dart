import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/core/security/log_redactor.dart';

void main() {
  test('LogRedactor redacts sensitive headers and nested payload keys', () {
    final headers = LogRedactor.redactHeaders({
      'Authorization': 'Bearer secret-token',
      'Accept': 'application/json',
    });

    expect(headers['Authorization'], LogRedactor.redactedValue);
    expect(headers['Accept'], 'application/json');

    final payload = LogRedactor.redactPayload({
      'phone': '+919876543210',
      'otp': '123456',
      'nested': {
        'signed_url': 'https://cdn.example.com/private.mp3?sig=abc',
        'chapterId': 'ch-1',
      },
    }) as Map<String, dynamic>;

    expect(payload['phone'], LogRedactor.redactedValue);
    expect(payload['otp'], LogRedactor.redactedValue);
    final nested = payload['nested'] as Map<String, dynamic>;
    expect(nested['signed_url'], LogRedactor.redactedValue);
    expect(nested['chapterId'], 'ch-1');
  });
}
