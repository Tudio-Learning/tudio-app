# Performance Baseline & Budget Plan — `tudio-app`

> **Evidence Note**: No physical-device profile/release benchmarks have been executed yet (Windows host, no physical devices attached). Proposed targets below are **unverified planning budgets**, not achieved measurements.

## Target Measurement Matrix
- **Devices**: Low-RAM Android (3–4 GB RAM, Android 12+), Mid-range Android (Android 14+), Older supported iPhone (iOS 16+).
- **Build Mode**: `flutter run --profile` / `--release` (never debug/emulator timing).
- **Network**: Controlled 4G profile for audio-start and API latency checks.

## Proposed Budgets (Pending Measurement)
| Metric | Proposed Target | Measurement Boundary | Current Status |
|---|---|---|---|
| Cold startup | Interactive UI without blocking full catalog hydration | `main()` → first interactive frame | Not measured on device |
| Audio start | `< 3s` on defined 4G | Tap play → first audio frame (excluding user pause) | Not measured on device |
| Frame rendering | Smooth scrolling (`ListView.builder`, `const` widgets) | Chapter/Subject list scroll in profile mode | Not measured on device |
| Memory | Bounded PDF page cache; no growth across account switches | Audio/PDF transitions + repeated navigation | Not measured on device |
| Stability | `>= 99%` crash-free sessions (proposed beta floor) | Defined release window & session denominator | Not measured |
