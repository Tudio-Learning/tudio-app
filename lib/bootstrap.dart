import 'dart:async';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/config/app_config.dart';

/// Ordered application initialization with global error handling and a safe
/// startup failure fallback widget if critical configuration fails.
Future<void> bootstrap() async {
  await runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (details) {
        FlutterError.presentError(details);
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        return true;
      };

      try {
        // Validate environment configuration before launching the app.
        final config = AppConfig.fromEnvironment();

        runApp(
          ProviderScope(
            overrides: [appConfigProvider.overrideWithValue(config)],
            child: const TudioApp(),
          ),
        );
      } catch (error) {
        runApp(const _BootstrapFailureApp());
      }
    },
    (error, stack) {
      // Uncaught async errors are captured here and forwarded to CrashReporter
      // once configured.
    },
  );
}

class _BootstrapFailureApp extends StatelessWidget {
  const _BootstrapFailureApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Unable to start Tudio right now. Please restart the app.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
