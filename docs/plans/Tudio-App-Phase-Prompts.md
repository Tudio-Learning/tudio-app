# Tudio App — Phase Prompts

Prepared 13 December 2026. Companion to `Tudio-App-Master-Prompt.md`.

These prompts instruct a coding agent to continue the **existing** `tudio-app` Flutter scaffold. They do not describe work already performed. Load the complete master prompt and current project sources first; a phase prompt narrows the immediate task without replacing the master requirements.

## How to use these prompts

Copy one phase prompt into the coding agent after supplying the master prompt. Ask it to execute the phase, update implementation evidence, and continue to the next unblocked dependency. If work is already present, verify and repair it instead of rebuilding it.

Apply these rules in every phase:

- Read applicable repository instructions, Git status, the latest implementation status and relevant existing code. Preserve user changes, app identifiers, sound architecture and working UI.
- Implement real behavior and meaningful tests. Keep local fakes confined to explicit development/test modes. Never substitute a fake success for an unavailable backend, provider, native-device or store check.
- Record files changed, commands actually executed, results, remaining decisions and the next executable step.
- Distinguish implemented/tested work from unexecuted work, contract assumptions, live verification and product decisions. Missing external access blocks the affected check, not unrelated safe work.
- Keep security, privacy, accessibility and performance requirements active throughout.
- Prepare release artifacts without treating these prompts as authorization to purchase services, send real messages or publish externally. Respect any separate authorization already present.

Suggested evidence paths are `docs/implementation/status.md`, `docs/implementation/decisions.md` and `docs/implementation/verification.md`; adapt them to the repository.

## Phase 0 — Audit the scaffold and establish the baseline

```text
Read the complete master prompt and current Tudio plans, then audit the real tudio-app checkout. Inventory Flutter/Dart constraints, package locks, state management, routing, dependency injection, screens, theme, localization, network adapters, native configuration, app identifiers, local schema, media plugins, tests and CI.

Inspect Git status and preserve existing changes. Run available non-destructive baseline checks. Record failures that predate this task. Classify features as working, partial, mock-only or absent, with code evidence. Create a keep/repair/extend map rather than proposing a wholesale rewrite.

Resolve source precedence: current backend contracts and decisions override historical conflicting plan excerpts. List missing API contracts and unresolved policy values. Do not invent device limits, offline duration, consent rules or production identifiers.

Exit evidence: scaffold audit, baseline results, source/contract inventory, implementation map and status files. A missing SDK or checkout capability must be reported accurately; do not claim tests ran. Continue into the next feasible foundation work after documenting the audit.
```

## Phase 1 — Foundation, configuration and early native feasibility

```text
Extend the audited foundation using the existing coherent architecture. Establish environment-specific configuration, typed API access, error mapping, bounded timeouts, request cancellation, contract fixtures, local persistence boundaries, navigation guards and Malayalam/English localization. Preserve production app identity and current design assets.

Use approved backend OpenAPI and examples. Where contracts are unavailable, isolate clearly labeled draft adapters and record the exact backend dependency; do not call an invented endpoint production-ready. Keep privileged credentials out of bundled configuration and Dart defines.

Perform early Android/iOS feasibility spikes for background audio, token/header delivery and seek behavior, personalized PDF rendering, and the proposed encrypted offline playback/storage path. Use harmless synthetic content. Record package compatibility, native constraints and unresolved protection decisions before committing the full feature architecture.

Exit evidence: reproducible local configuration, typed contract tests, foundation checks and native spike results or named device/tooling blocks. Spikes are feasibility evidence, not completion of phases 4–6. Continue independent work while unresolved native/provider checks remain visible.
```

## Phase 2 — Identity, profile, consent and account lifecycle

```text
Implement phone/OTP onboarding and recovery from failures using the backend contract. Add secure session persistence, coordinated refresh, logout, account-bound cancellation and protection against stale responses restoring state after logout. Do not embed a production OTP bypass.

Implement the approved profile fields and guardian/consent flow, with accessible validation and policy-version handling. Obtain academic-year and entitlement state from the backend. February free Class 10 access must follow the automatic server entitlement contract; the app must not mint or infer access.

Implement device listing/revocation and account deletion as core features. Apply server state to caches, player, pending requests and local protected content according to the agreed policy. Handle current-device revocation and interrupted deletion requests honestly.

Exit evidence: onboarding, consent rejection/recovery, concurrent refresh, restart, account switching, revoked-session, cross-account cache and deletion tests. Record backend/device dependencies separately. Unresolved production age or retention policy blocks the affected release behavior; synthetic development fixtures may keep other implementation work executable.
```

## Phase 3 — Home, catalog and chapter navigation

```text
Connect the home experience and Normal/Revision navigation to approved backend contracts. Implement subject/unit/chapter views, chapter-level Malayalam/English choice, teacher-voice lists and the relevant entitlement/publication states. Preserve the scaffold's established navigation and visual language where viable.

Handle loading, empty, stale/offline, unavailable, expired and retry states. Cache by environment, account where relevant, locale and immutable content version. Avoid duplicate requests and unbounded lists. Remember chapter choices without leaking them across accounts.

Render the published catalog accurately: five complete mock tests per launched chapter/language does not mean five questions, and up to five voices does not mean every chapter must display five.

Exit evidence: contract-backed navigation, locale switching, draft/locked/unavailable behavior, safe cached display and accessible list rendering. Clearly label fixture-only content. Do not claim the publication catalog is complete merely because screens can display it; report missing backend/content data while continuing feature development.
```

## Phase 4 — Online audio and listening progress

```text
Implement the online player against the verified native feasibility approach. Maintain a coherent player lifecycle across screen changes, app backgrounding, interruptions, headphones, lock-screen controls and process restoration where supported.

Use the backend playback-session and media-token contract. Renew an existing authorized session appropriately; avoid creating a new competing stream for every token refresh. Preserve position and playback state through safe reauthorization. Restrict token forwarding and redirects to the approved media path.

Track actual listening intervals with stable event identities and content versions. Seeking, repeated playback and position callbacks must not inflate unique listening completion. Persist bounded progress work and synchronize through the defined repository boundary.

Exit evidence: real playback/seek, interruption and token-expiry cases, progress interval tests, resource cleanup and actual-device checks. Record audio-start measurements with device/network/cold-warm context. Simulator or fake-player success cannot satisfy native playback gates. Missing live media authorization should remain an explicit integration dependency.
```

## Phase 5 — Protected PDFs and reading progress

```text
Implement notes using the owner-bound personalized-PDF contract. Handle generation pending, ready, failure, expired authorization and retry states. Never fall back to an unwatermarked original when personalized generation fails.

Integrate the selected PDF renderer with bounded page/image memory, safe file handling and lifecycle cleanup. Persist reading position and reading progress according to the server definition, including content-version changes and duplicate updates. Opening or quickly scrolling a file must not automatically count as reading the entire document.

Keep protected derivatives account-scoped. Validate the authorized asset identity and handle interrupted or malformed responses without presenting partial bytes as a complete document.

Exit evidence: owner isolation, generation-pending recovery, version changes, malformed/large PDF behavior, page restoration and reading-sync tests. Verify native rendering on Android and iOS; document any unexecuted device check. This phase completes online protected notes; offline protection and download recovery belong to phase 6.
```

## Phase 6 — Encrypted downloads, local storage and synchronization

```text
Implement the approved encrypted offline design for audio and notes, including download states, bounded concurrency, storage limits, cancel/resume, integrity verification and atomic completion. Reuse the early feasibility findings. Do not invent cryptography or describe plaintext files as protected content.

Bind local access to the correct account, device, asset version and server-issued grant. Apply the approved expiry/renewal and clock-handling policy; proposed durations are not production defaults. Document revocation limits while disconnected.

Verify the signed manifest/grant or approved DRM license before offline use. Incomplete verification or protection must keep the affected production offline capability disabled and the P0 release gate open; safe development fixtures may support independent work.

Implement real local schema migrations and a durable outbox. Use stable event IDs and transactional acknowledgement so an older response cannot erase newer unsynced work. Recover from restart, process death, duplicate replies, partial files, full storage and account changes. Background scheduling is best effort; foreground resume must recover pending work.

Exit evidence: airplane-mode playback/reading, corrupted and expired asset handling, migration/restart tests and synchronization races on actual platforms. Offline exams are outside this phase and must not be introduced. If the protection approach remains unproven, keep that release gate blocked while continuing other safe work.
```

## Phase 7 — Assessments, results and dashboard

```text
Implement chapter/revision test selection, attempt creation, answer navigation, autosave, submission, results and the progress dashboard using backend authority.

Use server attempt state and deadlines. A local countdown is presentation; recompute after resume and reconcile with the server. Distinguish locally pending answers from acknowledged saves. Preserve ordering/revision rules so late autosave responses cannot overwrite newer answers.

Coordinate submit with pending autosaves: capture the final intended revision, flush and await its durable acknowledgements or use the agreed atomic final-answer payload. Never silently finalize an older answer set, and never extend the server deadline while flushing. Test selecting the last answer and immediately submitting during a delayed autosave.

Use the same durable operation identity for retries where the contract supports it. If submission times out after possible commit, retrieve/reconcile the attempt instead of inventing failure, success or another submission. Never store answer keys in the active-test model or calculate an authoritative result locally. Do not add offline test creation/finalization without a separately approved contract.

Exit evidence: duplicate taps, delayed/out-of-order saves, network interruption, process restart, deadline boundaries, unknown submission outcomes and hidden-answer serialization tests. Verify dashboard values from server results and acknowledged progress. Report backend defects precisely and continue unaffected UI/state work.
```

## Phase 8 — Optional engagement

```text
Implement approved P1 engagement only after the core learning path is reliable: daily GK, feedback enhancements, shareable progress cards, reminders and related notification navigation.

Use minimal permissions and privacy-safe content. Share cards must omit private student details. Validate deep-link targets and recheck session/entitlement state before navigation. Handle permission denial and duplicate notification events without disrupting learning.

Keep incomplete or unapproved features disabled, with explicit status and no misleading production placeholders. Avoid adding tracking vendors or notification campaigns without the applicable decision and authorization.

Exit evidence: enabled-feature contracts, privacy/accessibility checks and notification behavior that was actually tested. Native permission and notification interaction may need separate device evidence. This optional phase must not delay phase 9; defer unfinished P1 work with a clear backlog entry and proceed to February hardening.
```

## Phase 9 — February hardening and release evidence

```text
Harden the February core across Android and iOS. Complete requirement-to-test mapping, dependency/configuration checks, sensitive-data redaction, session/account isolation, protected-media checks and local migration recovery. Resolve release-blocking findings without removing authorization or protection to improve speed.

Measure startup, critical screen rendering, audio start, PDF memory, queue recovery and sustained resource behavior on the agreed physical-device/network matrix. Define repeatable baselines and regression budgets. Treat the source audio-start and crash-free targets as proposed criteria with explicit measurement windows and samples, not achieved results.

Implement CI checks, reproducible builds, environment separation, native configuration, release versioning and operational handover. iOS requires its actual macOS/Xcode and signing path; Android or Linux success does not prove it. Retain useful release diagnostics and symbols securely.

Exit evidence: executed tests, benchmark reports, remaining live/device/store gates, internal release artifacts and a go/no-go checklist. Prepare reviewer access through the approved backend-owned flow, never a general OTP bypass. External release requires applicable authorization.
```

## Phase 10 — June enrollment and verified purchases

```text
Extend the existing account and history for June classes, academic-year enrollment/renewal, streams and approved change windows. Display backend-provided plans, access periods and eligibility; do not infer access from local dates or unresolved April–May policy.

Implement the selected store purchase flow with exact configured products/environments. Handle pending, cancelled, failed, restored, renewed, expired and refunded states. Bind transactions to the correct account and send proof through the backend verification contract. A client purchase callback alone must not grant permanent entitlement.

Reconcile purchases after interrupted requests and app restart. Prevent duplicate taps and cross-account restoration mistakes. Include accessible pricing/status explanations and server-backed transaction/support states. Keep provider credentials out of the app.

Assign transaction acknowledgement/finish ownership explicitly. Verify and durably deliver the correct account's purchased access before completing a transaction under the store's rules; never finish an unverified purchase just to clear the UI. Recover ambiguous completion through backend/store reconciliation.

Exit evidence: contract tests and actual sandbox cases for the chosen stores, including account binding, pending purchase and restoration. Missing commercial policy, product identifiers or store access blocks the affected verification, not unrelated enrollment work. Continue preserving February functionality and local migrations.
```

## Phase 11 — June optional features and required release checks

```text
Implement approved P1 video or advanced analytics only after the June core is stable and its provider/security decisions exist. Do not invent a DRM vendor, promise universal offline video or expand student data collection without an explicit basis.

Run required June regression and release verification whether or not optional work proceeds. Cover February learning, session/consent/deletion behavior, upgraded local data, enrollment/stream changes, purchases/restoration, access expiry and cross-account isolation. Repeat relevant native and performance checks when media, persistence or purchase dependencies change.

Update build artifacts, compatibility information, diagnostics, rollout/halt procedures and support notes. Record actual sandbox/device/backend evidence and unresolved external checks. Optional video or analytics must never block June P0 readiness.

Exit evidence: June release checklist, tested upgrade path, verified core purchase/access lifecycle and a precise optional-feature status. Finish with implementation locations, executed commands/results, measured limitations and the next action for every remaining blocker. Do not claim live publication unless it actually occurred with authorization.
```

## Resume after an interrupted session

```text
Read the master prompt, repository instructions, Git status/diff and current implementation status. Verify the last completed step rather than restarting the scaffold. Resume the next unblocked dependency, preserve existing work, execute relevant checks and update evidence. Separate unavailable device/provider checks from unfinished implementation. Continue safe work and provide a concrete handover if the session ends.
```

