import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_home_repository.dart';
import '../../domain/repositories/home_repository.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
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
