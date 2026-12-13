# Release Runbook — `tudio-app`

## 1. Pre-Release Verification Commands
```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

## 2. Build & Signing Prerequisites
- **Android**: Requires `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD` in GitHub `production` environment secrets, plus `--obfuscate --split-debug-info=...` with retained symbols.
- **iOS**: Requires macOS + Xcode runner, Apple Distribution certificate, provisioning profile, and App Store Connect API key.
- **Environment**: Production builds must pass `--dart-define=APP_ENV=production` and an `https://` `API_BASE_URL`.

## 3. February 2027 Go / No-Go Checklist
- [x] February feature flags active; June 2027 flags (`videoLessons`, `subscriptions`, `payments`, `classes8To12`, `multipleSyllabuses`, `streamSelection`) disabled by default.
- [x] All `Draft*` / `Mock*` repositories throw `StateError` in `AppEnvironment.production`.
- [x] Unit & widget test suite (`flutter test`) passing with 0 analyzer issues.
- [ ] Real `tudio-backend` OpenAPI integration & staging verification complete.
- [ ] Physical Android & iOS device matrix (audio, PDF, offline, TalkBack/VoiceOver) complete.
- [ ] Approved Privacy Policy, Terms & Conditions, Account Deletion URLs, and reviewer credentials configured.
- [ ] Signed Android AAB & iOS IPA verified and approved for store release.

## 4. Rollout & Incident Mitigation
- Use staged Play Store / App Store rollout.
- Non-critical optional features (e.g., P1 engagement) can be disabled via server-controlled feature flags without bypassing auth or entitlements.
