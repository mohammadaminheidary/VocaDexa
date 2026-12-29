# VocaDexa agent instructions

Read README.md and docs/architecture.md, docs/data-model.md, docs/intelligence.md and docs/roadmap.md before changing code.

- Scope: Flutter/Dart for Android, iOS, macOS and Windows. Implement only the requested phase/feature; do not invent services, credentials, datasets or screens.
- Feature-first Clean Architecture + MVVM: presentation (views and Riverpod view models) depends on domain; data implements domain repository contracts. Domain is pure Dart and must not import Flutter, Drift, Riverpod, native APIs or concrete data layers. Cross-feature access goes through explicitly defined domain contracts; avoid cyclic imports.
- Wire dependencies once in app composition. Use GoRouter for routing when screens land; Riverpod for view models and DI; Drift for persisted records, Freezed when immutable DTO/state generation is needed. Add dependencies only with a real use and verify compatible SDK versions.
- Keep UI free of storage/network/ML logic. Do not add empty abstraction layers for trivial screens.
- Offline first: SQLite is authoritative for UI. Persist user changes and outbox transactionally; sync is optional, retryable and idempotent. No network required for local core functions.
- Separate review scheduling (FSRS) from recommendation ranking. Persist immutable events, not raw recordings or hidden analytics.
- Speech, tokenization, OCR, TTS, recommendation and sync engines are replaceable. Do not put model weights into Git. TinyASR is blocked on license review and device PoC.
- Support Persian RTL and English LTR, text scaling, accessibility, light/dark modes and localized strings. Never hardcode language-specific presentation rules.
- Treat access tokens, audio, images and exported words as private. Ask permission just in time. Never log full words, recordings, transcripts, credentials or personal data.
- Introduce DB migrations and tests with every schema change. Use UTC timestamps, stable IDs, explicit deletion semantics and transaction boundaries.
- Define Drift tables in `lib/core/database/schema/`. Keep schema snapshots immutable and add an upgrade test with representative existing rows whenever the version increases. Verify foreign keys after table rebuilds.
- Store instants as UTC epoch milliseconds. Use profile-scoped foreign keys, preserve append-only event IDs, and carry tombstones and local revisions through transactional outbox writes. Keep terms, attached file keys and queued payloads out of logs.
- Use repositories for app writes and apply live-ancestor filters when reading children of tombstoned records. Resolve attachment keys under private storage and handle file cleanup explicitly in the owning workflow.
- Run dart format, flutter analyze and relevant flutter tests; use integration tests for native/audio/DB/sync. Report commands that cannot run. Do not claim untested features work.
- Prefer isolated feature branches; keep commits scoped; do not force-push or merge without authorization.
