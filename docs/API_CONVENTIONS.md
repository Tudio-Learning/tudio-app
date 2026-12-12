# API Conventions (Placeholder)

The mobile client integrates with a future **NestJS + TypeScript + PostgreSQL** backend under these conventions:

- **Versioned prefix**: `/api/v1` (configured in `AppConfig.apiVersionPrefix`).
- **Pagination**: Consistent `page`, `limit`, and `hasMore` envelope (`PaginatedPage<T>`).
- **Typed error envelope**: Server errors map to typed `AppException` subclasses; raw server stack traces are never shown to students.
- **Correlation ID**: Requests/responses should include a correlation ID header (e.g., `X-Request-Id`) for tracing without logging PII.
- **Idempotency**: Retryable submissions (test attempt submission, payment verification) require an `Idempotency-Key`.
- **Timestamps**: All API timestamps use UTC ISO-8601.
- **Server-side authorization**: Backend is the source of truth for entitlements, enrollment, stream-change windows, and test scoring.
- **No secrets in client**: No private API keys or signing secrets in client source.
