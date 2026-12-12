# Environments — Tudio App

## Supported Environments
- `development` (default)
- `staging`
- `production`

## Compile-Time Configuration (`--dart-define`)
Run with:
```bash
flutter run --dart-define=APP_ENV=development --dart-define=API_BASE_URL=https://dev-api.tudio.example.com
```
Or using the safe example file (`config.example.json`):
```bash
flutter run --dart-define-from-file=config.example.json
```

> **Security Warning**: `--dart-define` values are embedded in the compiled binary and are **NOT** a secret store. Never pass private API keys, signing credentials, or service secrets via `--dart-define`.

## Production Rules
- `APP_ENV=production` enforces `https://` on `API_BASE_URL` and throws a `StateError` if a non-HTTPS URL is supplied.
- Never commit `.env`, `config.local.json`, keystores, or provisioning profiles to Git.
