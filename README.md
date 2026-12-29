# VocaDexa

Offline-first personal vocabulary, flashcards and adaptive learning for Android and iOS.

**Status:** architecture scaffold only. No production features, cloud backend, AI weights or speech runtime have been integrated.

## Start
1. Install Flutter (stable), Android Studio/SDK and Xcode for iOS.
2. Run `flutter doctor`.
3. From the repository root, run `bash scripts/bootstrap_platforms.sh` to generate native Android/iOS projects without overwriting existing files.
4. Run `flutter pub get`, `flutter analyze`, `flutter test`, then `flutter run`.

The temporary reverse-DNS application identifier is `com.vocadexa.vocadexa`; confirm ownership and final IDs before publishing.

## Documentation
- [Architecture and dependency rules](docs/architecture.md)
- [Data model and sync](docs/data-model.md)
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
packages/         Native integrations, once validated
backend/          Future API contracts, not an implemented server
assets/           Local resources
test/             Unit and widget tests
integration_test/ Device-level tests
docs/             Architecture decisions and roadmap
```

Do not bundle TinyASR or any vocabulary datasets until their distribution terms are reviewed.
