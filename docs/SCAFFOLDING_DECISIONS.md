# Scaffolding Decisions

> **Note**: This document records the initial scaffold decisions. For ongoing Phases 0–9 architectural decisions and open gates, see [implementation/decisions.md](implementation/decisions.md) and [scaffold-audit.md](scaffold-audit.md).

## 1. Repository Condition Before Changes
- **Directory**: `d:\Tudio\tudio-app`
- **State**: Empty directory, not a Git repository.
- **Action Taken**: Initialized Flutter project directly in the root directory (`flutter create . --project-name tudio_app --platforms=android,ios --org com.tudio.app`) and initialized Git (`git init`, default branch `main`).

## 2. Naming: `tudio-app` vs `tudio_app`
- Per user instruction, the project/repository is named `tudio-app` (replacing `student-app`).
- Dart package naming requires valid lowercase snake_case identifiers, so `pubspec.yaml` uses `name: tudio_app`.
- Android/iOS application ID / bundle ID uses placeholder `com.tudio.app` (pending final store/bundle approval).

## 3. Existing Files Preserved
- Repository was empty prior to initialization; standard Flutter-generated `android/`, `ios/`, and platform runners were preserved and extended.

## 4. Flutter and Dart SDK Versions
- **Flutter**: `3.50.0` (channel `stable`)
- **Dart**: `3.14.0` (`environment.sdk: ^3.14.0`)
- Note: SDK was not upgraded; the installed team environment version is documented and pinned.

## 5. Packages Added and Compatibility
All packages were resolved and verified compatible with Flutter `3.50.0` / Dart `3.14.0`:
- `flutter_riverpod: ^3.5.0` — State management and dependency injection.
- `go_router: ^18.2.0` — Declarative routing, shell navigation, and route guards.
- `dio: ^5.11.1` — HTTP client with interceptor support.
- `flutter_secure_storage: ^11.2.0` — Encrypted storage for auth tokens and session credentials.
- `shared_preferences: ^2.5.6` — Non-sensitive user preferences (e.g., locale, onboarding flags).
- `connectivity_plus: ^7.3.2` — Network connectivity monitoring (paired with real request error handling).
- `flutter_localizations` (SDK) — Bilingual Malayalam (`ml`) and English (`en`) localization foundation.
- `mocktail: ^1.0.5` (dev) — Mocking in unit and widget tests.
- `integration_test` (SDK, dev) — End-to-end integration test runner.

### Deferred / Boundary-Only Packages
The following are intentionally represented as **interfaces/boundaries** in `lib/core/` rather than concrete vendor SDKs at this scaffolding stage:
- **Local database**: `LocalDatabase` abstraction created first; Drift/SQLite or Isar to be selected after offline schema validation.
- **Audio playback**: `AudioPlayerService` boundary created; `just_audio` + `audio_service` to be wired in the audio implementation phase.
- **PDF / Notes viewer**: `NotesViewerService` boundary created; maintained PDF viewer package to be selected.
- **Downloads**: `DownloadManager` boundary created; resumable background download package to be selected.
- **Video / DRM (June 2027)**: `VideoPlayerService` feature-flagged boundary only; vendor & DRM selection pending.
- **Payments / Subscriptions (June 2027)**: No payment SDK added in this scaffold.
- **Push Notifications & Crash Reporting**: `PushNotificationService` and `CrashReporter` boundaries created without Firebase/Sentry credentials.
- **Code Generation (`freezed`, `json_serializable`, `build_runner`)**: Not required for initial scaffold; can be added when API DTOs are finalized.

## 6. Decisions Requiring Team Approval
1. **Package / Bundle Identifiers**: Confirm `com.tudio.app` for Android `applicationId` and iOS `CFBundleIdentifier`.
2. **Typography / Fonts**: Approved Malayalam + English font families (e.g., Noto Sans Malayalam / Manjari / Inter) to be added to `assets/fonts/`.
3. **Design Tokens**: Neutral starter tokens in `lib/design_system/tokens/` are placeholders pending approved Stitch/Figma design tokens.
4. **Local Database Engine**: Approve Drift (SQLite) vs Isar for offline curriculum, GK, and test caching.
5. **PDF Viewer & Resumable Downloader**: Approve specific packages after Android/iOS license & memory testing.
6. **Backend API Contract & Auth**: Confirm NestJS base URLs, OTP flow, and token refresh contract.
7. **Legal & Compliance**: Provide approved Privacy Policy URL, Terms & Conditions URL, Account Deletion flow, and guardian consent policy.
8. **Academic Rules**: Confirm exact stream-change window policy, device limits, and offline license expiry duration.
