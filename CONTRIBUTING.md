# Contributing to Tudio App

## Branch Strategy
- `main`: Production-ready releases only.
- `develop`: Integration and staging branch.
- `feature/<short-name>`: New features or enhancements.
- `fix/<short-name>`: Bug fixes.
- `hotfix/<short-name>`: Urgent production fixes.
- `release/<version>`: Optional release stabilization branch.

## Protected Branch Rules
- Pull requests are required for `main` and `develop`; no direct pushes.
- At least one independent approval is required where team size permits.
- All CI checks (`dart format`, `flutter analyze`, `flutter test`) must pass.
- All review conversations must be resolved before merging.
- Force pushes and branch deletion are blocked on protected branches.

## Commit Convention
Use concise conventional commits:
- `feat: add audio lesson player`
- `fix: restore playback position`
- `test: cover otp validation`
- `perf: reduce chapter list rebuilds`
- `docs: update setup guide`

## Security & Dependency Hygiene
- Commit `pubspec.lock` for application reproducibility.
- Never commit `.env` files, keystores, certificates, provisioning profiles, API tokens, or private media.
- Keep `CODEOWNERS` up to date for authentication, media, payments, storage, and workflow paths.
