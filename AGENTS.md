# Tudio App (`tudio-app`) — Agent & Developer Rules

Always follow these rules when working in `d:\Tudio\tudio-app`:

1. **Follow the Developer Guide**: Read and adhere to [docs/DEVELOPER_GUIDE.md](docs/DEVELOPER_GUIDE.md), [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md), and [docs/ROUTE_REGISTRY.md](docs/ROUTE_REGISTRY.md).
2. **SDK & Imports**: Target Flutter `3.50.0` / Dart `3.14.0`. Use `package:material_ui/material_ui.dart` for Material widgets (and `flutter_localizations` with `show GlobalWidgetsLocalizations` to avoid `GlobalMaterialLocalizations` ambiguity).
3. **Architecture Boundaries**:
   - Presentation widgets/screens must never call `Dio`, `FlutterSecureStorage`, `SharedPreferences`, or `LocalDatabase` directly.
   - Use Riverpod (`flutter_riverpod` 3.x) providers/controllers, `go_router`, `ApiResult<T>`, and `AppException`.
4. **Release Phase Discipline**:
   - Keep June 2027 features (`videoLessons`, `subscriptions`, `payments`, `classes8To12`, `multipleSyllabuses`, `streamSelection`) disabled by default in `FeatureFlags.february2027Defaults()`.
   - Never treat client-side flags as authorization; backend is authoritative.
5. **Design System & Bilingual UI**:
   - Use `lib/design_system/` tokens (`AppColors`, `AppSpacing`, `AppRadius`, `AppTypography`, `AppTheme`).
   - Support English and Malayalam (`en`, `ml`) with safe text scaling and `48dp` minimum touch targets.
6. **Security & Secrets**:
   - Never commit `.env`, `config.local.json`, keystores, provisioning profiles, or Firebase credentials.
   - Never log tokens, OTPs, phone numbers, signed media URLs, or student PII.
7. **Verification Before Finishing**:
   - Always run and pass:
     - `dart format --output=none --set-exit-if-changed .`
     - `flutter analyze`
     - `flutter test`
