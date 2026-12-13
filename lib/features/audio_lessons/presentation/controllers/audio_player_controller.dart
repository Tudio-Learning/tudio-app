import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/app_config.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/storage/local_database/local_outbox.dart';
import '../../../authentication/presentation/controllers/auth_controller.dart';
import '../../data/repositories/draft_audio_playback_repository.dart';
import '../../domain/entities/listening_interval_tracker.dart';
import '../../domain/repositories/audio_playback_repository.dart';

@immutable
class AudioLessonPlayerState {
  const AudioLessonPlayerState({
    this.status = PlayerLifecycleStatus.idle,
    this.lessonId,
    this.lessonTitle,
    this.teacherLabel,
    this.languageCode,
    this.contentVersion,
    this.session,
    this.position = Duration.zero,
    this.duration = const Duration(minutes: 10),
    this.speed = 1.0,
    this.userPaused = false,
    this.uniqueListenedSeconds = 0,
    this.errorMessage,
  });

  final PlayerLifecycleStatus status;
  final String? lessonId;
  final String? lessonTitle;
  final String? teacherLabel;
  final String? languageCode;
  final String? contentVersion;
  final PlaybackSession? session;
  final Duration position;
  final Duration duration;
  final double speed;
  final bool userPaused;
  final int uniqueListenedSeconds;
  final String? errorMessage;

  AudioLessonPlayerState copyWith({
    PlayerLifecycleStatus? status,
    String? lessonId,
    String? lessonTitle,
    String? teacherLabel,
    String? languageCode,
    String? contentVersion,
    PlaybackSession? session,
    bool clearSession = false,
    Duration? position,
    Duration? duration,
    double? speed,
    bool? userPaused,
    int? uniqueListenedSeconds,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AudioLessonPlayerState(
      status: status ?? this.status,
      lessonId: lessonId ?? this.lessonId,
      lessonTitle: lessonTitle ?? this.lessonTitle,
      teacherLabel: teacherLabel ?? this.teacherLabel,
      languageCode: languageCode ?? this.languageCode,
      contentVersion: contentVersion ?? this.contentVersion,
      session: clearSession ? null : (session ?? this.session),
      position: position ?? this.position,
      duration: duration ?? this.duration,
      speed: speed ?? this.speed,
      userPaused: userPaused ?? this.userPaused,
      uniqueListenedSeconds:
          uniqueListenedSeconds ?? this.uniqueListenedSeconds,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final audioPlaybackRepositoryProvider = Provider<AudioPlaybackRepository>((
  ref,
) {
  final config = ref.watch(appConfigProvider);
  if (config.environment.isProduction) {
    throw StateError(
      'DraftAudioPlaybackRepository must not be used in production builds.',
    );
  }
  return DraftAudioPlaybackRepository();
});

class AudioPlayerController extends Notifier<AudioLessonPlayerState> {
  final ListeningIntervalTracker _tracker = ListeningIntervalTracker();
  int _progressRevision = 0;

  @override
  AudioLessonPlayerState build() {
    // Stop playback and reset tracker whenever account logs out or switches.
    ref.watch(authControllerProvider.select((s) => s.accountId));
    _tracker.reset();
    _progressRevision = 0;
    return const AudioLessonPlayerState();
  }

  Future<bool> loadAndPlay({
    required String lessonId,
    required String lessonTitle,
    required String teacherLabel,
    required String languageCode,
    required String contentVersion,
    Duration initialPosition = Duration.zero,
    Duration duration = const Duration(minutes: 10),
  }) async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;

    _tracker.reset();
    state = AudioLessonPlayerState(
      status: PlayerLifecycleStatus.authorizing,
      lessonId: lessonId,
      lessonTitle: lessonTitle,
      teacherLabel: teacherLabel,
      languageCode: languageCode,
      contentVersion: contentVersion,
      position: initialPosition,
      duration: duration,
    );

    final result = await ref
        .read(audioPlaybackRepositoryProvider)
        .startPlaybackSession(
          lessonId: lessonId,
          contentVersion: contentVersion,
        );

    if (coordinator.sessionGeneration != startGen) {
      return false;
    }

    return result.when(
      success: (session) {
        _tracker.startSegment(initialPosition.inSeconds);
        state = state.copyWith(
          status: PlayerLifecycleStatus.playing,
          session: session,
          userPaused: false,
          clearError: true,
        );
        return true;
      },
      failure: (err) {
        state = state.copyWith(
          status: err is AuthException || err is ForbiddenException
              ? PlayerLifecycleStatus.expiredOrRevoked
              : PlayerLifecycleStatus.failed,
          errorMessage: err.userMessage,
        );
        return false;
      },
    );
  }

  Future<void> pause() async {
    if (state.status == PlayerLifecycleStatus.playing) {
      _tracker.endSegment(state.position.inSeconds);
      state = state.copyWith(
        status: PlayerLifecycleStatus.paused,
        userPaused: true,
        uniqueListenedSeconds: _tracker.uniqueListenedSeconds,
      );
      await _enqueueProgress();
    }
  }

  void resume() {
    if (state.session == null) return;
    if (state.status == PlayerLifecycleStatus.paused ||
        state.status == PlayerLifecycleStatus.interrupted) {
      _tracker.startSegment(state.position.inSeconds);
      state = state.copyWith(
        status: PlayerLifecycleStatus.playing,
        userPaused: false,
      );
    }
  }

  /// Updates playback position during active playback.
  void onPositionTick(Duration newPosition) {
    final clamped = newPosition > state.duration ? state.duration : newPosition;
    if (state.status == PlayerLifecycleStatus.playing) {
      _tracker.endSegment(clamped.inSeconds);
      _tracker.startSegment(clamped.inSeconds);
    }
    state = state.copyWith(
      position: clamped,
      uniqueListenedSeconds: _tracker.uniqueListenedSeconds,
    );
  }

  /// Seeking must NOT count skipped audio as listened.
  void seek(Duration target) {
    final clamped = target < Duration.zero
        ? Duration.zero
        : (target > state.duration ? state.duration : target);

    final wasPlaying = state.status == PlayerLifecycleStatus.playing;
    if (wasPlaying) {
      _tracker.endSegment(state.position.inSeconds);
      _tracker.startSegment(clamped.inSeconds);
    }
    state = state.copyWith(
      position: clamped,
      uniqueListenedSeconds: _tracker.uniqueListenedSeconds,
    );
  }

  void setSpeed(double speed) {
    state = state.copyWith(speed: speed);
  }

  /// Renews the active session without creating a competing stream slot or
  /// overriding deliberate user pause.
  Future<bool> renewActiveSession() async {
    final currentSession = state.session;
    if (currentSession == null) return false;

    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;
    final wasUserPaused = state.userPaused;

    final result = await ref
        .read(audioPlaybackRepositoryProvider)
        .renewPlaybackSession(sessionId: currentSession.sessionId);

    if (coordinator.sessionGeneration != startGen) {
      return false;
    }

    return result.when(
      success: (renewed) {
        state = state.copyWith(
          session: renewed,
          status: wasUserPaused ? PlayerLifecycleStatus.paused : state.status,
          userPaused: wasUserPaused,
          clearError: true,
        );
        return true;
      },
      failure: (err) {
        _tracker.cancelActiveSegment();
        state = state.copyWith(
          status: PlayerLifecycleStatus.expiredOrRevoked,
          errorMessage: err.userMessage,
        );
        return false;
      },
    );
  }

  void handleInterruptionBegan() {
    if (state.status == PlayerLifecycleStatus.playing) {
      _tracker.endSegment(state.position.inSeconds);
      state = state.copyWith(
        status: PlayerLifecycleStatus.interrupted,
        uniqueListenedSeconds: _tracker.uniqueListenedSeconds,
      );
    }
  }

  void handleInterruptionEnded() {
    if (state.status == PlayerLifecycleStatus.interrupted &&
        !state.userPaused) {
      _tracker.startSegment(state.position.inSeconds);
      state = state.copyWith(status: PlayerLifecycleStatus.playing);
    }
  }

  Future<void> stop() async {
    final sessionId = state.session?.sessionId;
    _tracker.endSegment(state.position.inSeconds);
    await _enqueueProgress();
    _tracker.reset();
    state = const AudioLessonPlayerState();
    if (sessionId != null) {
      await ref
          .read(audioPlaybackRepositoryProvider)
          .releasePlaybackSession(sessionId: sessionId);
    }
  }

  Future<void> _enqueueProgress() async {
    final lessonId = state.lessonId;
    final accountId = ref.read(authControllerProvider).accountId;
    if (lessonId == null || accountId == null) return;

    _progressRevision++;
    final env = ref.read(appConfigProvider).environment.name;
    await ref
        .read(localOutboxProvider)
        .enqueue(
          OutboxOperation(
            operationId: 'audio-$accountId-$lessonId',
            accountId: accountId,
            environment: env,
            kind: 'audio_listening_progress',
            revision: _progressRevision,
            payload: {
              'lessonId': lessonId,
              'contentVersion': state.contentVersion,
              'uniqueSeconds': _tracker.uniqueListenedSeconds,
              'lastPositionSeconds': state.position.inSeconds,
            },
          ),
        );
  }
}

final audioPlayerControllerProvider =
    NotifierProvider<AudioPlayerController, AudioLessonPlayerState>(
      AudioPlayerController.new,
    );
