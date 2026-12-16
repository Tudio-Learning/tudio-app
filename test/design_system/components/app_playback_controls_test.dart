import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_playback_controls.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppPlaybackControls', () {
    testWidgets('fires all transport callbacks and toggles play/pause icon', (
      tester,
    ) async {
      var playCount = 0;
      var prevCount = 0;
      var nextCount = 0;
      var downloadCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppPlaybackControls(
              isPlaying: false,
              onPlayPause: () => playCount++,
              onPrevious: () => prevCount++,
              onNext: () => nextCount++,
              onDownload: () => downloadCount++,
              playPauseSemanticsLabel: 'Play',
              previousSemanticsLabel: 'Previous',
              nextSemanticsLabel: 'Next',
              downloadSemanticsLabel: 'Download',
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.play_arrow), findsOneWidget);
      expect(find.byIcon(Icons.pause), findsNothing);

      await tester.tap(find.bySemanticsLabel('Previous'));
      await tester.tap(find.bySemanticsLabel('Play'));
      await tester.tap(find.bySemanticsLabel('Next'));
      await tester.tap(find.bySemanticsLabel('Download'));

      expect(prevCount, 1);
      expect(playCount, 1);
      expect(nextCount, 1);
      expect(downloadCount, 1);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppPlaybackControls(
              isPlaying: true,
              onPlayPause: () {},
              onPrevious: () {},
              onNext: () {},
              onDownload: () {},
              playPauseSemanticsLabel: 'Pause',
              previousSemanticsLabel: 'Previous',
              nextSemanticsLabel: 'Next',
              downloadSemanticsLabel: 'Download',
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.pause), findsOneWidget);
    });
  });
}
