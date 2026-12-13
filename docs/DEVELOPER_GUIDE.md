# Developer Guide — Tudio App (`tudio-app`)

This guide defines the mandatory workflow, architecture rules, and quality checks for every developer working on `tudio-app`.

---

## 1. Prerequisites & Setup
- **Flutter SDK**: `3.50.0` (channel `stable`)
- **Dart SDK**: `3.14.0`
- **Install dependencies**:
  ```bash
  flutter pub get
  ```
- **Run locally (development)**:
  ```bash
  flutter run --dart-define-from-file=config.example.json
  ```
  > Never commit `.env`, `config.local.json`, keystores, provisioning profiles, or Firebase config files. See [ENVIRONMENTS.md](ENVIRONMENTS.md).

---

## 2. Git Branching & CI/CD Workflow
- **`main`**: Production-ready releases only (PR + approval + CI required).
- **`develop`**: Staging/integration branch (PR + CI required).
- **`feature/<short-name>`**: New features.
- **`fix/<short-name>`**: Bug fixes.
- **`hotfix/<short-name>`**: Urgent production fixes.

### Automated GitHub Actions
- Every push to `feature/**`, `fix/**`, and `develop` triggers [android-staging.yml](../.github/workflows/android-staging.yml), which builds and uploads an unsigned debug/staging APK artifact (`tudio-android-staging-apk`).
- Every PR and push to `develop` or `main` triggers [ci.yml](../.github/workflows/ci.yml) (`dart format`, `flutter analyze`, `flutter test --coverage`) and [dependency-review.yml](../.github/workflows/dependency-review.yml).

### Commit Message Convention
Use conventional prefixes:
- `feat: add chapter audio lesson list`
- `fix: restore playback resume position`
- `test: cover otp verification errors`
- `docs: update developer guide`

---

## 3. Architecture Rules (Must Follow)
`tudio-app` uses a **feature-first, layered architecture** ([ARCHITECTURE.md](ARCHITECTURE.md)):

1. **No direct infrastructure calls in UI**: Screens and widgets must **never** import or call `Dio`, `FlutterSecureStorage`, `SharedPreferences`, or `LocalDatabase` directly. Always go through Riverpod controllers/providers and repository contracts.
2. **SDK & Material import**: Target Flutter `3.50.0` / Dart `3.14.0`. Use `package:material_ui/material_ui.dart` for Material widgets.
3. **No `Mock*`/`Draft*` in production**: Fixture repositories must throw `StateError` when `AppConfig.environment.isProduction` is true.
4. **Session & Outbox Isolation**: Use `SessionCoordinator` (`sessionGeneration` + single-flight refresh) and `LocalOutbox` (account-scoped, revision-safe ACKs) so stale responses never leak across logout or account switches.
5. **Typed errors only**: Map failures to `AppException` and return `ApiResult<T>`. Never swallow exceptions or display raw server errors to students.
6. **Core Learning Invariants**: Preserve `ListeningIntervalTracker` (no seek inflation), owner-bound PDFs (no unwatermarked fallback), `OfflineGrantValidator` (clock-rollback & path-traversal checks), `TestAttemptController` (no answer keys, revision-tagged autosave, idempotent submit reconciliation), and `DeepLinkValidator`.
7. **Backend is source of truth**: Authentication, academic-year enrollment (June 1 – April 10), stream-change windows, test scoring, payments, and content entitlements are enforced by the NestJS backend—never trust client-only flags as authorization.

---

## 4. Release Phases & Feature Flags
All flags live in [feature_flags.dart](../lib/app/config/feature_flags.dart):

- **February 10, 2027 (Free Class 10 Revision)**:
  - Enabled: `class10FreeRevision`, `audioLessons`, `notes`, `chapterMockTests`, `subjectRevisionTests`, `dailyGk`, `downloads`.
  - Disabled: `videoLessons`, `subscriptions`, `payments`, `classes8To12`, `multipleSyllabuses`, `streamSelection`.
- **June 1, 2027 (Paid Classes 8–12 Expansion)**:
  - Never enable June-only flags in February builds. Keep June routes behind their feature flags.

---

## 5. Adding or Implementing a Screen
1. Check [ROUTE_REGISTRY.md](ROUTE_REGISTRY.md) and [route_names.dart](../lib/app/router/route_names.dart) — all 70 routes are already registered.
2. Replace the corresponding `PlaceholderScreen` in [app_router.dart](../lib/app/router/app_router.dart) only when implementing that screen's approved Stitch/Figma design.
3. Use tokens from `lib/design_system/` (`AppColors`, `AppSpacing`, `AppRadius`, `AppTypography`, `AppTheme`) — do not hardcode random colors or spacing.
4. **Bilingual support**: Test both English and Malayalam text, including wrapping and `1.5x` text scaling.
5. **Accessibility**: Use `const` constructors where possible, ensure `48dp` minimum touch targets, and add `Semantics` labels for icon-only controls.

---

## 6. Security & Privacy Checklist
- Store tokens and offline license metadata in `SecureStorageService` (`flutter_secure_storage`), **never** in `PreferencesService`.
- Never log OTPs, tokens, phone numbers, signed media URLs, or student PII (`LogRedactor` handles HTTP headers/bodies in dev).
- Never include student PII in analytics events or crash breadcrumbs.
- Do not claim Flutter client controls alone prevent screenshots or provide DRM.

---

## 7. Mandatory Pre-PR Verification
Run these commands locally before pushing or opening a PR:
```bash
dart format .
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```
All three must pass with zero formatting diffs, zero analyzer issues, and 100% passing tests. Also update [implementation/status.md](implementation/status.md) and [implementation/verification.md](implementation/verification.md) at the end of every phase.
