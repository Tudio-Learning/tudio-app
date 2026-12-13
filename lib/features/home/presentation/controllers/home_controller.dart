import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/app_config.dart';
import '../../data/repositories/mock_home_repository.dart';
import '../../domain/repositories/home_repository.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.environment.isProduction) {
    throw StateError(
      'MockHomeRepository must not be used in production builds.',
    );
  }
  return MockHomeRepository();
});

/// Demonstrates Riverpod AsyncNotifier loading/success/error state handling
/// without coupling to any UI layout.
class HomeController extends AsyncNotifier<HomeSummary> {
  @override
  FutureOr<HomeSummary> build() async {
    return _load();
  }

  Future<HomeSummary> _load() async {
    final repo = ref.read(homeRepositoryProvider);
    final result = await repo.fetchSummary();
    return result.when(
      success: (data) => data,
      failure: (error) => throw error,
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }
}

final homeControllerProvider =
    AsyncNotifierProvider<HomeController, HomeSummary>(HomeController.new);
