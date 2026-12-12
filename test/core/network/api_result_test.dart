import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/core/errors/app_exception.dart';
import 'package:tudio_app/core/network/api_result.dart';

void main() {
  group('ApiResult', () {
    test('maps success value via when and map', () {
      const ApiResult<int> result = ApiSuccess(21);

      expect(result.isSuccess, isTrue);
      expect(result.isFailure, isFalse);

      final mapped = result.map((value) => value * 2);
      final output = mapped.when(
        success: (value) => 'ok:$value',
        failure: (error) => 'err:${error.userMessage}',
      );

      expect(output, 'ok:42');
    });

    test('preserves failure via when and map', () {
      const ApiResult<int> result = ApiFailure(NetworkException());

      expect(result.isSuccess, isFalse);
      expect(result.isFailure, isTrue);

      final mapped = result.map((value) => value * 2);
      final output = mapped.when(
        success: (value) => 'ok:$value',
        failure: (error) => error.runtimeType.toString(),
      );

      expect(output, 'NetworkException');
    });
  });
}
