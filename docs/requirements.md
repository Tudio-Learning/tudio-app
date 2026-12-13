# Requirement Matrix — `tudio-app`

Evidence levels: `Not Started` | `Mock/Fixture` | `Contract Verified` | `Real Backend` | `Native Verified` | `Release Verified`.

| ID | Requirement | Release | Feature / Service | Current Status | Blocking Dependency |
|---|---|---|---|---|---|
| REQ-F01 | Environment config, HTTPS prod guard, feature flags | Feb P0 | `lib/app/config/` | Implemented (Local) | Prod/Staging URLs |
| REQ-F02 | English & Malayalam localization (`en`, `ml`) | Feb P0 | `lib/l10n/` | Implemented (Local) | Approved Malayalam copy |
| REQ-F03 | Phone OTP auth, single-flight refresh, session isolation | Feb P0 | `features/authentication` | `Mock/Fixture` (tested) | Backend OpenAPI |
| REQ-F04 | Onboarding profile & guardian consent flow | Feb P0 | `features/profile`, `onboarding` | `Mock/Fixture` (controller tested; routes pending UI) | Backend OpenAPI + consent policy |
| REQ-F05 | Device list, revocation & account deletion | Feb P0 | `features/authentication`, `profile` | `Mock/Fixture` (tested) | Backend OpenAPI + deletion policy |
| REQ-F06 | Automatic free Class 10 entitlement | Feb P0 | `features/profile`, `route_guards.dart` | `Mock/Fixture` (tested) | Backend entitlement contract |
| REQ-F07 | Home, Normal/Revision catalog, language & voice choice | Feb P0 | `features/home`, `curriculum` | `Mock/Fixture` (tested) | Backend catalog OpenAPI |
| REQ-F08 | Online audio player, background controls, unique listening | Feb P0 | `features/audio_lessons` | `Mock/Fixture` (controller/tracker/UI tested) | Native `just_audio` spike + playback OpenAPI |
| REQ-F09 | Personalized PDF notes & reading progress | Feb P0 | `features/notes` | `Mock/Fixture` (controller/dwell/UI tested) | Native PDF spike + derivative API |
| REQ-F10 | Encrypted offline downloads, local migrations, outbox sync | Feb P0 | `features/downloads`, `local_database` | `Mock/Fixture` (grant/sync tested) | Encryption/grant spec + Drift/SQLite + device check |
| REQ-F11 | Timed chapter/revision tests, autosave & server scoring | Feb P0 | `features/assessments` | `Mock/Fixture` (autosave/submit/reconcile tested) | Assessment OpenAPI |
| REQ-F12 | Basic progress dashboard & test history | Feb P0 | `features/progress`, `assessments` | Partial (`TestResultScreen` + `ShareCardBuilder`) | Progress aggregate API |
| REQ-P1-01 | Daily GK, progress share card, deep-link allowlist | Feb P1 | `features/daily_gk`, `progress`, `router` | `Mock/Fixture` (tested) | Daily GK OpenAPI + Firebase config |
| REQ-J01 | Classes 8–12, annual enrollment, streams, store billing | June P0 | `features/subscriptions` | Flagged Off (Feb) | Store products + billing OpenAPI |
| REQ-J02 | Protected video & advanced analytics | June P1 | `core/media/video` | Flagged Off (Feb) | DRM vendor selection |
