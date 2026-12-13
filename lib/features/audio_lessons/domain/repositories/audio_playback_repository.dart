import 'package:flutter/foundation.dart';

import '../../../../core/network/api_result.dart';

enum PlayerLifecycleStatus {
  idle,
  authorizing,
  loadingOrBuffering,
  playing,
  paused,
  seeking,
  completed,
  interrupted,
  expiredOrRevoked,
  failed,
}

@immutable
class PlaybackSession {
  const PlaybackSession({
    required this.sessionId,
    required this.lessonId,
    required this.contentVersion,
    required this.authorizedUri,
    required this.expiresAtUtc,
  });

  final String sessionId;
  final String lessonId;
  final String contentVersion;
  final Uri authorizedUri;
  final DateTime expiresAtUtc;
}

/// Backend playback-session & same-session token renewal contract.
abstract interface class AudioPlaybackRepository {
  Future<ApiResult<PlaybackSession>> startPlaybackSession({
    required String lessonId,
    required String contentVersion,
  });

  /// Renews an existing [sessionId] without consuming a new stream slot.
  Future<ApiResult<PlaybackSession>> renewPlaybackSession({
    required String sessionId,
  });

  Future<ApiResult<void>> releasePlaybackSession({required String sessionId});
}
