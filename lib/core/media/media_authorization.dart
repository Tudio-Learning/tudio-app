import 'package:flutter/foundation.dart';

import '../network/api_result.dart';

/// Server-issued short-lived authorization for protected media playback or
/// notes viewing.
///
/// Security rule: Never log [authorizedUri] or token values.
@immutable
class MediaAuthorization {
  const MediaAuthorization({
    required this.contentId,
    required this.authorizedUri,
    required this.expiresAtUtc,
  });

  final String contentId;
  final Uri authorizedUri;
  final DateTime expiresAtUtc;

  bool get isExpired => DateTime.now().toUtc().isAfter(expiresAtUtc);
}

abstract interface class MediaAuthorizationService {
  Future<ApiResult<MediaAuthorization>> requestAuthorization({
    required String contentId,
    required String mediaType,
  });
}
