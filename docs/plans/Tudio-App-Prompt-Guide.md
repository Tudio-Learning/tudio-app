# Tudio App — Prompt Guide

Prepared 13 December 2026.

## What this package does

This package gives a coding agent an end-to-end instruction set for continuing the **existing Flutter scaffold in `tudio-app`**. It covers implementation, integration, security, offline behavior, mobile performance, tests and release preparation.

The scaffold was not supplied or inspected while preparing these documents. The prompt therefore begins with an audit and requires the agent to adapt its implementation to the actual repository. Existing screens, routing, state management, theme, identifiers and native configuration should be preserved when sound.

The package contains:

| File | Purpose |
| --- | --- |
| `Tudio-App-Master-Prompt.md` | Complete requirements and implementation instructions |
| `Tudio-App-Master-Prompt.txt` | Plain-text copy for tools that accept text attachments |
| `Tudio-App-Phase-Prompts.md` | Focused instructions for phases 0–11 and interrupted-session recovery |
| `Tudio-App-Scaffold-Audit-Checklist.md` | Reusable checklist for inspecting the existing repository and recording evidence |
| This guide | Setup, source inputs, practical launch instructions and completion criteria |

The master is the primary instruction document. Phase prompts help manage execution; they are not substitutes for its security, policy or evidence requirements.

## 1. Open the real repository

Use a coding environment with the actual `tudio-app` checkout open. Give the agent access to applicable repository instructions and existing project documentation. Preserve the current branch and uncommitted work.

Place these prompt documents in an appropriate planning folder, such as `docs/plans/tudio-app/`, or attach them directly. That path is a suggested convention, not an existing repository fact. Do not run a new-project generator over the scaffold merely to match these examples.

Before implementation, the agent should identify:

- Existing Flutter/Dart versions and package locks.
- State management, navigation, design system and localization.
- Android application ID, iOS bundle ID and configured environments.
- Current backend integration, local storage, media libraries and tests.
- Working features, mock-only features and genuine gaps.

Routine reversible implementation should proceed after the audit. A missing provider credential should not cause the agent to abandon independent local work.

## 2. Supply the current source documents and contracts

Attach or make available the current Tudio implementation plan, relevant product/mobile documents and backend master prompt. Also provide the **actual backend OpenAPI artifact and approved request/response examples** when available.

Useful supporting inputs include the design system, current screen designs, synthetic content, approved consent/access policies, backend error semantics and environment identifiers. Do not paste production credentials into chat or commit them to the app.

The app needs contracts for identity/session refresh, profile/consent, device revoke/deletion, automatic free access, catalog, playback authorization, personalized PDFs, offline grants, progress, assessments and June purchases/enrollment.

If a contract is missing, the agent may build isolated development fixtures and an adapter boundary. It must document the proposed shape and backend dependency. A fixture that behaves as expected does not establish that the real backend implements that behavior.

Conflicting historical source statements should be resolved against the current plan. Proposed device counts, offline durations, access dates and purchase policies must remain explicit decisions until approved.

## 3. Paste this launcher into the coding agent

Adjust the paths if you placed the files elsewhere.

```text
Work inside the existing tudio-app Flutter repository.

Read docs/plans/tudio-app/Tudio-App-Master-Prompt.md and
docs/plans/tudio-app/Tudio-App-Phase-Prompts.md in full, plus applicable
repository instructions and the current Tudio source/API contracts.

Start with phase 0: inspect Git status, preserve user changes, audit the
scaffold and run available non-destructive baseline checks. Keep existing
package IDs, signing identity, viable state management/navigation, theme,
assets and working features. Do not replace the scaffold with a new app.

Create or update implementation status, decisions and verification notes.
Then execute the unblocked phases in dependency order, producing working
code and meaningful tests rather than stopping at an outline.

Use actual backend contracts. Keep development fakes explicit and prevent
them from acting as enabled production integrations. Record missing
contracts, policy decisions, SDK/device access and provider credentials
precisely; continue independent safe work.

Test security, privacy and performance throughout. For every completed
step, report changed files, commands actually run and results. Distinguish
local success, contract verification, real-backend integration and native
device/store evidence.

Prepare reproducible builds and reviewable release artifacts. Follow
existing authorization for external actions; this instruction alone does
not authorize purchases, real messaging or public publication.

If the session ends, leave an accurate status and exact next action.
On continuation, resume from that record without restarting the project.
```

## 4. Use the phase prompts to control the work

The phase sequence deliberately proves risky native behavior early, before full feature implementation.

| Phase | Focus |
| --- | --- |
| 0 | Existing scaffold audit, current sources, policy gaps and baseline |
| 1 | Foundation, configuration, API/localization and early native feasibility |
| 2 | Identity, consent, profile, device/deletion lifecycle and free access |
| 3 | Home, Normal/Revision catalog and chapter language/voices |
| 4 | Online audio and accurate listening progress |
| 5 | Personalized protected PDFs and reading |
| 6 | Encrypted offline downloads, local migrations and synchronization |
| 7 | Assessments, autosave, submission, results and dashboard |
| 8 | Optional engagement; defer it when necessary |
| 9 | Required February security/performance/native testing and release artifacts |
| 10 | June enrollment, streams, purchases and verified entitlements |
| 11 | Optional June expansion plus required June regression/release evidence |

Security and testing are continuous. Phase 9 completes release hardening; it is not the first security review. Phase 8 must not block phase 9, and optional June video must not block June core verification.

The phase 1 media/offline spikes establish feasibility. They do not mean online playback, downloads or protection are complete.

## 5. Know what each success label means

| Evidence level | What it establishes |
| --- | --- |
| Local fixture/mock | UI or logic works against a controlled development response |
| Contract verified | Serialization and expected behavior match the approved contract/examples |
| Real backend integrated | The relevant journey works against the configured backend |
| Native device verified | Actual Android/iOS behavior was observed on identified devices |
| Release verified | Correct build, signing/environment and required distribution checks passed |

The agent must not collapse these into a single “done” label. A Dart unit test does not prove lock-screen playback, encrypted native-file handling, push permissions or store restoration. Unavailable macOS/iOS tooling must be listed as an iOS gate, not covered by an Android build.

Record mobile performance with device, OS, build mode, network and sample details. Preserve the existing proposed audio/crash targets while making their measurement conditions explicit. Do not infer backend user capacity from mobile UI speed.

## 6. Review the handover

Require the agent to provide implementation locations, meaningful tests executed, benchmark evidence, migration/upgrade behavior and remaining blockers. Review account switching, token refresh, offline expiry, unknown submission outcomes and purchase restoration particularly carefully.

The app must use server-authoritative authorization, deadlines, scoring and entitlements. It should never connect directly to PostgreSQL/Redis, contain privileged R2/SMS credentials or implement its own payment authority.

Completion includes working user flows and verified failure handling. Screens, TODOs, simulated receipts and test code that was never run are not evidence of production readiness. Keep unresolved live checks visible in the release checklist.

This package prepares implementation instructions. The agent using it must audit the real repository and perform the implementation and verification there.

