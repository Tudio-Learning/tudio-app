# Scaffold Audit — `tudio-app`

**Audit Date**: 2026-12-13  
**Repository**: `d:\Tudio\tudio-app` (`main` branch, `origin` -> `https://github.com/Tudio-Learning/tudio-app.git`)  
**Git Status at Audit Start**: Clean on `main` except untracked `docs/plans/` (`Tudio-App-Master-Prompt.md`, `Tudio-App-Phase-Prompts.md`, `Tudio-App-Prompt-Guide.md`). Note: `Tudio-App-Scaffold-Audit-Checklist.md` was not present in `docs/plans/`.

---

## 1. SDK, Tooling & Packages
- **Flutter SDK**: `3.50.0` (channel `stable`)
- **Dart SDK**: `3.14.0` (`environment.sdk: ^3.14.0`)
- **Dependencies (`pubspec.yaml` + `pubspec.lock`)**:
  - `flutter_riverpod: ^3.5.0` (State management & DI)
  - `go_router: ^18.2.0` (Declarative routing & 5-tab `StatefulShellRoute`)
  - `dio: ^5.11.1` (HTTP client)
  - `flutter_secure_storage: ^11.2.0` (Encrypted token/license storage)
  - `shared_preferences: ^2.5.6` (Non-sensitive preferences)
  - `connectivity_plus: ^7.3.2` (Network hint)
  - `material_ui: ^1.1.0`, `flutter_localizations` (SDK)
  - Dev: `flutter_lints: ^6.0.0`, `mocktail: ^1.0.5`, `integration_test` (SDK)
- **Linting (`analysis_options.yaml`)**: `flutter_lints` + strict type-safety (`strict-casts`, `strict-inference`, `strict-raw-types`) + 17 strict lints.

## 2. Native Configuration & App Identity
- **Android (`android/app/build.gradle.kts`, `AndroidManifest.xml`)**:
  - `applicationId`: `com.tudio.app.tudio_app` (preserved)
  - `namespace`: `com.tudio.app.tudio_app`
  - `compileSdk` / `minSdk` / `targetSdk`: `flutter.*` defaults
  - `compileOptions` / `kotlin.jvmTarget`: Java 17
  - Release signing: currently `signingConfigs.getByName("debug")` (placeholder until release keystore is configured)
  - Known Windows build issue: `:shared_preferences_android:compileDebugKotlin` failed with Kotlin incremental cache lock when building APK on Windows.
- **iOS (`ios/Runner/Info.plist`, `Runner.xcodeproj`)**:
  - `CFBundleDisplayName`: `Tudio App`, `CFBundleName`: `tudio_app`
  - `CFBundleIdentifier`: `$(PRODUCT_BUNDLE_IDENTIFIER)`
  - Background audio modes (`UIBackgroundModes`) not yet configured.
  - Host OS is Windows; macOS/Xcode toolchain unavailable for iOS builds.

## 3. Feature & Architecture Classification (Keep / Repair / Extend)

| Area | Status | Evidence | Action |
|---|---|---|---|
| App bootstrap & config | Working (needs prod guard) | `lib/bootstrap.dart`, `lib/app/config/` | **Keep & Extend**: enforce non-mock production guard & session generation |
| Routing & 70 screens | Placeholder (all 70 registered) | `lib/app/router/`, `PlaceholderScreen` | **Keep & Extend**: wire destination intent & feature screens incrementally |
| Design system | Starter tokens & theme | `lib/design_system/` | **Keep**: refine with approved Stitch/Figma tokens when provided |
| Localization (`en`, `ml`) | Partial (delegates only) | `lib/app/app.dart` | **Extend (Phase 1)**: add `AppLocalizations` for `en` and `ml` |
| Network & error mapping | Partial | `lib/core/network/dio_client.dart` | **Keep & Extend**: add single-flight refresh, retry/backoff, correlation ID |
| Storage & local DB | Partial (`UnconfiguredLocalDatabase`) | `lib/core/storage/` | **Extend (Phase 1/6)**: select transactional SQLite/Drift & outbox |
| Media (audio/PDF/downloads/video) | Interfaces only | `lib/core/media/` | **Extend (Phase 1 spikes -> 4/5/6)** |
| Auth, Profile, Catalog, Tests, GK, Billing | Interfaces / `MockHomeRepository` only | `lib/features/` | **Extend (Phases 2–11)** |
| Tests & CI | 14 unit/widget tests passing; 7 workflows | `test/`, `.github/workflows/` | **Keep & Extend** |

## 4. Missing External Inputs (Blockers for Live Integration, Not Local Work)
1. **Backend OpenAPI / API Contracts**: No `tudio-backend` repo or OpenAPI spec present in workspace.
2. **Product Policy Values**: Confirmed device limit, active stream limit, offline license expiry duration, April 11–May 31 access policy, minimum teacher voices, and guardian-consent age/retention rules.
3. **Design Assets**: Approved Stitch/Figma tokens and Malayalam/English font files (`assets/fonts/`).
4. **Provider Credentials & Tooling**: Signing keystores/profiles, Firebase/Sentry credentials, macOS/Xcode for iOS, and physical Android/iOS test devices.
