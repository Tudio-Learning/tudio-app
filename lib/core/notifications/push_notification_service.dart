import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Push notification integration boundary (e.g., Firebase Messaging).
///
/// No Firebase configuration files or credentials are included in this scaffold.
abstract interface class PushNotificationService {
  Future<void> initialize();
  Future<String?> getDeviceToken();
  Future<void> unregister();
}

class NoopPushNotificationService implements PushNotificationService {
  @override
  Future<void> initialize() async {}

  @override
  Future<String?> getDeviceToken() async => null;

  @override
  Future<void> unregister() async {}
}

final pushNotificationServiceProvider = Provider<PushNotificationService>((
  ref,
) {
  return NoopPushNotificationService();
});
