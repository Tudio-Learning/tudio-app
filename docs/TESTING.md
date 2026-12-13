# Testing Strategy — Tudio App

## Directory Structure
- `test/app/`: App bootstrap and GoRouter guard/route smoke tests (all 70 routes).
- `test/core/`: Network (`ApiResult`), `SecureStorageService`, `LogRedactor`, `SessionCoordinator`, and `LocalOutbox` tests.
- `test/features/`: Feature controller and domain invariant tests (`authentication`, `profile`, `home`, `curriculum`, `audio_lessons`, `notes`, `downloads`, `assessments`, `daily_gk`).
- `test/design_system/`: Theme, accessibility semantics, and English/Malayalam text rendering tests.
- `test/l10n/`: `AppLocalizations` (`en` / `ml`) tests.
- `test/security/`: February 2027 flag defaults and production fixture-rejection tests across all 9 repositories.
- `integration_test/`: End-to-end journey placeholders (device/emulator + backend required for full journeys).

## Local Commands
```bash
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```
Current local suite: **57 / 57** unit/widget tests passing (local fixture evidence only; see [implementation/verification.md](implementation/verification.md)).

## CI Checks
- Pull requests to `develop` and `main` run formatting, `flutter analyze`, `flutter test --coverage`, and dependency review.
- Pushes to `feature/**`, `fix/**`, and `develop` build and upload an unsigned Android staging APK artifact.

## Platform-Only & Release Matrix
See [device-test-matrix.md](device-test-matrix.md) and [performance-baseline.md](performance-baseline.md) for separate Android/iOS physical-device gates (background audio, personalized PDF memory, encrypted offline playback, TalkBack/VoiceOver, and June 2027 DRM/billing).
