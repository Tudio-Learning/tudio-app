# Tudio App — Master Implementation Prompt for an Existing Flutter Scaffold

Prepared: 13 December 2026. Target repository: `tudio-app`. Companion repositories: `tudio-backend` and `admin-portal`.

Use this document as instructions for a coding agent operating inside the actual existing app checkout. This package was prepared from the current Tudio plans; the scaffold's code, dependencies and current completion level have not been inspected here. Audit them before deciding what to change. Requirements and proposed targets below are not claims of implemented or verified behavior.

## 1. Assignment and expected outcome

Continue the existing Tudio Flutter application into a working Android and iOS student app. Preserve useful scaffold code, approved design, native identity, working features and user changes. Implement missing behavior in small, reviewable increments; do not replace the repository with a fresh starter.

Deliver functioning screens, state transitions, API and native integrations, persistent data handling, meaningful tests, environment configuration, build workflows and operator/developer documentation. A collection of widgets using permanent sample data is not feature completion. A passing Dart test suite is not evidence of native playback or store readiness.

Begin with the audit in section 3, then perform all unblocked implementation work through the relevant phases. Do not stop after presenting a plan. Keep a progress record when context or execution limits require continuation. Resolve routine implementation choices using the actual scaffold and project constraints. Ask only for information or policy decisions that materially block the affected work, and continue independent work.

Distinguish: not started; implemented against explicit mocks; contract verified against a schema/examples; integrated with the configured real backend; native-device verified; and release verified. These are separate evidence dimensions, not interchangeable labels. A fixture/schema test does not establish real-backend integration. Record the exact evidence and remaining release gates. Do not claim complete security, universal content-copy prevention, guaranteed user capacity or a successful release without evidence.

## 2. Source of truth and repository boundaries

Read the user's current instructions, applicable repository instructions, README, architecture/decision files, design assets, existing tests and source plans. Follow current accepted decisions over historical copied reference sections. Use the actual supported backend API/OpenAPI and its versioned examples for transport details. If a live contract and an approved product requirement conflict, record a concrete backend contract issue; do not invent compatible-looking endpoints and claim integration.

Use these project sources when supplied:

- Current Tudio backend master prompt, implementation plan, launch checklist and OpenAPI.
- Tudio project memory and the subsequent security/performance review.
- PRD, current implementation schedule and the expanded Flutter, student journey, audio, PDF, offline, security, testing and launch documents.
- Actual scaffold source, assets and approved design.

The app calls the NestJS HTTPS API and authorized media delivery endpoints. It does not connect to PostgreSQL, Redis, private R2 APIs, backups or Coolify. Never embed SMS, storage, payment-signing, cloud administration or backend service credentials. Public client configuration is not a server secret.

The current planning baseline is Hostinger KVM8 for application workloads, KVM4 for PostgreSQL, KVM2 for isolated staging, Docker/Coolify, private R2 and an authenticated Cloudflare Worker. These are backend deployment details; keep the app dependent on documented API/media contracts so provider changes do not require a client rewrite.

`tudio-backend` owns server authentication, consent enforcement, entitlements, deadlines/scoring, media signing, durable progress aggregation and verified billing. `admin-portal` owns staff workflows and the public deletion/support pages. The student app owns its UX, local state, secure credential handling, player, downloads, synchronization and native integration. Do not implement staff login, backend administration or database provisioning inside this repo.

Do not change sibling repositories, publish store builds, create paid accounts, rotate production secrets or send real SMS/push notifications unless the current task authorizes those actions. Prepare reviewable integration requirements and release artifacts where external access is unavailable.

## 3. Phase 0: audit the existing scaffold before editing

Inspect the real repository using bounded reads and searches. Start with Git status and relevant diff, then `rg --files`. Read repository instructions before edits. Avoid dumping secret-bearing files, signing material or credential-bearing remote URLs into logs.

Inventory:

1. Flutter/Dart SDK constraints and actual SDK; FVM or other existing pinning; `pubspec.yaml`, lockfile, code generators, lints and dependency licenses.
2. Existing state management, dependency injection, router/navigation, networking, repositories, error handling, themes, localization and analytics.
3. Screens/routes and actual completion: functional, partly wired, fixture-only, placeholder, broken or absent. Link each to P0/P1 requirements.
4. Android application IDs, iOS bundle IDs, platform folders, flavors/schemes, signing references, entitlements, minimum OS versions and platform services.
5. Local database/schema version, secure storage, cached files, downloaded assets, migration behavior and logout cleanup.
6. Existing tests, CI workflows, supported launch commands, backend contract version, fixture server and API/media origins.
7. Current platform permissions, deep links, background audio/download setup, notification integration and store/account configuration.

Run available baseline analysis/tests/build checks appropriate to the environment. Record exact commands, exit status, pre-existing failures and missing tools. Do not fabricate successful tests when Flutter, a device, Xcode, backend or credentials are absent. A successful SDK/tool installation, when authorized, is not a successful app test.

Produce `docs/scaffold-audit.md`, a feature/requirement matrix and a proposed incremental implementation sequence. Preserve uncommitted work and legitimate application data. Do not reset Git, force-clean, delete the lockfile, mass-upgrade packages or regenerate platform folders to make an error disappear. Do not run `flutter create .` over the scaffold as a default repair. Any necessary native configuration repair must be narrow, justified and checked against the existing identity.

Keep valid state management, routes and visual components. A pre-existing security flaw should be fixed and explained; preservation does not require retaining unsafe behavior. Any larger migration needs an evidence-based reason, staged compatibility and regression checks.

## 4. Product scope, priorities and unresolved policies

Tudio is an audio-first learning app for Kerala students. February 10, 2027 is the planned free Class 10 release. June 1, 2027 adds paid access for Classes 8–12 and annual academic features. These are planning milestones; assess actual scaffold readiness rather than promising the schedule.

| Release | Required scope |
| --- | --- |
| February P0 | Phone OTP; profile and approved guardian-consent flow; device list/revocation; account deletion; automatic free Class 10 entitlement; Malayalam/English; curriculum; Normal/Revision navigation; voices/player; unique listening progress; personalized notes and reading progress; approved offline audio/notes capability; timed chapter/revision tests; server-scored results/history; basic progress dashboard |
| February P1 | Optional interests; non-Class-10 launch/waitlist UX; recently played/continue learning; privacy-safe progress sharing; daily GK; feedback; push reminders |
| June P0 | Additional classes/curricula; annual enrollment/renewal; Class 11/12 stream rules; class-specific plans; store purchase flows where required; backend-verified access; migration of existing learners without loss of history |
| June P1 | Protected video and permitted offline video; advanced analytics; subscription/enrollment notifications |

The student is the only application user role. Guardian consent is an onboarding flow, not a separate guardian portal. Teachers are attributed content records, not app login users. Live classes, chat, teacher login, student web app and separate chapter-end exams remain outside the current scope.

Reconcile these details explicitly:

- Five complete mock tests per chapter per launched language, plus subject revision tests. This does not mean five questions.
- Up to five teacher voices per chapter/language; the required publication minimum is an open content-policy decision. Do not invent missing voices or reject published content merely because there are fewer than five.
- UI locale, chapter content language and selected teacher voice are separate state. Both Malayalam and English are required in the launch scope.
- Profile fields in the P0 source are name, district, school, class, date of birth and gender; academic year is server-assigned. Implement the approved minimal-data schema and document any approved privacy fallback. Do not silently remove fields or collect extra data.
- Two active devices, one active stream and a 30-day offline license are proposals until confirmed by server policy. Make UX consume policy/status from the contract; no security decision depends on a client constant.
- Proposed free access expiry on April 10, 2027 leaves an April 11–May 31 access-policy gap. Do not grant, deny or extend access based on a hardcoded date; display server decisions and record the unresolved policy.
- The latest plan treats 25,000 as a registered-user planning objective, not proven simultaneous capacity. Earlier no-single-server-failure claims are not achieved by the current hosting topology.
- Historical fixed reviewer OTP instructions must not become a general production login bypass.
- Notes-only offline is a possible scope fallback requiring the current owner's decision. Do not silently remove P0 offline audio or replace protected offline assets with plaintext.

Track unresolved decisions with owner, impact, safe development fixture and production gate. Do not let missing production policy block independent UI/contract/test work. Never convert a development assumption into an undisclosed production rule.

## 5. Architecture, package choices and version discipline

Adapt the existing structure. Maintain clear boundaries between presentation/state, application/domain behavior and data/native adapters. Keep network, authentication, persistence and business rules out of widgets. Use immutable or equivalently controlled state, typed failures and injectable dependencies for deterministic tests.

Use feature areas for auth, profile/consent, academics, catalog, player, notes, downloads, assessments, progress and optional engagement/billing. Do not manufacture a large abstraction hierarchy around trivial widgets. Shared services must have a defined owner and lifecycle.

The earlier plan prefers Riverpod. Preserve it if already present and sound; preserve another coherent approach if migration provides no concrete benefit. If missing, choose compatible maintained packages after checking official/package-maintainer documentation. Reasonable candidates include Riverpod, a declarative router, a typed HTTP client, secure storage, a transactional local database and a background-capable audio stack. These are candidates, not permission to replace functioning scaffold dependencies.

Record the selected Flutter/Dart versions and platform toolchains, lockfiles and package decisions. Do not invent a current version or automatically upgrade to the newest major. Resolve SDK/plugin/Gradle/Kotlin/Xcode compatibility deliberately. Review native permissions, data collection, licenses and maintenance before adding SDKs. Avoid unreviewed analytics/advertising integrations.

Use a single owner for the audio engine, an explicit session lifecycle and repositories for network/local data. Account-sensitive providers, streams and caches must be disposed or invalidated on logout/account change. Avoid competing global players, refresh managers or synchronization loops.

## 6. Environment, configuration and developer experience

Support the existing environment scheme, or add development, staging and production configuration with distinct API/media origins and appropriate native identities. Preserve any existing production application ID, bundle ID, signing lineage and store record. Development/staging variants must not overwrite the production app or contaminate production state.

Provide documented configuration examples with placeholders and startup validation. Flutter asset files, compiled constants and `--dart-define` values are recoverable client configuration; never treat them as a secret store. Keep build/store signing credentials, service accounts, backend secrets and embedded privileged private signing/master keys out of app bundles and source control. Narrowly scoped runtime content keys may be provisioned only through the approved delivery and protected-storage design in section 15; device-generated attestation keys follow section 22.

Production configuration must reject local/mock repositories, permissive certificate handling, debugging bypasses and missing critical required settings. Keep explicit test fixtures and synthetic accounts confined to test/development targets. Never silently fall back from a failed real API to successful fake data.

Provide reproducible setup, code-generation, localization, format/analyze/test and build commands using the chosen SDK and actual entrypoints. Prefer the existing tooling; add scripts only when useful. Verify scripts are safe and usable from the documented directory. Do not overwrite a developer's local environment or signing configuration.

For local backend access, document emulator versus physical-device addresses and any permitted development-only transport exception. Production requires HTTPS and normal certificate validation. Connectivity indicators are hints, not proof that the API or internet is reachable.

## 7. Design, navigation, localization and accessibility

Use the scaffold's approved design tokens, branding, components and navigation. Improve incomplete states consistently rather than redesigning the product without a reason. Keep technical infrastructure details out of student-facing screens.

Every relevant screen needs loading, empty, success, offline/stale, retryable failure, forbidden/expired access and unavailable-feature states. Preserve useful cached content where policy permits, visibly label stale/offline data, and avoid showing success before the underlying operation is accepted.

Implement Malayalam and English through the chosen localization workflow. Avoid hardcoded translatable strings and concatenated sentences that break grammar. Verify fonts, Malayalam shaping, wrapping, numerals, long school names, dates, pluralization and mixed-language content. UI locale changes must not silently change the selected lesson language or reset an active attempt.

Support text scaling, small screens, safe areas, accessible contrast, meaningful touch targets and semantic labels. Test TalkBack and VoiceOver for OTP, consent, player controls, PDF navigation and test questions. Do not convey correctness, timers or access solely by color. Honor reduced-motion and accessibility needs where relevant.

Guard navigation by actual session/onboarding/access state. Deep links are untrusted input: allowlist routes and identifiers, avoid arbitrary external URLs/WebViews, and fetch authorization before displaying private data. Preserve safe destination intent through login without an open redirect. Handle cold launch, background resume and duplicated links.

Keep playback state across navigation and Normal/Revision tab changes; changing tabs must not create a new audio engine. Keep notification/deep-link routing idempotent. Do not make UI route guards the sole access control.

## 8. Backend contracts and resilient networking

Obtain the supported OpenAPI/contract snapshot and its commit/version. Generate or maintain a typed client that agrees with actual DTOs, nullability, pagination, timestamps, identifiers, error codes and enum evolution. Generated code stays generated; put custom behavior in wrappers/adapters.

Create `docs/api-contract-map.md` covering auth/session, profile/consent/deletion, academics/entitlements, curriculum, media/PDF, offline grants, progress sync, assessments/results, optional engagement and June billing. For each operation record method/path from evidence, request/response, auth, errors, idempotency, retry policy and consuming feature.

If a contract is missing, define a narrow proposed interface and deterministic fixtures, record a blocking contract issue, and keep mock-backed progress clearly labeled. Do not present invented paths as existing backend functionality. Missing sibling repo access is not a reason to copy or reimplement backend internals in the app.

Configure connection/read/overall deadlines and cancellation. Normalize failures for UI without leaking internals. Honor server rate-limit/retry guidance with bounded backoff/jitter and sensible maximum attempts. Retry only safe operations or mutations with a supported stable idempotency contract; never automatically re-purchase, resend OTPs or create new test attempts on ambiguous failures.

Deduplicate in-flight reads where appropriate, bound pagination/prefetch and prevent stale search/catalog responses from overwriting newer selections. Limit parallel downloads and synchronization so they do not starve audio or test autosave. Cancel obsolete requests on navigation/account change.

Separate API credentials from media authorization. Never forward the app's general access/refresh token to an arbitrary URL, object store or redirected origin. Validate allowed schemes/origins, use scoped media tokens as documented and redact full signed URLs from logs.

Expose request/operation correlation IDs in safe diagnostics. Avoid logging phone numbers, OTPs, tokens, guardian/profile fields, raw answers or payment receipts. Never enable unrestricted verbose network logging in a production artifact.

## 9. Authentication, sessions and device management

Implement phone normalization and server-driven OTP challenge flows, including invalid/expired challenge, wrong purpose, resend delay, attempt exhaustion, rate limiting, provider failure and interrupted onboarding. UI countdowns assist users; only the server enforces expiry and limits. Do not create a production OTP generator, verifier or fixed bypass in the app.

Model authentication as explicit state: bootstrapping, signed out, challenge pending, authenticated with incomplete onboarding, ready, refreshing, revoked/expired, and sign-out cleanup. Local secure-storage presence alone does not prove a session remains authorized.

Use platform-backed secure storage for refresh credentials and necessary key material with an explicitly reviewed accessibility/backup policy. Minimize access-token persistence; never store credentials in plain preferences, public files or analytics. Treat token decode/expiry as a scheduling hint, never client proof of entitlement.

Implement a single-flight refresh coordinator per account/session. Persist a rotated token pair atomically with the secure-storage strategy and apply it only if the session generation is still current. Bound request replay and avoid refreshing a refresh call. A lost refresh response must follow the backend's documented rotation/idempotency semantics; do not repeatedly replay an old token and trigger a loop.

Introduce an account/session generation or equivalent guard for all asynchronous work. Late HTTP, refresh, purchase, sync, push-registration and native-download callbacks from an old session must not restore credentials, publish old UI or write files for a new account.

Differentiate temporary network failure from explicit invalid/revoked credentials. A network outage must not erase still-valid offline data without policy grounds; explicit revocation must lock protected access as soon as learned. The client cannot instantly learn remote revocation while completely offline.

Provide the device list, current-device indicator, revoke action, policy-driven device-limit conflict and safe retry. Revoking the current device immediately clears that local session. Revoke an existing device only through explicit user intent and the backend contract; do not automatically remove someone else's device to complete login.

Logout first invalidates local session ownership, then stops playback, cancels/reconciles downloads and work, unregisters the account/device push association where possible and clears protected local credentials/content according to policy. Online logout should revoke the server session. If offline, explain that local logout is complete while remote revocation cannot be assumed; do not retain an unrestricted credential solely for a background retry.

Test concurrent 401s, rotation persistence failure, replay/reuse, late responses after logout, reinstall/restore behavior and switching between two synthetic students.

## 10. Profile, guardian consent, privacy and account deletion

Implement the approved onboarding fields, district/school lookup, validation and interrupted-onboarding recovery. Use server academic-year assignment and class eligibility. Do not infer consent from a selected age, store page, navigation flag or guardian phone value.

Bind consent challenges to the correct student/guardian/purpose under the actual backend protocol. Record/display current notice version and consent state as provided by the server. Handle guardian OTP denial/expiry/retry without accidentally using the student's login challenge. Explain data collection in clear localized language.

Do not collect optional hobbies/interests, advertising identifiers, contacts, broad device identifiers or analytics beyond approved policy. Use a privacy-reviewed app installation/device identifier or attested key as agreed; avoid IMEI/advertising-ID shortcuts.

Build profile read/edit and appropriate reauthentication for sensitive actions. Identity changes, school/class changes and guardian changes must follow server workflows; a local field edit must not change protected access.

Provide in-app account deletion and links to the approved public deletion/privacy/support pages. Show what the accepted request means, allowed retention and expected status from the policy. Use confirmation and required reauthentication, then submit with duplicate-safe behavior. Do not describe an unacknowledged offline request as accepted deletion.

After accepted deletion, invalidate sessions and stop/cancel protected activity; remove credentials, personal cache, downloads/keys, queued work and account-bound notifications as required. The follow-up status method must remain usable if normal auth is revoked: implement the backend's restricted receipt/status or reauthentication flow, never invent a public status URL containing personal data.

Distinguish logout, revocation and account deletion. Avoid replaying old progress, feedback or purchase association against a deleted account. Verify cleanup after interrupted deletion and process restart. Legal text, consent scope and retention remain approved policy inputs; do not claim legal compliance from UI implementation.

## 11. Academic years, class eligibility and entitlements

Keep account identity, profile class, academic enrollment and entitlement separate. The February free flow must work without a paid enrollment or subscription. After eligible onboarding, request/reconcile the automatic free Class 10 entitlement through the real server workflow; do not require a purchase or locally mint access.

Load academic years, classes, eligibility and allowed actions from the server. Do not calculate the authoritative academic year from the phone's clock. Preserve historical curriculum/year references in progress and attempts when the student moves to another class or year.

Represent access as loading, granted, missing/ineligible, expired, revoked, pending verification or temporarily unverifiable. Show appropriate next actions. Cached entitlement metadata assists UX but cannot authorize a new protected request. Offline access requires a separately valid approved offline grant.

Refresh access at appropriate lifecycle and billing boundaries with bounded caching; avoid calling entitlement APIs for every animation/frame. Recheck after profile/enrollment changes and explicit access errors. Never turn a network failure into an indefinite free-access extension.

If the P1 other-class flow is included, allow supported registration and show the server-controlled class-launch state. Do not fabricate available content or a guaranteed notification date.

## 12. Home, curriculum, Normal/Revision and chapter selection

Implement the hierarchy supplied by the curriculum contract; do not assume every future syllabus has exactly the same fixed tree. Preserve stable content/version identifiers and ordering. Render only published, visible resources returned by authorized APIs.

Provide home, subjects, units/chapters/topics, chapter details, language selection, teacher voice selection, notes and tests. Put Normal and Revision navigation above the subject's chapter list as specified. Revision content may span chapters; use its server scope instead of forcing it into an invented chapter ID.

Keep chapter-language selection distinct from UI locale and teacher voice. On language/voice changes, handle unavailable variants clearly, invalidate only affected data and preserve unrelated navigation. Do not map one recording's seek position to another voice without a defined compatible timeline.

Use bounded pagination/lazy lists, stable keys and appropriately sized images. Avoid a separate request for every visible card when a batch/read model exists. Bound image/data caches and in-flight work. Cache catalog data using environment, curriculum version, language and relevant account/access scope, with explicit TTL and invalidation.

Handle incomplete or withdrawn content without leaking draft metadata. The server owns publication completeness; the UI should not invent five tests or five voices. Test both languages, Normal/Revision, empty catalog, stale cache, entitlement expiry and curriculum version replacement.

## 13. Online audio player and listening progress

Complete an early native feasibility spike before committing to the player/download stack. Demonstrate one controlled asset on Android and iOS with the intended authorization, seek/range support, background playback, interruptions and token renewal. Fixtures may demonstrate mechanics; actual backend/edge integration remains a separate gate.

Implement a single app-wide player service with explicit states: idle, authorizing, loading/buffering, playing, paused, seeking, completed, interrupted, expired/revoked and failed. The screen subscribes to that service; navigation must not destroy playback or create duplicate players.

Provide play/pause, seek, speed, current position/duration, teacher/language labels, persistent mini-player where appropriate, resume and visible buffering/error states. Preserve user intent: token refresh or a phone-call interruption must not start playback that the user deliberately paused.

Request a backend playback session after entitlement checks. Renew short-lived media authorization for the same active playback session; do not consume another stream slot on every refresh. Preserve position, content version and paused/playing intent across renewal. Bound retries, handle explicit session revocation and release/expire session leases according to the contract.

Native headers and redirect behavior may differ from the Dart HTTP client. Verify the selected player sends required authorization on HEAD, range/seek and conditional requests. If HLS is selected, verify manifest, child-playlist, segment and key requests; an authorized initial playlist is insufficient. Do not attach general API tokens to media requests or log signed URLs.

Configure legitimate Android/iOS background playback capabilities and audio focus/session behavior. Test lock-screen controls, Bluetooth/headset controls, unplugging, incoming calls, another audio app, screen lock, app backgrounding, process termination and reconnect. Request only needed permissions. Describe OS-controlled limitations rather than promising playback/download survival under every force-stop condition.

Restore last position for the same immutable media version using a bounded local record and server reconciliation. Do not automatically resume audio on app launch without the intended UX. Reset/reconcile incompatible versions explicitly.

Track unique listened intervals using actual playback position while playing, excluding seeks, buffering and replayed overlap. Define how speed changes and interruptions affect interval capture. Batch/persist bounded events; do not send a network call every second or equate reaching the final timestamp with listening to the whole lesson. The server remains the source of aggregated completion.

Test token expiry during playback and seeking, revoked access, duplicate callbacks, network changes, simultaneous player commands and stale callbacks after logout. Retain native device evidence for both platforms.

## 14. Personalized PDF notes and reading progress

Use the backend's owner-bound PDF derivative workflow, including pending, ready, failed, retryable and expired states. Poll with bounded backoff or consume the specified status channel. Never fall back to an unwatermarked original because personalization is slow.

Bind notes to student/derivative, chapter, language and immutable version. Use an opaque student reference in visible personalization as approved; do not add full phone numbers, date of birth or guardian details. A UI-only watermark is not a substitute for the required backend derivative.

Render notes in the app using a maintained viewer compatible with the chosen protection path. Support page navigation, zoom, resume and readable Malayalam text. Bound page-rendering/image caches; do not render all high-resolution pages eagerly or load unbounded PDFs into memory.

Use secure private temporary storage if the viewer needs a local path. Inspect native/plugin caches and cleanup behavior; no public downloads directory, automatic external viewer, share sheet or original-file export for protected notes unless explicitly allowed by policy. Do not pretend that private temporary files or screenshot mitigations guarantee copy prevention.

Reading completion uses the approved unique-page visibility/dwell rule. Background prefetch/rendering, repeated page visits and jumping to the last page must not mark the entire document read. Persist position and send duplicate-safe progress events. Mark local estimates as provisional until reconciled.

Apply supported screenshot/capture and task-switcher privacy measures according to section 22. Test low memory, malformed/unavailable documents, rotation, large text/accessibility, owner switching, derivative replacement and offline reopening.

## 15. Encrypted offline downloads and license lifecycle

Offline audio and notes are P0 subject to an approved feasible protection design. Prove interoperability among backend grant/manifest/key format, native downloader, secure key storage and real player/PDF renderer on Android and iOS early. A mock grant or an encrypted file that cannot seek/play in the background does not complete this feature.

Use maintained cryptographic libraries/platform APIs and an agreed authenticated format. Do not invent custom encryption, reuse unsafe nonces, embed a static master key or call signed URLs DRM. Record how keys are issued, protected, bound, renewed, invalidated and recovered. If the format or native integration is not agreed, implement safe interfaces/fixtures and mark the production gate explicitly.

A grant must identify the authorized account/device, content/version, permitted use and validity according to the backend contract. Before offline use, validate the signed manifest/grant or approved DRM license through its documented verification path, including trusted keys/algorithm, account/device scope, exact immutable content identity and validity. Client public verification keys are acceptable; backend private signing keys are not. A locally edited expiry or cached boolean must not grant access. If verification or the agreed protection integration is incomplete, keep the affected production offline capability disabled, retain safe development fixtures and record the release blocker; disabling it does not satisfy the P0 requirement.

Download state should support queued, authorizing, downloading, paused, verifying, ready, renewing, expired/locked, failed and removing. Persist sufficient metadata to reconcile after process death. Account/environment-scoped records must include immutable asset identity, version, expected size/checksum where available, grant status and safe local location.

Write to a private temporary file; enforce size/disk quotas, verify downloaded bytes, then atomically publish the ready record/file. Treat untrusted filenames and content identifiers as data, not paths. Prevent path traversal and symlink/location mistakes in native file operations. A ready DB row must never point at a partially written asset.

Resume only against the same immutable object/version. Validate response status, Content-Range and object identity; a server returning 200 instead of the expected partial response must trigger a safe restart rather than appending a full file. Reauthorize expired links through the existing authorized operation without silently granting new access.

Bound concurrent transfers, retries, bandwidth/prefetch and storage growth. Provide size/progress, pause/cancel/remove, Wi-Fi preference if included, storage-full recovery and clear failed/expired states. Keep credentials and signed URL query strings out of OS-visible names/notifications/logs.

Verify native download redirect behavior and use controlled origins and narrowly scoped media authorization. Do not assume a Dart interceptor controls an OS background download. Background scheduling and resumption are platform-dependent; foreground launch/reconnect reconciliation is required.

Store content keys in appropriately protected platform storage; keep assets private and encrypted at rest under the approved design. Inspect plaintext exposure in native renderer/player temporary caches, backups and crash artifacts. Minimize plaintext lifetime and restrict access; document residual limits honestly. Key loss after reinstall/restore must lock or require re-download, never trigger plaintext fallback.

Use server-anchored validity plus the approved elapsed-time/clock-change policy. Handle time rollback, reboot and prolonged offline use conservatively; do not claim an ordinary client clock is tamper-proof or that a server can instantly revoke an entirely offline device. Require online renewal when the policy cannot establish valid offline access.

Renewals require server entitlement/device checks. After learned revocation, expiry, deletion or account change, stop/lock protected playback and clean keys/assets according to policy. Explain expired downloads and recovery without mislabeling them as corrupt.

Downloaded lessons do not authorize offline exams. A notes-only fallback, changed license duration or weaker protection needs an explicit accepted scope/policy decision; do not conceal it in implementation.

## 16. Local database, synchronization and upgrade safety

Use the existing suitable local persistence stack, or choose a transactional store with explicit schema migrations and supported native behavior. Store sensitive metadata under the approved protection policy. Key every personal record by environment and account, and content records by immutable version/language/owner as appropriate.

Use a persistent outbox for progress and other allowed queued actions. Assign stable operation/event IDs before transmission. Persist before reporting durable local capture. Track pending, in-flight, acknowledged, retryable and permanently rejected states with bounded retention and inspectable safe diagnostics.

Delete or mark only the exact acknowledged IDs/revisions. An older acknowledgement must not clear a newer unsynced answer/progress change. Do not use a single mutable dirty flag that loses concurrent updates. Replay after crash, repeated acknowledgement and out-of-order response must be safe.

Scope sync to the account/session that created the data. Never transmit student A's events with student B's credentials. Stop obsolete jobs on session generation change; do not mark them complete because a new account is active. Document logout retention/discard behavior without retaining an unrestricted logged-out credential.

The server decides progress conflict resolution and aggregates. Merge provisional local data with confirmed state using documented rules; never count repeated listening or repeated page visits as new unique completion. Distinguish per-device events, last-position resume hints and authoritative aggregate percentages.

Use bounded batches, retry budgets and reconnect/resume scheduling. Avoid duplicate workers, aggressive polling and retry storms. A background task is opportunistic; app launch and foreground reconnect must recover unfinished work.

Version caches and expire them deliberately. Prevent cache stampedes with shared in-flight work where justified, but do not share private responses across accounts. Do not cache authorized URLs as permanent public media locations.

Test migration from representative prior scaffold schema versions, app upgrade with pending work, encryption-key loss, disk-full writes and interrupted file/DB commits. Do not wipe the database on every schema error or upgrade. Preserve recoverable progress; present a deliberate reset/re-download path only when necessary and documented.

## 17. Chapter and revision assessments

Implement five available chapter tests per launched language plus subject revision tests using server definitions. Fetch immutable test versions and attempt state. Never bundle production answer keys, explanations that reveal answers, or a scoring authority in the pre-submission client.

Start an attempt through the backend; use the returned attempt ID, question order, permitted actions, deadline and server time. Establish a server-time offset/monotonic countdown for display. Reconcile on resume/restart; do not trust a ticking widget timer or device clock as the authoritative deadline.

Provide question navigation, selected answers, unanswered/review status if supported, time remaining, save state, submit confirmation and accessible Malayalam/English content. Preserve in-progress selection across rebuilds/navigation. Do not infer that answer order/IDs remain stable across test versions.

Persist the student's own unsent selections privately for supported interruption recovery; this is not offline test authorization. Autosave in bounded batches or the agreed revision protocol. Capture the revision being sent and apply acknowledgements only to that revision so newer edits are not falsely marked saved.

Show distinctions such as saved on server, waiting to sync, retrying and rejected/expired. Explain that answers not received before the server deadline may not count according to policy. Do not silently extend an exam or report offline submission success.

Coordinate final submission with autosave. Capture/freeze the intended answer revision, flush pending/debounced changes and await the relevant durable server acknowledgements, or use the agreed atomic final-answer submission payload. Do not silently finalize an older answer set while the learner's latest edit remains in flight. Respect the server deadline and late-arrival policy while flushing; never extend the attempt locally.

Submit with the supported stable idempotency key/operation identity. Disable duplicate UI action while retaining safe reconciliation. A timeout means the outcome is unknown: query the same attempt/result or retry under the contract; do not create another attempt or compute a final local result.

After the server finalizes, make the attempt immutable in the client and display the authoritative result. Handle auto-finalization, simultaneous submit on another device, lost response after commit, rejected late answers and revoked access. Define whether the backend permits an in-progress attempt to finish after entitlement expiry; never invent this rule in the app.

Test timer boundaries, lifecycle suspension, clock changes, autosave response reordering, process death, duplicate submit, mismatched question IDs and old test versions. Include selecting the last answer and immediately submitting while autosave is delayed. Keep answer keys out of pre-submit fixtures, serialized data and logs as well as the UI.

## 18. Results, history and progress dashboard

Show server scores, completion state, explanations and attempt history only when authorized and released by the API. Support pending finalization and retry without inventing marks or treating an empty response as a zero.

Build chapter/subject listening, reading and test progress using the documented aggregate model. Distinguish local unsynced progress from confirmed totals. Keep academic year, curriculum version, language and attempt identity intact so June migration does not overwrite February history.

Use bounded queries and render cost. Avoid fetching every historical attempt or media event to draw a dashboard. Prefer supplied aggregate endpoints; document a backend contract gap instead of creating a client-side N+1 request cascade.

Handle empty/new-student state, partially synchronized activity, removed content and historical versions. Do not label an estimated percentage as proof of understanding or verified attendance.

## 19. Optional February engagement

Implement P1 features only after the relevant P0 foundations and within the agreed scope. P1 work must not block February hardening/release verification.

- Recently played/continue learning: account/version-aware resume hints, no stale private previews after logout.
- Daily GK: published date/language, bounded media, safe rendering and offline/stale state; avoid arbitrary HTML/script execution.
- Feedback: rating and optional comment with server validation/rate limits, clear delivery status and duplicate prevention.
- Sharing: create an intentional progress card with approved aggregate information and preview. Exclude phone, guardian details, internal IDs, private URLs and unnecessary school/profile data.
- Notifications: explicit suitable permission flow, server-bound token registration, rotation and logout/deletion cleanup, safe localized content and deep-link authorization. Do not include sensitive student data or media credentials in payloads. Delivery is not guaranteed and cannot be the sole source of entitlement or test-state changes.

Persist only the permitted queued feedback/progress operations and communicate their delivery state. Notification reminders must honor consent/preferences and platform limits. Do not add advertising/tracking SDKs to implement engagement.

## 20. June enrollment, streams and store billing

Keep February readiness independent of June features. Add new curricula/classes through supported contracts, annual enrollment/renewal and Class 11/12 stream selection. Enforce one-enrollment-per-year and stream-change windows through backend validation; UI disabling is supplementary.

Preserve account, progress and attempts when moving from free Class 10 to June enrollment/plans. Enrollment and payment are separate states. Display plans and native-store localized pricing from authoritative sources; do not hardcode rupee prices, tax treatment or entitlement duration.

Verify current Apple/Google digital-content rules and the actual target storefront/account configuration before enabling purchase pathways. Do not add external checkout links, alternate payment or unsupported products by assumption. Implement the approved current approach with a maintained native billing integration.

Model purchase idle, loading, pending, cancelled, failed, purchased-awaiting-verification, active, restored, expired/refunded and retry/reconciliation states as applicable. Client purchase callbacks are evidence to send to the backend, not authority to grant lessons.

Bind purchase verification to the correct student, product, store and environment under the backend contract. Handle duplicated/out-of-order callbacks, restore on another device, ambiguous network outcome and app restart. Never automatically buy again after a timeout or silently transfer a purchase between student accounts.

Document which component acknowledges/finishes transactions, when, and how unfinished work is recovered within provider requirements. Never acknowledge, consume or finish an unverified purchase merely to clear pending UI. Follow the selected store's required sequence: verify the purchase, durably establish the correct account's entitlement or otherwise deliver the purchased service, then complete the transaction as required. Recover ambiguous client responses through backend/store reconciliation so required completion is not indefinitely delayed. Reconcile verified entitlements after purchase, restore, refund/expiry and foreground resume.

A purchase callback arriving after logout must not grant the next account access. Preserve only the protected minimum transaction recovery state needed for the original purchaser and server reconciliation. Test account switching and restored purchases explicitly.

Use sandbox/test-store transactions for automation and review. Real money, production store configuration, refunds and publication need the applicable authorization. Missing accounts/products/credentials must be listed as external gates, never replaced by a permanent client success flag.

## 21. June video and advanced features

Video is June P1 and requires an approved provider/protection decision plus backend contracts. Isolate it behind a feature capability so it does not delay required June enrollment/billing verification. Do not assume private R2 plus signed URLs is equivalent to Widevine/FairPlay DRM.

If included, prove supported native playback, license authorization, supported devices, token/license renewal, background/capture policy and provider-permitted offline behavior. Every claim about protection or offline licenses needs actual vendor/device evidence. Reuse session ownership and privacy rules without assuming audio and video formats or grants are interchangeable.

Advanced analytics must use approved aggregate APIs and privacy definitions. Do not expand child profiling or data collection simply because a chart can be built. Repeat relevant performance, privacy, upgrade and regression checks when adding media or analytics SDKs.

## 22. Mobile security and privacy verification

Build security into each feature. Maintain a short threat model for stolen credentials, cross-account data, malicious links, copied media, manipulated clocks/grants, tampered purchases, lost devices and compromised clients. Map applicable OWASP MASVS controls and useful MASTG test procedures to implementation, evidence and remaining findings. The backend's ASVS/API controls remain backend responsibilities.

Create `docs/security-verification.md` with each applicable requirement, code/configuration location, negative test, result and residual limitation. Cover at least:

- Secure tokens and content-key storage; private assets; account/environment isolation; backup/restore policy; cleanup and app-upgrade migration.
- Normal TLS validation, origin restrictions, deep-link/input handling, safe native bridges and redacted diagnostics.
- Refresh rotation, logout/revocation races, consent/deletion gates and server-authoritative entitlements/results.
- No answer-key leakage, private original PDF fallback, public media origin or client-generated authorization.
- Reviewed dependencies/SDK permissions, lockfiles, vulnerability/secret checks and release configuration.
- Capture/privacy measures, integrity integration, pinning/rotation decision and incident response.

The source plan includes certificate pinning with rotation, Play Integrity and App Attest. Do not silently omit them or mark them complete with a client boolean. Verify plugin/native support and backend request binding, validation and replay protection. Document emulator/unsupported-device, reinstall, outage and enforcement rollout behavior; distinguish unavailable signal from explicit failed verification according to approved policy.

Keep installation identifier, API device/session identity, content-encryption keys and attestation-key lifecycle distinct. For App Attest, follow Apple's per-account/per-device key guidance; do not reuse one attestation key across different student accounts. Re-establish attestation after reinstall, migration or restore as required, and prevent delayed callbacks from binding an old account's key/assertion to the newly active account.

For pinning, define the actual hosts, key/certificate scope, backup pins, rotation overlap, recovery and release compatibility before enforcing it. Do not naively pin a frequently changing CDN leaf certificate, bypass certificate validation or create a remotely supplied trust-anything switch. If current requirements need a different risk-based transport policy, record the change for the authorized owner rather than silently dropping the source requirement.

Apply supported Android secure-window measures and platform-supported capture/task-switcher privacy behavior to protected screens where appropriate. iOS capture or screenshot detection is not a universal prevention mechanism. Avoid undocumented secure-text-field hacks and claims that watermarking, obfuscation or root detection makes copying impossible. Keep accessibility and legitimate device compatibility in the review.

Use obfuscated release builds where required by the plan and supported by the chosen toolchain. Keep matching symbols/mappings for diagnostics. Obfuscation is supplementary; credentials remain extractable if bundled. Disable production debug menus, verbose traffic logs and unsafe test overrides.

Review secure-storage availability while locked and after reboot against background playback needs. Decide device-only and backup/migration behavior deliberately; do not accept an insecure or nonfunctional default. Never store encryption keys beside encrypted assets as an equivalent substitute for platform protection.

Provide a focused incident runbook: suspected token leak, lost device, compromised media token/key, mistaken analytics collection and defective release. Describe what the client can clear/disable and what requires backend/provider action. Record focused independent security review findings when available; do not report a review that was not performed.

## 23. Speed, memory, battery and network efficiency

Measure before optimizing. Establish a baseline on representative low-RAM/mid-range Android phones and an older supported iPhone, using profile mode for diagnosis and release builds for release behavior. Debug/emulator timing is not production performance evidence.

Create `docs/performance-baseline.md` with device/OS, build mode/commit, network RTT/bandwidth/loss, fixture/catalog size, asset size/format, cold/warm state, sample count and observation window. Define regression budgets before comparing releases.

| Measure | Required approach |
| --- | --- |
| Cold/warm startup | Measure to useful interactive UI; defer noncritical work and separate session restoration from full catalog hydration |
| Audio start | Retain under 3 seconds on defined 4G as a proposed plan target; define tap-to-first-playback boundary, authorization/connection cost, device and cold/warm runs |
| UI responsiveness | Profile expensive rebuilds/layout/painting and frame misses at the device's refresh rate on critical journeys |
| Memory | Measure player/PDF/download transitions, repeated navigation, account changes and sustained sessions; investigate continuing growth |
| Battery/network | Bound timers, polling, retries, media buffering, prefetch, downloads and progress batches; measure representative use |
| API behavior | Report client-observed distributions and request counts; distinguish network/native latency from the backend's proposed p95 300 ms target |
| Stability | Treat the source's at-least-99% crash-free sessions as an old proposed beta floor; define denominator, sample/window and current release threshold |

Use lazy rendering, scoped state subscriptions, appropriately resized/cached images, bounded PDF pages and cancellable work. Offload genuinely expensive decoding/parsing/crypto work using appropriate APIs/isolate/native capabilities after profiling. Do not move arbitrary code into isolates without considering copying, lifecycle and plugin restrictions.

Avoid unbounded in-memory media/files, repeated full-table reads, large synchronous local transforms, duplicate subscriptions and request-per-card patterns. Tune local indexes/batches using evidence where data volume warrants it. Make TTL, invalidation and simultaneous cache-miss behavior explicit.

Prioritize active audio and test answer persistence over background catalog prefetch/engagement work. Define what is paused, deferred or rejected under storage, memory, connection or queue pressure. Show a recoverable state rather than silently dropping important actions.

A short smoke test cannot prove stable memory, crash-free rates or peak capacity. Run representative sustained user journeys and investigate concrete regressions. Do not weaken authorization, encryption, correct deadline handling or durable local/server acknowledgement to meet a speed target.

## 24. Observability, diagnostics and cost controls

Use the existing approved crash/error tooling if suitable. If absent, document a minimal provider-neutral integration and select a provider only within approved budget/privacy requirements. Paid monitoring is not mandatory to implement redacted diagnostics and release evidence.

Collect useful Dart/framework/platform error context and native crashes/ANRs where the chosen tooling supports them. Configure real release symbols/mappings, release/environment tags and an approved retention policy. Verify error capture in controlled tests; a dependency in pubspec is not a working monitoring integration.

Use sanitized breadcrumbs for route template, safe operation category, duration, retry count, release and correlation ID. Exclude OTPs, phone numbers, guardian details, raw answers, tokens, signed URL query strings and payment payloads. Inspect automatic SDK capture and attachments rather than assuming manual redaction covers them.

Record bounded metrics for startup, audio start/failure, buffering, download failure/expiry, sync age, autosave/submit reconciliation and critical API durations. Avoid raw student/asset URLs as metric labels. Separate crash diagnostics from optional learning analytics and respect the approved consent/collection policy.

Provide safe support diagnostics such as app version, device/OS category, environment, operation ID and last sync status. Do not show stack traces or private URLs to students. Feature flags may disable a defective optional path, but must not grant entitlement, bypass consent or download executable code to circumvent release controls.

Track storage/download usage and request amplification where feasible. Never enable aggressive retries, unbounded media prefetch or real SMS loops as a performance test. Backend/cloud billing alerts stay in the backend operations plan.

## 25. Meaningful testing and evidence

Protect business and lifecycle invariants, not implementation details. Retain useful existing tests. Add unit/widget/integration/native checks according to the risk and behavior; avoid a brittle test for every trivial widget or a coverage percentage that hides missing journeys.

| Area | Minimum meaningful cases |
| --- | --- |
| Scaffold/upgrade | Existing routes preserved; SDK/build baseline; local DB upgrade with pending work; native IDs/flavors unchanged |
| OTP/session | Expiry, resend/attempt limits, concurrent refresh, failed rotated-token write, revocation, logout/account-switch late callbacks |
| Profile/privacy | Interrupted consent, wrong guardian challenge, denied consent, approved fields, deletion acceptance/status/cleanup |
| Catalog/access | Normal/Revision, UI vs content language, eligible free access, expired entitlement, withdrawn/versioned content, stale cache |
| Audio | Background/lock controls, focus/interruption, seek/range, same-session token renewal, low network, logout while playing |
| PDF | Pending/failed derivative, owner mismatch, no original fallback, Malayalam rendering, bounded memory and reading intervals |
| Offline | Pause/resume, 200 vs 206 mismatch, changed asset, checksum failure, disk full, airplane mode, expiry/time changes, lost key, native restart |
| Synchronization | Duplicate/out-of-order events, old ACK/new revision race, crash before/after acknowledgement, account isolation and bounded backlog |
| Assessments | No answer keys, server deadline, autosave ordering, immediate submit after last edit with delayed autosave, late answer rejection, process death, duplicate/ambiguous submit, authoritative result |
| June billing | Pending/cancelled/duplicate purchase, verification failure, restore, refund/expiry, account switching and transaction completion recovery |
| Security | Sensitive config/log scan, malicious link/origin, native permission review, revoked access and real release configuration |

Provide a deterministic core integration journey: synthetic student signs in with a development-only fixture mechanism, completes approved consent/profile, obtains server free access, opens a published chapter, plays authorized audio, opens personalized notes, downloads approved offline content, records/syncs progress, starts/saves/submits a test and sees a server result. Include forbidden cross-account behavior and restart/reconnect. Never add a production OTP bypass to make automation easy.

Use real local persistence in migration/outbox tests and real service contracts for integration; mocks cannot prove native plugin or backend behavior. Reset only isolated synthetic test data. Keep deterministic fake time and fault injection out of production authorization decisions.

Flutter integration tests cover app behavior but cannot directly drive all native permission dialogs, notifications or platform UI. Use appropriate native automation or a recorded manual device matrix for those boundaries, including secure storage, lock-screen controls, background transfer, capture behavior and store restoration.

Record Android and iOS results separately: device/OS, build/commit, command/procedure, expected/actual behavior and evidence. Mark unavailable checks blocked, with the exact prerequisite. Do not label an Android emulator run as iOS verification.

Run targeted automated checks on each relevant change; run broader native/performance/release regression when the changed behavior warrants it or a release gate requires it. End optional testing when the concrete risk is sufficiently resolved; continue the authorized implementation.

## 26. CI, builds, signing and store release

Implement or adapt CI for pinned toolchains, dependency restoration, code generation/localization consistency, formatting/analyzer, meaningful tests, secrets/dependency checks and supported builds. Keep logs/artifacts free of credentials and private fixtures.

Use least-privilege workflow permissions and reviewed/pinned actions. Untrusted pull requests must not receive signing keys, store credentials or production integration secrets. Keep signing/release operations in trusted controlled workflows; preserve existing authorized automation.

Android: verify actual application ID/flavor, min/target SDK requirements, manifest permissions, app links, background services, release shrinking/obfuscation compatibility, version name/code and signing configuration. A debug-signed build or a compile-only output is not a production-ready signed AAB. Keep keystore/upload-key lineage safe and outside source control.

iOS: verify bundle ID/scheme, deployment target, entitlements/background modes, associated domains, permissions, privacy declarations, signing team/profiles and version/build numbers. Building and releasing require the actual macOS/Xcode toolchain. A Linux check, simulator build or no-codesign compile does not prove an installed signed release or store acceptance.

Keep build outputs traceable to commit, environment, dependency lockfile and contract version. Retain release symbols/mappings securely. Provide commands/workflows for internal Android and iOS artifacts without embedding credentials or claiming signing succeeded when it did not.

Prepare store metadata inputs, screenshots, approved privacy/terms/support/deletion URLs, age-rating/data-safety/privacy-label information and SDK/privacy-manifest review as applicable. Declarations must match actual SDK behavior and approved policy. Verify current store/SDK/account requirements when preparing submission; do not freeze changing requirements from old notes.

Provide safe backend-owned reviewer access and enough approved content to exercise learning, offline and tests. Do not create a general fixed OTP or undocumented production bypass. Treat reviewer credentials as restricted operational material.

The schedule targets P0 freeze January 17, P1 cutoff January 24, release candidate January 27, submission January 29, approvals by February 8 and go/no-go February 9 for February 10. June submission is planned May 21 with go/no-go May 28 for June 1. Record actual progress and blockers; these dates do not justify skipping checks or claiming approval.

Prepare staged rollout, crash/error watch, feature-disable and hotfix procedures. Store-installed app updates are not an instant rollback mechanism. Keep backward-compatible API behavior for supported app versions and test local-schema upgrades; do not rely on users immediately installing the newest build. Define minimum-supported-version policy without casually locking students out of active tests or valid offline access.

Do all authorized build/check/preparation work before any final publication step. Respect publication authorization already present in the task; otherwise leave a concrete reviewed artifact and precise remaining action. Do not purchase accounts, publish, or send review/support messages merely because a runbook contains those steps.

## 27. Ordered implementation phases

Use the companion phase prompts for bounded sessions. Security, privacy, useful tests and documentation belong to every phase. Phase 9 completes hardening; it is not the first security pass.

| Phase | Work | Required evidence before dependent completion |
| --- | --- | --- |
| 0 | Audit scaffold, sources, contracts and current behavior | Actual inventory, preserved-work baseline, requirement/decision gaps |
| 1 | Configuration, architecture seams, API client, localization, early native media/offline spikes | Working foundation; explicit feasibility results and unresolved native gates |
| 2 | OTP/session, profile/consent, device revoke, deletion, free entitlement contract | Core identity/privacy failures and account isolation verified |
| 3 | Home/catalog, Normal/Revision, chapter language/voice states | Real or explicitly fixture-bound contracts; complete UX states |
| 4 | Online audio, background controls, same-session renewal and listening | Device/player and token-expiry evidence; durable progress capture |
| 5 | Personalized PDF and reading | Owner-specific rendering, no-original fallback, progress and cleanup |
| 6 | Encrypted offline downloads, local migrations, outbox and sync | Real protection interoperability and restart/expiry/ACK-race evidence |
| 7 | Assessments, result/history, basic dashboard | Server deadline/submit reconciliation and no-answer-key-leak tests |
| 8 | Approved P1 engagement | Optional feature evidence or documented deferral; never blocks phase 9 |
| 9 | February performance/security/native/CI/release verification | P0 matrix, measured results and explicit external go/no-go gates |
| 10 | June enrollment, streams and verified purchase lifecycle | Sandbox store/backend integration and preserved learning history |
| 11 | Approved optional June video/analytics plus required June release regression | June P0 evidence regardless of whether P1 ships |

Some infrastructure such as outbox storage may be introduced earlier for audio/assessment needs; the phase is its completion gate, not a prohibition on implementing dependencies. A scaffold feature already meeting a phase's requirements should be verified and reused rather than rewritten.

P1 work may be deferred to reach the required hardening phase. Unresolved offline design, consent, billing or native prerequisites must remain visible for the affected release capability. Do not mark that capability ready simply because unrelated phases are complete.

## 28. Required repository deliverables

Adapt paths to the existing repository; keep one clear place for each record. Do not create duplicate status files merely to match examples.

| Deliverable | Suggested location/content |
| --- | --- |
| Working application | Existing source/native structure, incrementally completed |
| Scaffold audit | `docs/scaffold-audit.md`: baseline, preserved architecture/identity and existing failures |
| Requirement matrix | `docs/requirements.md`: PRD IDs, release priority, screen/service, tests and status |
| Contract map | `docs/api-contract-map.md`: actual API version, operations, errors/retries/idempotency and gaps |
| Decisions | `docs/implementation/decisions.md`: approved choices versus proposals, owner and impact |
| Status | `docs/implementation/status.md`: completed/unblocked/blocked work and next action |
| Verification | `docs/implementation/verification.md`: exact commands, environment, results and limitations |
| Security evidence | `docs/security-verification.md`: applicable MASVS mapping, native/contract findings |
| Performance evidence | `docs/performance-baseline.md`: device/network/workload, samples and regression budgets |
| Native/device matrix | `docs/device-test-matrix.md`: Android/iOS and native lifecycle evidence |
| Local data design | `docs/offline-and-sync.md`: schema/migrations, grants/keys, expiry, outbox and recovery |
| Release runbook | `docs/release-runbook.md`: CI, signing, symbols, store prerequisites, staged release/hotfix |
| Developer setup | README, safe environment templates, fixture instructions and actual runnable commands |

Keep generated artifacts reproducible and dependency changes minimal. Do not commit secrets, real minors' data, signing files, raw receipts or unlicensed course media. Do not fill required production integrations with silent TODO success responses.

## 29. Acceptance, blockers and final handover

For each claimed feature, state what exists and what was actually exercised. A feature may be mock-complete while its contract integration is blocked; it must not then be called release-ready.

The February core must demonstrate eligible onboarding/free access, catalog in both languages, authorized audio/PDF, approved offline behavior, duplicate-safe progress, timed server-scored tests, device revocation and deletion. June additionally needs the verified enrollment/stream/purchase lifecycle and supported-history migration.

Production readiness needs functioning authorized backend/media services, approved policy/content, genuine Android/iOS device evidence, security findings disposition, measured performance, operational diagnostics and valid signed release artifacts/store prerequisites. Backend load capacity, backups/PITR, cloud firewalls and host failover are external backend gates; do not claim the Flutter repo establishes them.

If an input is missing, state the smallest needed item, why it matters, which behavior it blocks and what is already completed. Typical gates are actual OpenAPI, consent/retention decisions, encrypted-media format, native signing credentials, physical devices, macOS/Xcode, store sandbox products or production publication authority. Continue every safe independent task.

End each major phase with implementation locations, tests/commands and results, configuration/contract changes, measured limitations, unresolved policies and next steps. The final handover must include:

1. What the scaffold contained and what was preserved.
2. Features completed by release priority and evidence level.
3. Actual test/build/device/performance results, including failures.
4. Backend/admin integration dependencies and precise contract gaps.
5. Security/privacy findings and residual platform/protection limits.
6. Reproducible run/build instructions and release artifact locations.
7. Remaining production/store gates with owner and concrete next action.

Do not claim to have inspected unavailable repositories, executed unavailable tools, tested unavailable devices or published a build that was only prepared. Do not use documentation volume as a substitute for implemented behavior.

## 30. Reference baseline

Project source contents govern product requirements; official technical documentation governs current platform behavior. Recheck changing package/store requirements at implementation time. These links explain the underlying techniques and limits; they do not certify the resulting implementation.

### Current project documents

- [Tudio backend master prompt](https://chatgpt.com/library?file_id=libfile_96e2985f87cc819181323c660ac2669a&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)
- [Backend implementation plan](https://chatgpt.com/library?file_id=libfile_23e14ee7d8fc819199bc3ea97cc1d2a9&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)
- [Project context and security/performance refinements](https://chatgpt.com/library?file_id=libfile_0f9dd263794081918f7a23d28340dd16&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)
- [PRD](https://chatgpt.com/library?file_id=libfile_25da13ff8d948191bdc62b5a67fba5a8&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)
- [Flutter architecture](https://chatgpt.com/library?file_id=libfile_737a1a10e3a08191892bccbd5f759a38&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)
- [Student journeys](https://chatgpt.com/library?file_id=libfile_57755367051881919b772cda10845531&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)
- [Audio](https://chatgpt.com/library?file_id=libfile_a856729fc5e08191a703c0f2f8a22284&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)
- [PDF notes](https://chatgpt.com/library?file_id=libfile_472cb81a383c8191a602e18fd7908674&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)
- [Offline licensing/sync](https://chatgpt.com/library?file_id=libfile_4dc13f38ce7881918ff9627e25d2ca7e&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)
- [Security](https://chatgpt.com/library?file_id=libfile_96d223d7634481919c6cc18c06915d8b&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4), [testing](https://chatgpt.com/library?file_id=libfile_4da6a94998b08191ae6a415c3b7cd2c4&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4) and [launch](https://chatgpt.com/library?file_id=libfile_7dca65100c44819198969ff8c7eed7cb&account_id=8d8020ed-7b57-427d-ba71-d2009549d1d4)

### Official technical references

- [Flutter architecture recommendations](https://docs.flutter.dev/app-architecture/recommendations)
- [Flutter offline application patterns](https://docs.flutter.dev/app-architecture/design-patterns/offline-first)
- [Flutter performance profiling](https://docs.flutter.dev/perf/ui-performance) and [performance practices](https://docs.flutter.dev/perf/best-practices)
- [Flutter integration testing](https://docs.flutter.dev/cookbook/testing/integration/introduction) and [plugin testing](https://docs.flutter.dev/testing/testing-plugins)
- [Android flavors](https://docs.flutter.dev/deployment/flavors) and [iOS flavors](https://docs.flutter.dev/deployment/flavors-ios)
- [Flutter Android release](https://docs.flutter.dev/deployment/android), [iOS release](https://docs.flutter.dev/deployment/ios) and [continuous delivery](https://docs.flutter.dev/deployment/cd)
- [Flutter obfuscation and its limits](https://docs.flutter.dev/deployment/obfuscate)
- [OWASP MASVS](https://mas.owasp.org/MASVS/) and [MASTG](https://mas.owasp.org/MASTG/)
- [Android Keystore](https://developer.android.com/privacy-and-security/keystore) and [background media playback](https://developer.android.com/media/media3/session/background-playback)
- [Android secure activities](https://developer.android.com/security/fraud-prevention/activities) and [Play Integrity](https://developer.android.com/google/play/integrity/overview)
- [Apple media playback configuration](https://developer.apple.com/documentation/avfoundation/configuring-your-app-for-media-playback)
- [Apple background downloads](https://developer.apple.com/documentation/foundation/downloading-files-in-the-background)
- [Apple device-only keychain accessibility](https://developer.apple.com/documentation/security/ksecattraccessibleafterfirstunlockthisdeviceonly)
- [Apple capture state](https://developer.apple.com/documentation/uikit/uiscreen/iscaptured) and [App Attest](https://developer.apple.com/documentation/devicecheck/establishing-your-app-s-integrity)
- [Google Play Billing security](https://developer.android.com/google/play/billing/security) and [Apple StoreKit transaction completion](https://developer.apple.com/documentation/storekit/transaction/finish())



