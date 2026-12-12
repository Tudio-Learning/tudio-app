# Security Policy

## Reporting a Vulnerability
If you discover a security or privacy vulnerability in Tudio App, please do **not** open a public GitHub issue.

- Report vulnerabilities privately to: **TODO(security): Insert approved security contact email or private security advisory link**.
- Include steps to reproduce, affected version/commit, and potential impact.

## Client Security & Privacy Defaults
- **No secrets in Git**: Never commit API keys, signing keystores, provisioning profiles, `.env` files, or Firebase credentials.
- **Secure credential storage**: Session tokens and offline license metadata are stored via `SecureStorageService` (`flutter_secure_storage`), never `SharedPreferences`.
- **Log redaction**: `LogRedactor` redacts `Authorization`, tokens, OTPs, phone numbers, and signed media URLs in development logs. Production logging of sensitive payloads is disabled.
- **HTTPS-only production**: `AppConfig` rejects non-HTTPS `API_BASE_URL` values in production.
- **Server-authoritative access**: Authentication, entitlements, academic-year enrollment, stream-change windows, test scoring, and payments are enforced by the backend. Client feature flags control UI rollout only.
- **Student data minimization**: Do not include PII or student identifiers in analytics events or crash breadcrumbs. Guardian-consent and legal policy URLs are release dependencies tracked prior to launch.
- **Media & DRM honesty**: Flutter client controls alone do not guarantee screenshot blocking or DRM. Vendor-backed DRM for June 2027 video playback will be evaluated on physical Android and iOS devices before enabling.
