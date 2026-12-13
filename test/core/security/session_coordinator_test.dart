import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/core/security/session_coordinator.dart';

void main() {
  test('concurrent refresh calls share one single-flight request', () async {
    var refreshCalls = 0;
    String? storedToken = 'old-token';

    final coordinator = SessionCoordinator(
      readAccessToken: () async => storedToken,
      performRefresh: () async {
        refreshCalls++;
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return 'new-token';
      },
      persistAccessToken: (token) async {
        storedToken = token;
      },
      clearCredentials: () async {
        storedToken = null;
      },
    );

    final results = await Future.wait([
      coordinator.refreshAccessToken(),
      coordinator.refreshAccessToken(),
      coordinator.refreshAccessToken(),
    ]);

    expect(refreshCalls, 1);
    expect(results, ['new-token', 'new-token', 'new-token']);
    expect(storedToken, 'new-token');
  });

  test(
    'stale refresh response after logout/account switch does not restore token',
    () async {
      final refreshCompleter = Completer<String?>();
      String? storedToken = 'old-token';

      final coordinator = SessionCoordinator(
        readAccessToken: () async => storedToken,
        performRefresh: () => refreshCompleter.future,
        persistAccessToken: (token) async {
          storedToken = token;
        },
        clearCredentials: () async {
          storedToken = null;
        },
      );

      final inFlight = coordinator.refreshAccessToken();
      await coordinator.invalidateSession();
      expect(storedToken, isNull);

      refreshCompleter.complete('stale-rotated-token');
      final result = await inFlight;

      expect(result, isNull);
      expect(storedToken, isNull);
      expect(coordinator.sessionGeneration, 1);
    },
  );
}
