import 'package:flutter/foundation.dart';

/// Closed-open listening interval `[startSeconds, endSeconds]` in a lesson.
@immutable
class ListeningInterval {
  const ListeningInterval({
    required this.startSeconds,
    required this.endSeconds,
  }) : assert(startSeconds >= 0 && endSeconds >= startSeconds);

  final int startSeconds;
  final int endSeconds;

  int get length => endSeconds - startSeconds;
}

/// Tracks unique listened seconds while actively playing, excluding seeks,
/// buffering, and replayed overlaps.
class ListeningIntervalTracker {
  final List<ListeningInterval> _merged = [];
  int? _activeStartSeconds;

  List<ListeningInterval> get intervals => List.unmodifiable(_merged);

  int get uniqueListenedSeconds =>
      _merged.fold<int>(0, (sum, item) => sum + item.length);

  void startSegment(int positionSeconds) {
    _activeStartSeconds = positionSeconds < 0 ? 0 : positionSeconds;
  }

  void endSegment(int positionSeconds) {
    final start = _activeStartSeconds;
    _activeStartSeconds = null;
    if (start == null) return;
    final end = positionSeconds < start ? start : positionSeconds;
    if (end > start) {
      _addAndMerge(ListeningInterval(startSeconds: start, endSeconds: end));
    }
  }

  void cancelActiveSegment() {
    _activeStartSeconds = null;
  }

  void reset() {
    _activeStartSeconds = null;
    _merged.clear();
  }

  void _addAndMerge(ListeningInterval next) {
    _merged.add(next);
    _merged.sort((a, b) => a.startSeconds.compareTo(b.startSeconds));

    final result = <ListeningInterval>[];
    for (final current in _merged) {
      if (result.isEmpty || result.last.endSeconds < current.startSeconds) {
        result.add(current);
      } else {
        final prev = result.removeLast();
        result.add(
          ListeningInterval(
            startSeconds: prev.startSeconds,
            endSeconds: current.endSeconds > prev.endSeconds
                ? current.endSeconds
                : prev.endSeconds,
          ),
        );
      }
    }
    _merged
      ..clear()
      ..addAll(result);
  }
}
