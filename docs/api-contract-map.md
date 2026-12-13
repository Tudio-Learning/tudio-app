# API Contract Map — `tudio-app`

**Backend OpenAPI Status**: **Not Available in Workspace** (`tudio-backend` / OpenAPI JSON/YAML not yet supplied).  
All operations below are **proposed adapter boundaries** pending the NestJS OpenAPI contract. Do not treat fixture responses as real backend integration.

| Domain | Operation (Proposed) | Auth | Idempotency / Retry | Consuming Feature | Contract Status |
|---|---|---|---|---|---|
| Auth | `POST /api/v1/auth/otp/request` | Public | No auto-retry on 429/submit | `authentication` | Missing OpenAPI |
| Auth | `POST /api/v1/auth/otp/verify` | Public | No auto-retry | `authentication` | Missing OpenAPI |
| Auth | `POST /api/v1/auth/refresh` | Refresh Token | Single-flight coordinator; no replay loop | `core/network` | Missing OpenAPI |
| Auth | `POST /api/v1/auth/logout` | Bearer | Safe retry | `authentication` | Missing OpenAPI |
| Profile | `GET/PATCH /api/v1/student/profile` | Bearer | `GET` safe retry | `onboarding`, `profile` | Missing OpenAPI |
| Consent | `POST /api/v1/student/consent/challenge` & `verify` | Bearer | No auto-retry | `onboarding` | Missing OpenAPI |
| Devices | `GET /api/v1/student/devices`, `DELETE .../devices/:id` | Bearer | Safe `GET`; explicit user revoke | `settings` | Missing OpenAPI |
| Deletion | `POST /api/v1/student/account-deletion` | Bearer + Reauth | `Idempotency-Key` required | `settings` | Missing OpenAPI |
| Entitlements | `GET /api/v1/student/entitlements` | Bearer | Safe retry | `app/router`, `home` | Missing OpenAPI |
| Catalog | `GET /api/v1/catalog/subjects`, `.../chapters` | Bearer | Safe retry + versioned cache | `curriculum` | Missing OpenAPI |
| Audio | `POST /api/v1/media/audio/:id/session` & `renew` | Bearer | Same-session renewal | `audio_lessons` | Missing OpenAPI |
| Notes | `POST /api/v1/notes/:id/derivative` & `status` | Bearer | Bounded backoff poll | `notes` | Missing OpenAPI |
| Offline | `POST /api/v1/offline/grants` | Bearer | Signed grant verification | `downloads` | Missing OpenAPI |
| Sync | `POST /api/v1/progress/events:batch` | Bearer | Stable `eventId` per event | `core/storage` outbox | Missing OpenAPI |
| Assessments | `POST /api/v1/tests/:id/attempts`, `PATCH .../answers`, `POST .../submit` | Bearer | Revision-tagged autosave + `Idempotency-Key` submit | `assessments` | Missing OpenAPI |
| Billing (June) | `POST /api/v1/billing/verify-purchase` | Bearer | `Idempotency-Key` + store receipt | `subscriptions` | Missing OpenAPI |
