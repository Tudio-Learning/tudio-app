# Implementation Decisions — `tudio-app`

| ID | Decision / Open Question | Status | Owner | Impact & Safe Default |
|---|---|---|---|---|
| DEC-01 | Project naming: `tudio-app` repo, `tudio_app` Dart package | Approved | User | Preserved `com.tudio.app.tudio_app` (Android) & bundle ID (iOS) |
| DEC-02 | State & Routing: `flutter_riverpod` 3.x + `go_router` 18.x | Approved | Scaffold | Retained; no migration needed |
| DEC-03 | Material widgets import: `package:material_ui/material_ui.dart` | Approved | Flutter 3.50 | Avoids deprecation lints in Flutter 3.50 |
| DEC-04 | OpenAPI & NestJS DTO shapes | **Open** | Backend Team | Use isolated dev fixtures (`Mock*`) disabled in production |
| DEC-05 | Device limit (2), stream limit (1), offline expiry (30d) | **Open (Proposal)** | Product/Backend | Client reads policy from server; no hardcoded enforcement |
| DEC-06 | April 11 – May 31, 2027 access policy | **Open** | Product | Client renders server entitlement state without date guessing |
| DEC-07 | Encrypted offline audio/PDF format & key storage | **Open** | Mobile + Security | Keep production offline disabled until verified in Phase 1/6 |
| DEC-08 | Local DB engine (Drift/SQLite vs Isar) | **Open** | Mobile Team | Use `LocalDatabase` + outbox abstraction in Phase 1 |
| DEC-09 | Malayalam/English typography & Stitch/Figma tokens | **Open** | Design | Neutral starter tokens in `lib/design_system/` |
| DEC-10 | Guardian consent age threshold & legal policy URLs | **Open** | Legal/Product | Placeholder routes only until approved URLs/rules arrive |
