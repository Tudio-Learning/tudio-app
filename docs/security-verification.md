# Security Verification — `tudio-app` (MASVS / MASTG Mapping)

| Control / Area | Implementation & Location | Negative Test / Evidence | Residual Limit / Open Gate |
|---|---|---|---|
| **MASVS-STORAGE-1**: Secure token & key storage | `SecureStorageService` (`flutter_secure_storage`) in `lib/core/storage/secure_storage.dart`; non-sensitive only in `PreferencesService` | `secure_storage_test.dart` (mocked) | Physical Android Keystore / iOS Keychain lock-state test pending |
| **MASVS-AUTH-1/2**: Session isolation & single-flight refresh | `SessionCoordinator` (`sessionGeneration` + single-flight refresh) in `lib/core/security/session_coordinator.dart` | `session_coordinator_test.dart`, `auth_controller_test.dart` | Real NestJS `/auth/refresh` rotation test pending OpenAPI |
| **MASVS-NETWORK-1**: HTTPS enforcement & log redaction | `AppConfig.fromEnvironment()` rejects non-HTTPS in production; `LogRedactor` redacts tokens/OTPs/phones/signed URLs | `log_redactor_test.dart` | Certificate pinning with backup pins & rotation overlap pending host selection |
| **MASVS-AUTHZ**: Server-authoritative access & no answer-key leak | `AssessmentQuestion` omits answer keys; `Draft*`/`Mock*` providers throw `StateError` in production | `test_attempt_controller_test.dart`, `february_hardening_test.dart` | Real backend enforcement pending OpenAPI |
| **MASVS-MEDIA / Notes**: Owner-bound PDF & no original fallback | `NotesController` checks `ownerAccountId` and never falls back to unwatermarked original | `notes_controller_test.dart` | Native screenshot/capture (`FLAG_SECURE` / `isCaptured`) cannot prevent external cameras |
| **MASVS-RESILIENCE**: Integrity & attestation | Play Integrity & App Attest noted in architecture | Not yet integrated | Requires native plugins, backend verification, and release signing |

## Incident Runbook (Summary)
- **Suspected token leak**: Call `SessionCoordinator.invalidateSession()`, revoke device/session on backend, rotate signing keys on backend.
- **Lost device**: Student revokes device via `AuthController.revokeDevice`; backend invalidates refresh tokens and offline grants.
- **Compromised media token**: Short-lived scoped URLs expire automatically; revoke playback session on backend.
- **Mistaken analytics collection**: Disable feature/telemetry flag via backend config; purge accidental event logs on analytics backend.
