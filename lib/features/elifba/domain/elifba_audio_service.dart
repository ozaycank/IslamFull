/// Abstraction for future verified studio audio recitations of ElifBa letters
/// and reading examples.
///
/// The initial release intentionally ships without bundled audio because no
/// licensed, verified Arabic recitation recordings or audio packages are part
/// of the project. Every letter and example still exposes a stable
/// [audioAssetKey] so verified audio can be plugged in later without changing
/// domain models or UI widgets.
abstract class ElifbaAudioService {
  const ElifbaAudioService();

  /// Whether verified audio playback is available on this build.
  bool get isAvailable;

  /// Plays the verified audio asset matching [audioAssetKey], if available.
  Future<void> play(String audioAssetKey);

  /// Stops any active playback.
  Future<void> stop();
}

/// Default v1 implementation indicating that verified audio is not bundled yet.
class UnavailableElifbaAudioService extends ElifbaAudioService {
  const UnavailableElifbaAudioService();

  @override
  bool get isAvailable => false;

  @override
  Future<void> play(String audioAssetKey) async {}

  @override
  Future<void> stop() async {}
}
