import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_audio_timeline.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppAudioTimeline', () {
    testWidgets('renders labels, handles empty/out-of-range data, and seeks', (
      tester,
    ) async {
      double? seekValue;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppAudioTimeline(
              amplitudes: const [-0.2, 0.5, 1.8],
              progress: 1.5,
              elapsedLabel: '03:15',
              totalLabel: '08:40',
              onSeek: (value) => seekValue = value,
            ),
          ),
        ),
      );

      expect(find.text('03:15'), findsOneWidget);
      expect(find.text('08:40'), findsOneWidget);

      await tester.tap(find.byType(GestureDetector));
      expect(seekValue, isNotNull);
      expect(seekValue, inInclusiveRange(0.0, 1.0));

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppAudioTimeline(
              amplitudes: [],
              progress: -0.5,
              elapsedLabel: '00:00',
              totalLabel: '00:00',
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
    });
  });
}
