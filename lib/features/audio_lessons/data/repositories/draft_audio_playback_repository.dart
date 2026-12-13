import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/api_result.dart';
import '../../domain/repositories/audio_playback_repository.dart';

/// Explicit development-only fixture for audio playback authorization.
/// Must NOT be used in `AppEnvironment.production`.
class DraftAudioPlaybackRepository implements AudioPlaybackRepository {
  PlaybackSession? _active;

  @override
  Future<ApiResult<PlaybackSession>> startPlaybackSession({
    required String lessonId,
    required String contentVersion,
  }) async {
    final now = DateTime.now().toUtc();
    _active = PlaybackSession(
      sessionId: 'audio-sess-$lessonId',
      lessonId: lessonId,
      contentVersion: contentVersion,
      authorizedUri: Uri.parse(
        'https://media.tudio.example.com/audio/$lessonId',
      ),
      expiresAtUtc: now.add(const Duration(minutes: 10)),
    );
    return ApiSuccess(_active!);
  }

  @override
  Future<ApiResult<PlaybackSession>> renewPlaybackSession({
    required String sessionId,
  }) async {
    final current = _active;
    if (current == null || current.sessionId != sessionId) {
      return const ApiFailure(
        AuthException(userMessage: 'Playback session expired.'),
      );
    }
    _active = PlaybackSession(
      sessionId: current.sessionId,
      lessonId: current.lessonId,
      contentVersion: current.contentVersion,
      authorizedUri: current.authorizedUri,
      expiresAtUtc: DateTime.now().toUtc().add(const Duration(minutes: 10)),
    );
    return ApiSuccess(_active!);
  }

  @override
  Future<ApiResult<void>> releasePlaybackSession({
    required String sessionId,
  }) async {
    if (_active?.sessionId == sessionId) {
      _active = null;
    }
    return const ApiSuccess(null);
  }
}
