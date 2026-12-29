# VocaDexa

Offline-first personal vocabulary, flashcards and adaptive learning for Android, iOS, macOS and Windows.

**Status** — Phase 1 database foundation with 23 local SQLite tables, four native runners and a minimal shell.

## Start
1. Set up Flutter stable and the tools for your build host. See the [platform requirements](docs/platforms.md).
2. Run `flutter --version`, `dart --version` and `flutter doctor -v`.
3. If any native runner is missing, run `bash scripts/bootstrap_platforms.sh` from the repository root. The script generates missing runners and preserves existing paths.
4. Run `flutter pub get`, `flutter analyze` and `flutter test`. Use `flutter devices` to find a target, then run `flutter run -d <device-id>`.

The temporary reverse-DNS application identifier is `com.vocadexa.vocadexa`; confirm ownership and final IDs before publishing.

## Documentation

- [Architecture and dependency rules](docs/architecture.md)
- [Platform requirements and compatibility](docs/platforms.md)
- [Data model and sync](docs/data-model.md)
- [SQLite schema, ERD and migrations](docs/database.md)
- [Feature scope and roadmap](docs/roadmap.md)
- [Speech, NLP and recommendations](docs/intelligence.md)
- [Privacy and security](docs/privacy.md)
- [Decision records](docs/decisions/README.md)
- [Agent instructions](AGENTS.md)

## Layout
```
lib/app/          Composition root, routing, theme and localization
lib/core/         Shared infrastructure (database, security, permissions, logging)
lib/features/     Feature-first presentation/domain/data modules
lib/shared/       Shared UI components
android/, ios/    Mobile runners
macos/, windows/  Desktop runners
packages/         Native integrations, once validated
backend/          Future API contracts, not an implemented server
assets/           Local resources
test/             Unit and widget tests
integration_test/ Device-level tests
docs/             Architecture decisions and roadmap
```

Do not bundle TinyASR or any vocabulary datasets until their distribution terms are reviewed.
