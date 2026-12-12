/// June 2027 feature-flagged video playback boundary.
///
/// Vendor and DRM selection (e.g., Widevine / FairPlay) is explicitly pending.
/// Do not implement or claim DRM protection until a vendor is selected and
/// verified on real Android and iOS devices.
abstract interface class VideoPlayerService {
  Future<void> prepare({required String contentId});
  Future<void> play();
  Future<void> pause();
  Future<void> dispose();
}
