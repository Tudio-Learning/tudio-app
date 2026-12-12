# GitHub Actions Workflows & Required Secrets

All workflows are designed to run safely when signing and deployment secrets are not yet configured.

## Repository Variables (Non-Secret)
| Variable | Purpose | Status |
|---|---|---|
| `STAGING_API_BASE_URL` | Public HTTPS base URL for staging NestJS API | Placeholder default used if unset |
| `PROD_API_BASE_URL` | Public HTTPS base URL for production NestJS API | Placeholder default used if unset |

## Repository / Environment Secrets (Not Yet Configured)
| Secret | Workflow | Purpose | Status |
|---|---|---|---|
| `ANDROID_KEYSTORE_BASE64` | `production-release.yml` | Base64-encoded Android upload keystore | Not yet configured |
| `ANDROID_KEYSTORE_PASSWORD` | `production-release.yml` | Keystore password | Not yet configured |
| `ANDROID_KEY_ALIAS` | `production-release.yml` | Signing key alias | Not yet configured |
| `ANDROID_KEY_PASSWORD` | `production-release.yml` | Signing key password | Not yet configured |
| `IOS_CERTIFICATES_P12_BASE64` | `ios-staging.yml` / release | Apple distribution certificate (when signed distribution is enabled) | Not yet configured |
| `IOS_PROVISIONING_PROFILE_BASE64` | `ios-staging.yml` / release | Apple provisioning profile | Not yet configured |
| `PLAY_STORE_SERVICE_ACCOUNT_JSON` | Future store publish | Google Play Console API key | Not yet configured |
| `APP_STORE_CONNECT_API_KEY` | Future store publish | App Store Connect API key | Not yet configured |
