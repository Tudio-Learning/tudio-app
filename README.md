# Tudio App (`tudio-app`)

Audio-first, bilingual (Malayalam & English) Kerala syllabus learning application for Android and iOS.

> **Current Phase**: Phases 0–9 Complete (at Local Fixture/Unit/Widget Level). Core February P0/P1 flows, security/session isolation, and hardening docs are implemented against explicit development fixtures (`Mock*`/`Draft*`, rejected in production). Real backend integration, physical device verification, and Phases 10–11 remain pending. See [Implementation Status](docs/implementation/status.md).

## SDK & Stack
- **Flutter**: `3.50.0` (stable)
- **Dart**: `3.14.0`
- **State Management**: `flutter_riverpod`
- **Routing**: `go_router`
- **Networking**: `dio`
- **Storage**: `flutter_secure_storage`, `shared_preferences`

## Setup & Commands
```bash
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
flutter run --dart-define-from-file=config.example.json
```

## Documentation
- [Developer Guide](docs/DEVELOPER_GUIDE.md)
- [Implementation Status](docs/implementation/status.md)
- [Verification Record](docs/implementation/verification.md)
- [Implementation Decisions](docs/implementation/decisions.md)
- [Scaffold Audit](docs/scaffold-audit.md)
- [Requirement Matrix](docs/requirements.md)
- [API Contract Map](docs/api-contract-map.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Route Registry (70 Screens)](docs/ROUTE_REGISTRY.md)
- [Environments](docs/ENVIRONMENTS.md)
- [Testing](docs/TESTING.md)
- [Security Verification](docs/security-verification.md)
- [Performance Baseline](docs/performance-baseline.md)
- [Device Test Matrix](docs/device-test-matrix.md)
- [Offline & Sync Design](docs/offline-and-sync.md)
- [Release Runbook](docs/release-runbook.md)
- [Security Policy](SECURITY.md)
- [Contributing](CONTRIBUTING.md)
