import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/features/audio_lessons/domain/entities/listening_interval_tracker.dart';

void main() {
  test(
    'merges overlapping and replayed listening intervals without inflation',
    () {
      final tracker = ListeningIntervalTracker();

      // Listen 0..30s
      tracker.startSegment(0);
      tracker.endSegment(30);
      expect(tracker.uniqueListenedSeconds, 30);

      // Rewind to 10s and replay to 25s (fully overlapped)
      tracker.startSegment(10);
      tracker.endSegment(25);
      expect(tracker.uniqueListenedSeconds, 30);

      // Seek to 50s and listen 50..65s (skip 30..50s not counted)
      tracker.startSegment(50);
      tracker.endSegment(65);
      expect(tracker.uniqueListenedSeconds, 45);
    },
  );
}
