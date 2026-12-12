# Testing Strategy — Tudio App

## Directory Structure
- `test/app/`: App bootstrap and GoRouter guard/route smoke tests.
- `test/core/`: Network (`ApiResult`), secure storage, and log redaction tests.
- `test/features/`: Feature controller and repository tests.
- `test/design_system/`: Theme, accessibility semantics, and English/Malayalam text rendering tests.
- `integration_test/`: End-to-end journey placeholders (device/emulator + backend required for full journeys).

## Local Commands
```bash
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

## CI Checks
- Pull requests to `develop` and `main` run formatting, `flutter analyze`, `flutter test --coverage`, and dependency review.

## Platform-Only & Release Matrix
- **Audio background playback / media session**: Requires physical Android/iOS device testing.
- **Offline downloads & license expiry**: Requires real storage & network-toggle testing on device.
- **Video DRM (June 2027)**: Must be validated on physical Android (Widevine) and iOS (FairPlay) devices before launch.
- **Performance Plan**: Measure cold-start time, frame jank during chapter/audio scrolling, and memory usage on low-RAM Android devices once real screens and content are implemented. Do not assume synthetic test results reflect device performance.
