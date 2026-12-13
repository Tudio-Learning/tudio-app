# Architecture — Tudio App

## 1. Overview
`tudio-app` (`tudio_app`) uses a **feature-first, layered architecture** designed for an audio-first, bilingual (English + Malayalam) Kerala syllabus learning application.

```text
lib/
├── main.dart            # Minimal entry point
├── bootstrap.dart       # Ordered init, error handling, ProviderScope
├── app/                 # App widget, config, feature flags, router, lifecycle
├── core/                # Shared infrastructure (network, storage, media, security)
├── design_system/       # Neutral tokens, typography, theme, shared components
├── l10n/                # AppLocalizations (en, ml)
└── features/            # Feature modules (only needed layers per feature)
```

## 2. Dependency Direction
- **Presentation** (`controllers`, `screens`, `widgets`) → **Application / Domain** (`usecases`, `entities`, `repositories` interfaces) ← **Data** (`dto`, `datasources`, `repositories` implementations).
- Screens and widgets **must not** call Dio, `SecureStorageService`, or `LocalDatabase` directly.
- Repositories and domain services **must not** hold `BuildContext`.

## 3. State Management & Routing
- **Riverpod (`flutter_riverpod` 3.x)** manages dependency injection and feature state (`AuthController`, `ProfileController`, `CatalogController`, `AudioPlayerController`, `NotesController`, `DownloadsController`, `TestAttemptController`, `DailyGkController`).
- **GoRouter (`go_router` 18.x)** manages declarative routing, the five-tab shell (`Home`, `Learn`, `Tests`, `Explore`, `Profile`), route guards (`evaluateRouteRedirect`), and deep-link allowlisting (`DeepLinkValidator`).
- **Session & Production Safety**: `SessionCoordinator` enforces `sessionGeneration` and single-flight refresh; `AppEnvironment.production` rejects all `Mock*` and `Draft*` fixture repositories.

## 4. Storage & Network Boundaries
- `ApiClient` (`DioApiClient`) wraps HTTP requests into typed `ApiResult<T>` (`ApiSuccess` / `ApiFailure`) and maps errors to `AppException`.
- `RedactingLoggingInterceptor` logs only in development and redacts tokens, OTPs, phone numbers, and signed URLs via `LogRedactor`.
- `SecureStorageService` stores session tokens and offline license metadata.
- `PreferencesService` stores only non-sensitive UI preferences.
- `LocalDatabase` is an abstraction pending Drift/SQLite or Isar selection; `LocalOutbox` (`OutboxSyncService`) provides account/environment-scoped queued sync with revision-safe acknowledgements.

## 5. Media & Offline Boundaries
- **Audio**: `AudioPlayerService` and `AudioProgressTracker` (to be backed by `just_audio` + `audio_service`).
- **Notes/PDF**: `NotesViewerService` with server-supplied watermark model (no client-side claim of screenshot prevention).
- **Downloads**: `DownloadManager` with `OfflineLicense` expiry and online revalidation boundary.
- **Video (June 2027)**: `VideoPlayerService` feature-flagged boundary only; vendor/DRM selection pending.

## 6. Release Phases & Feature Flags
- **February 10, 2027**: Free Class 10 revision (audio, notes, chapter/subject tests, Daily GK, progress, downloads). Subscriptions, payments, video lessons, Classes 8–12, multi-syllabus, and stream selection are disabled by default.
- **June 1, 2027**: Paid expansion for Classes 8–12, multiple syllabuses, academic-year enrollment, stream selection, subscriptions, payments, and protected video.
