# Tudio App (`tudio-app`)

Audio-first, bilingual (Malayalam & English) Kerala syllabus learning application for Android and iOS.

> **Current Phase**: Architecture & Navigation Scaffold. All 70 registered screens currently render text-only `PlaceholderScreen` widgets pending Stitch/Figma UI implementation.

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
dart format .
flutter analyze
flutter test
flutter run --dart-define=APP_ENV=development
```
*(Optional, once DTOs/Freezed models are added)*:
```bash
dart run build_runner build --delete-conflicting-outputs
```

## Documentation
- [Scaffolding Decisions](docs/SCAFFOLDING_DECISIONS.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Route Registry (70 Screens)](docs/ROUTE_REGISTRY.md)
- [Environments](docs/ENVIRONMENTS.md)
- [API Conventions](docs/API_CONVENTIONS.md)
- [Testing](docs/TESTING.md)
- [Security Policy](SECURITY.md)
- [Contributing](CONTRIBUTING.md)
