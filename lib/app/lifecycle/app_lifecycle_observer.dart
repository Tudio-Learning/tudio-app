import 'package:flutter/widgets.dart';

/// Observes application lifecycle transitions so media players, downloads,
/// and background sync hooks can pause or persist state cleanly.
class AppLifecycleObserver with WidgetsBindingObserver {
  AppLifecycleObserver({this.onResumed, this.onPaused, this.onDetached});

  final VoidCallback? onResumed;
  final VoidCallback? onPaused;
  final VoidCallback? onDetached;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        onResumed?.call();
      case AppLifecycleState.paused:
        onPaused?.call();
      case AppLifecycleState.detached:
        onDetached?.call();
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
        break;
    }
  }
}
