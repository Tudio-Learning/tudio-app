# Tudio App (`tudio-app`) — Agent & Developer Rules

Always follow these rules when working in `d:\Tudio\tudio-app`:

1. **Follow Project Docs & Status Tracking**:
   - Read [docs/DEVELOPER_GUIDE.md](docs/DEVELOPER_GUIDE.md), [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md), and [docs/ROUTE_REGISTRY.md](docs/ROUTE_REGISTRY.md).
   - Check [docs/implementation/status.md](docs/implementation/status.md), [docs/implementation/decisions.md](docs/implementation/decisions.md), [docs/scaffold-audit.md](docs/scaffold-audit.md), [docs/requirements.md](docs/requirements.md), [docs/api-contract-map.md](docs/api-contract-map.md), [docs/security-verification.md](docs/security-verification.md), and [docs/release-runbook.md](docs/release-runbook.md) before starting work.
   - Update [docs/implementation/status.md](docs/implementation/status.md) and [docs/implementation/verification.md](docs/implementation/verification.md) at the end of every phase or session so interrupted work can resume without restarting.
2. **SDK & Imports**:
   - Target Flutter `3.50.0` / Dart `3.14.0`.
   - Use `package:material_ui/material_ui.dart` for Material widgets (and `flutter_localizations` with `show GlobalWidgetsLocalizations` to avoid `GlobalMaterialLocalizations` ambiguity).
   - Preserve existing Android `applicationId` (`com.tudio.app.tudio_app`), iOS bundle ID, and signing lineage.
3. **Architecture & Session Isolation**:
   - Presentation widgets/screens must never call `Dio`, `FlutterSecureStorage`, `SharedPreferences`, or `LocalDatabase` directly.
   - Use Riverpod (`flutter_riverpod` 3.x), `go_router`, `ApiResult<T>`, and `AppException`.
   - Keep `Mock*` and `Draft*` repositories confined to non-production builds; production configuration must reject fixture repositories.
   - Use `SessionCoordinator` (`sessionGeneration` + single-flight refresh) so stale responses after logout or account switch never restore credentials or state.
   - Use `LocalOutbox` with account/environment scoping and revision-safe acknowledgements.
   - Preserve core learning invariants: `ListeningIntervalTracker` (no seek inflation), owner-bound personalized PDFs (no unwatermarked fallback), `OfflineGrantValidator` (clock-rollback & path-traversal checks), `TestAttemptController` (no pre-submit answer keys, revision-tagged autosave, idempotent submit reconciliation), and `DeepLinkValidator` allowlist.
4. **Release Phase Discipline**:
   - Keep June 2027 features (`videoLessons`, `subscriptions`, `payments`, `classes8To12`, `multipleSyllabuses`, `streamSelection`) disabled by default in `FeatureFlags.february2027Defaults()`.
   - Never treat client-side flags, cached booleans, or device clocks as authorization; backend is authoritative.
5. **Design System & Bilingual UI**:
   - Use `lib/design_system/` tokens (`AppColors`, `AppSpacing`, `AppRadius`, `AppTypography`, `AppTheme`) and `AppLocalizations` (`en`, `ml`).
   - Keep UI locale, chapter content language, and teacher voice separate. Support safe text scaling and `48dp` minimum touch targets.
6. **Security, Privacy & Evidence Honesty**:
   - Never commit `.env`, `config.local.json`, keystores, provisioning profiles, or Firebase credentials.
   - Never log tokens, OTPs, phone numbers, signed media URLs, or student PII.
   - Distinguish local mock/fixture tests, contract verification, real-backend integration, native-device verification, and release verification. Never claim unexecuted device/iOS/backend checks passed.
7. **Verification Before Finishing**:
   - Always run and pass:
     - `dart format --output=none --set-exit-if-changed .`
     - `flutter analyze`
     - `flutter test`
