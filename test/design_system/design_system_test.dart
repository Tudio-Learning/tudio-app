import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_feedback_states.dart';
import 'package:tudio_app/design_system/components/placeholder_screen.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  testWidgets('Design system feedback states render and expose semantics', (
    tester,
  ) async {
    var retried = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Column(
            children: [
              const AppOfflineBanner(),
              const AppLoadingSkeleton(),
              Expanded(
                child: AppErrorState(
                  message: 'Could not load data',
                  onRetry: () => retried = true,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    expect(
      find.text('You are offline. Downloaded content remains available.'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('Loading content'), findsOneWidget);
    expect(find.text('Could not load data'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    expect(retried, isTrue);
  });

  testWidgets(
    'English and Malayalam text render without overflow at 1.5x scale',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const MediaQuery(
            data: MediaQueryData(
              size: Size(360, 640),
              textScaler: TextScaler.linear(1.5),
            ),
            child: PlaceholderScreen(
              title: 'Tudio പഠന സഹായി / Class 10 Revision',
            ),
          ),
        ),
      );

      expect(find.text('Tudio പഠന സഹായി / Class 10 Revision'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
