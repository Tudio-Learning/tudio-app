import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/core/errors/app_exception.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/features/home/domain/repositories/home_repository.dart';
import 'package:tudio_app/features/home/presentation/controllers/home_controller.dart';

class _MockHomeRepository extends Mock implements HomeRepository {}

void main() {
  test('HomeController emits loading then data on success', () async {
    final repo = _MockHomeRepository();
    when(repo.fetchSummary).thenAnswer(
      (_) async => const ApiSuccess(
        HomeSummary(
          greetingKey: 'home.greeting',
          activeAcademicYear: '2026-2027',
        ),
      ),
    );

    final container = ProviderContainer(
      overrides: [homeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    expect(container.read(homeControllerProvider).isLoading, isTrue);

    final summary = await container.read(homeControllerProvider.future);
    expect(summary.activeAcademicYear, '2026-2027');
  });

  test('HomeController transitions to AsyncError on failure', () async {
    final repo = _MockHomeRepository();
    when(repo.fetchSummary)
        .thenAnswer((_) async => const ApiFailure(NetworkException()));

    final container = ProviderContainer(
      overrides: [homeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final sub = container.listen(homeControllerProvider, (_, _) {});
    addTearDown(sub.close);

    await Future<void>.delayed(Duration.zero);
    expect(sub.read().hasError, isTrue);
    expect(sub.read().error, isA<NetworkException>());
  });
}
