import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Coordinates session ownership and single-flight token refresh.
///
/// Every login/logout/account switch increments [sessionGeneration]. Any
/// in-flight refresh or async callback that started under an older generation
/// is prevented from writing credentials or restoring state after logout.
class SessionCoordinator {
  SessionCoordinator({
    required Future<String?> Function() readAccessToken,
    required Future<String?> Function() performRefresh,
    required Future<void> Function(String newAccessToken) persistAccessToken,
    required Future<void> Function() clearCredentials,
  }) : this._(
         readAccessToken,
         performRefresh,
         persistAccessToken,
         clearCredentials,
       );

  SessionCoordinator._(
    this._readAccessToken,
    this._performRefresh,
    this._persistAccessToken,
    this._clearCredentials,
  );

  final Future<String?> Function() _readAccessToken;
  final Future<String?> Function() _performRefresh;
  final Future<void> Function(String newAccessToken) _persistAccessToken;
  final Future<void> Function() _clearCredentials;

  int _sessionGeneration = 0;
  Future<String?>? _inFlightRefresh;

  int get sessionGeneration => _sessionGeneration;

  Future<String?> getAccessToken() => _readAccessToken();

  /// Single-flight token refresh bound to the current [sessionGeneration].
  ///
  /// Concurrent 401 callers share the same in-flight refresh future.
  /// If [invalidateSession] is called before refresh completes, the rotated
  /// token is discarded and `null` is returned.
  Future<String?> refreshAccessToken() {
    final existing = _inFlightRefresh;
    if (existing != null) {
      return existing;
    }

    final startGeneration = _sessionGeneration;
    final future = _runRefresh(startGeneration);
    _inFlightRefresh = future;
    future.whenComplete(() {
      if (identical(_inFlightRefresh, future)) {
        _inFlightRefresh = null;
      }
    });
    return future;
  }

  Future<String?> _runRefresh(int startGeneration) async {
    try {
      final token = await _performRefresh();
      if (_sessionGeneration != startGeneration) {
        // Session was logged out or switched while refresh was in flight.
        return null;
      }
      if (token == null || token.isEmpty) {
        await _clearCredentials();
        return null;
      }
      await _persistAccessToken(token);
      return token;
    } catch (_) {
      return null;
    }
  }

  /// Advances [sessionGeneration] and clears local credentials immediately.
  Future<void> invalidateSession() async {
    _sessionGeneration++;
    _inFlightRefresh = null;
    await _clearCredentials();
  }
}

final sessionGenerationProvider = Provider<int>((ref) => 0);
