import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/app_config.dart';
import '../../../authentication/presentation/controllers/auth_controller.dart';
import '../../data/repositories/draft_daily_gk_repository.dart';
import '../../domain/entities/gk_entities.dart';
import '../../domain/repositories/daily_gk_repository.dart';

@immutable
class DailyGkState {
  const DailyGkState({
    this.items = const [],
    this.languageCode = 'ml',
    this.isLoading = false,
    this.errorMessage,
  });

  final List<GkItem> items;
  final String languageCode;
  final bool isLoading;
  final String? errorMessage;

  DailyGkState copyWith({
    List<GkItem>? items,
    String? languageCode,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DailyGkState(
      items: items ?? this.items,
      languageCode: languageCode ?? this.languageCode,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final dailyGkRepositoryProvider = Provider<DailyGkRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.environment.isProduction) {
    throw StateError(
      'DraftDailyGkRepository must not be used in production builds.',
    );
  }
  return DraftDailyGkRepository();
});

class DailyGkController extends Notifier<DailyGkState> {
  @override
  DailyGkState build() {
    ref.watch(authControllerProvider.select((s) => s.accountId));
    return const DailyGkState();
  }

  Future<void> load({String? languageCode}) async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;
    final lang = languageCode ?? state.languageCode;

    state = state.copyWith(
      languageCode: lang,
      isLoading: true,
      clearError: true,
    );

    final result = await ref
        .read(dailyGkRepositoryProvider)
        .fetchDailyGk(languageCode: lang);

    if (coordinator.sessionGeneration != startGen ||
        state.languageCode != lang) {
      return;
    }

    result.when(
      success: (items) {
        state = state.copyWith(
          items: items,
          isLoading: false,
          clearError: true,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoading: false, errorMessage: err.userMessage);
      },
    );
  }

  Future<void> toggleBookmark(String itemId) async {
    final result = await ref
        .read(dailyGkRepositoryProvider)
        .toggleBookmark(itemId: itemId);
    result.when(
      success: (_) {
        state = state.copyWith(
          items: state.items
              .map(
                (item) => item.id == itemId
                    ? item.copyWith(isBookmarked: !item.isBookmarked)
                    : item,
              )
              .toList(growable: false),
        );
      },
      failure: (err) {
        state = state.copyWith(errorMessage: err.userMessage);
      },
    );
  }
}

final dailyGkControllerProvider =
    NotifierProvider<DailyGkController, DailyGkState>(DailyGkController.new);
