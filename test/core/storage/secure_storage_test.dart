import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/core/storage/secure_storage.dart';

class _MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  late _MockFlutterSecureStorage mockStorage;
  late FlutterSecureStorageService service;

  setUp(() {
    mockStorage = _MockFlutterSecureStorage();
    service = FlutterSecureStorageService(storage: mockStorage);
  });

  test('reads, writes, and deletes keys via FlutterSecureStorage', () async {
    when(() => mockStorage.write(key: 'k', value: 'v'))
        .thenAnswer((_) async {});
    when(() => mockStorage.read(key: 'k')).thenAnswer((_) async => 'v');
    when(() => mockStorage.delete(key: 'k')).thenAnswer((_) async {});

    await service.write('k', 'v');
    final value = await service.read('k');
    await service.delete('k');

    expect(value, 'v');
    verify(() => mockStorage.write(key: 'k', value: 'v')).called(1);
    verify(() => mockStorage.read(key: 'k')).called(1);
    verify(() => mockStorage.delete(key: 'k')).called(1);
  });
}
