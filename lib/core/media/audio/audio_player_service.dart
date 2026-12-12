import 'package:flutter/foundation.dart';

enum AudioPlaybackStatus { idle, loading, playing, paused, completed, error }

@immutable
class AudioTrack {
  const AudioTrack({
    required this.id,
    required this.title,
    required this.chapterId,
    required this.languageCode,
    this.teacherVoiceId,
    this.duration = Duration.zero,
  });

  final String id;
  final String title;
  final String chapterId;
  final String languageCode;
  final String? teacherVoiceId;
  final Duration duration;
}

@immutable
class AudioPlaybackState {
  const AudioPlaybackState({
    required this.status,
    this.currentTrack,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.speed = 1.0,
    this.queue = const [],
  });

  final AudioPlaybackStatus status;
  final AudioTrack? currentTrack;
  final Duration position;
  final Duration duration;
  final double speed;
  final List<AudioTrack> queue;
}

/// Audio playback integration boundary (to be backed by `just_audio` +
/// `audio_service` for background playback and media session controls).
abstract interface class AudioPlayerService {
  Stream<AudioPlaybackState> watchPlaybackState();
  Future<void> loadQueue(
    List<AudioTrack> tracks, {
    int initialIndex = 0,
    Duration initialPosition = Duration.zero,
  });
  Future<void> play();
  Future<void> pause();
  Future<void> seek(Duration position);
  Future<void> setSpeed(double speed);
  Future<void> stop();
  Future<void> dispose();
}

/// Progress tracking boundary for audio lessons.
abstract interface class AudioProgressTracker {
  Future<void> saveResumePosition({
    required String lessonId,
    required Duration position,
    required bool isCompleted,
  });
}
