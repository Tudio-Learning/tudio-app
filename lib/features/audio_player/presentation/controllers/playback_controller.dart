import 'dart:async';

import 'package:flutter/foundation.dart';

/// Allowed playback speeds cycled by the speed pill.
const List<double> kPlaybackSpeeds = [0.75, 1.0, 1.25, 1.5, 2.0];

/// Formats playback speed cleanly (`1×`, `1.25×`, `0.75×`, `1.5×`, `2×`).
String formatPlaybackSpeed(double speed) {
  if (speed == speed.roundToDouble()) {
    return '${speed.toInt()}×';
  }
  return '$speed×';
}

@immutable
class PlaybackState {
  const PlaybackState({
    required this.position,
    required this.duration,
    required this.isPlaying,
    required this.speed,
  });

  final Duration position;
  final Duration duration;
  final bool isPlaying;
  final double speed;

  double get progress {
    if (duration.inMilliseconds <= 0) return 0;
    return (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0);
  }

  PlaybackState copyWith({
    Duration? position,
    Duration? duration,
    bool? isPlaying,
    double? speed,
  }) {
    return PlaybackState(
      position: position ?? this.position,
      duration: duration ?? this.duration,
      isPlaying: isPlaying ?? this.isPlaying,
      speed: speed ?? this.speed,
    );
  }
}

/// Abstract playback controller so UI and tests are decoupled from audio SDKs.
abstract interface class PlaybackController implements Listenable {
  PlaybackState get state;
  void play();
  void pause();
  void toggle();
  void seekTo(Duration position);
  void setSpeed(double speed);
  void cycleSpeed();
  void dispose();
}

/// Timer-driven implementation used until a real audio package (`just_audio`)
/// is approved and added to `pubspec.yaml`.
class TimerPlaybackController extends ChangeNotifier
    implements PlaybackController {
  TimerPlaybackController({
    required Duration duration,
    Duration initialPosition = Duration.zero,
    double initialSpeed = 1.0,
    bool autoPlay = false,
    DateTime Function()? clock,
    this.tickInterval = const Duration(milliseconds: 200),
  }) : _clock = clock ?? DateTime.now,
       _state = PlaybackState(
         position: _clampDuration(initialPosition, duration),
         duration: duration,
         isPlaying: false,
         speed: initialSpeed,
       ) {
    if (autoPlay) {
      play();
    }
  }

  final DateTime Function() _clock;
  final Duration tickInterval;

  PlaybackState _state;
  Timer? _timer;
  DateTime? _lastTick;
  bool _disposed = false;

  static Duration _clampDuration(Duration value, Duration max) {
    if (value < Duration.zero) return Duration.zero;
    if (value > max) return max;
    return value;
  }

  @override
  PlaybackState get state => _state;

  @override
  void play() {
    if (_disposed || _state.isPlaying) return;
    if (_state.position >= _state.duration) {
      _state = _state.copyWith(position: Duration.zero);
    }
    _lastTick = _clock();
    _state = _state.copyWith(isPlaying: true);
    _timer?.cancel();
    _timer = Timer.periodic(tickInterval, (_) => _onTick());
    notifyListeners();
  }

  @override
  void pause() {
    if (_disposed || !_state.isPlaying) return;
    _advanceFromClock();
    _timer?.cancel();
    _timer = null;
    _lastTick = null;
    _state = _state.copyWith(isPlaying: false);
    notifyListeners();
  }

  @override
  void toggle() {
    if (_state.isPlaying) {
      pause();
    } else {
      play();
    }
  }

  @override
  void seekTo(Duration position) {
    if (_disposed) return;
    final clamped = _clampDuration(position, _state.duration);
    _lastTick = _state.isPlaying ? _clock() : null;
    _state = _state.copyWith(position: clamped);
    notifyListeners();
  }

  @override
  void setSpeed(double speed) {
    if (_disposed) return;
    if (_state.isPlaying) {
      _advanceFromClock();
    }
    _state = _state.copyWith(speed: speed);
    notifyListeners();
  }

  @override
  void cycleSpeed() {
    final currentIndex = kPlaybackSpeeds.indexOf(_state.speed);
    final nextIndex = (currentIndex + 1) % kPlaybackSpeeds.length;
    setSpeed(kPlaybackSpeeds[nextIndex]);
  }

  /// Exposed for deterministic tests using an injectable clock.
  void tickNow() => _onTick();

  void _onTick() {
    if (_disposed || !_state.isPlaying) return;
    _advanceFromClock();
    if (_state.position >= _state.duration) {
      _timer?.cancel();
      _timer = null;
      _lastTick = null;
      _state = _state.copyWith(position: _state.duration, isPlaying: false);
    }
    notifyListeners();
  }

  void _advanceFromClock() {
    final now = _clock();
    final previous = _lastTick;
    _lastTick = now;
    if (previous == null) return;
    final elapsedMs = now.difference(previous).inMilliseconds;
    if (elapsedMs <= 0) return;
    final addedMs = (elapsedMs * _state.speed).round();
    final next = _clampDuration(
      _state.position + Duration(milliseconds: addedMs),
      _state.duration,
    );
    _state = _state.copyWith(position: next);
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _timer?.cancel();
    _timer = null;
    super.dispose();
  }
}
