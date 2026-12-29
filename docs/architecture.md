# Architecture

## Goals
Personal word library, offline study, user-controlled vocabulary discovery from spoken/typed/OCR content, adaptive review and recommendations. Android, iOS, macOS and Windows share the same offline core. See [platform requirements and compatibility](platforms.md) for toolchains and adapter candidates.

## Feature-first Clean Architecture + MVVM
```mermaid
flowchart TD
  View --> VM[ViewModel / Riverpod]
  VM --> UseCase[Domain use cases]
  UseCase --> Port[Domain repository / engine ports]
  Adapter[Data implementations] -. implements .-> Port
  Adapter --> DB[(Drift / SQLite)]
  Adapter --> Native[Native/ML adapters]
  Adapter --> Remote[Future authenticated API]
  App[App composition root] --> VM
  App --> Adapter
```

Domain entities and use cases are platform-independent. Presentation owns view state, navigation requests, validation feedback, loading and error rendering. Data owns serialization, Drift queries, migrations, file IO and external/native adapters. The app root binds contracts and implementations through Riverpod. Feature modules access each other through public domain contracts, not internal data or presentation. Cross-feature workflows are coordinated by an application use case. Shared packages are not a dumping ground; keep feature-specific widgets and models in their feature.

## Platform adapters

Prefer one data implementation wherever a dependency meets the same capability and offline requirements across targets. When OS APIs differ, the composition root selects data adapters behind the same feature contract. Keep native channels, FFI bindings and platform identifiers inside data or a native integration package. Use FFI for C-compatible compute libraries and plugins or platform channels for OS services. View models receive capability and permission state, including unavailable devices, languages or voices, so views can offer an appropriate fallback. Typed input, local vocabulary and review remain available when capture and recognition are unavailable.

The app composition root owns one Drift database and binds the profile, vocabulary, review and local sync contracts through Riverpod. Native SQLite is bundled and opens on a background isolate under application-support storage. Database migrations, connection policy and transactional outbox writing live under `lib/core/database/`. The feature adapters use generated Drift bindings. See the [database reference](database.md) for the schema, migrations and repository responsibilities.

## Modules
| Feature | Responsibilities | Key dependencies |
|---|---|---|
| onboarding | preferences, language, initial goals, permissions rationale | profile, settings |
| home | due reviews, daily goals, study summary, shortcuts | review, statistics, recommendations |
| vocabulary | CRUD, meanings FA/EN, examples, synonyms/antonyms, POS, image ref, favorites, dedup, search/filter | collections, media, TTS |
| collections | folders, vocabulary membership, ordering | vocabulary contracts |
| flashcards | front/back cards and FSRS review decisions | vocabulary, review |
| review | due-queue, FSRS state, immutable reviews, recall probability | vocabulary |
| practice | MCQ, typing, listening, speaking, spelling, cloze, match, quizzes | vocabulary, review, speech, TTS |
| speech | mic capture, streaming transcription and speech matching | native ASR, permissions |
| text_scanner | normalize/tokenize, compare personal lexicon, highlight and batch add | vocabulary, NLP |
| ocr | camera/image to editable text; delegate matching to scanner | permissions, text_scanner |
| reading | personal documents and scan sessions; share imports from browser/Telegram | text_scanner, media |
| recommendations | candidates, scoring, feedback, new-word proposals | vocabulary, adaptive_learning |
| adaptive_learning | local behavior events, proficiency/weakness signals, exercise ranking | review, practice |
| statistics | daily totals, accuracy, study time, streaks, per-collection charts | review, practice |
| auth | optional account, session, logout | future backend |
| sync | local outbox, retries, backup, cloud merge, deletion | DB, auth |
| profile | preferences, personal goals and data controls | auth, settings |
| settings | locale, theme, notifications, export, reset | shared infrastructure |
| notifications | local reminders, due review schedule | review, settings |
| home_widget | privacy-safe summary and native actions where the OS supports widgets | review, deep links |
| conversation | route reserved only; generative conversation not selected | future decision |

## Navigation
GoRouter will provide onboarding/auth guards, five main tabs (home, words, scan, practice, progress), nested details and modal add-word routes, profile/settings, scanner input modes (typed/speech/camera), reading and recommendations. Reserve conversation route until its functionality is approved. Do not block local study behind login. Use platform share/deep-link handoff after local storage and onboarding are ready. Native widget entry points must honor the same guards.

## Responsive and adaptive presentation

- Share route destinations, feature views and view models. Choose compact navigation, a rail or a sidebar, and single- or split-pane layouts using available logical window width and text scale. Preserve route, selection, focus and unsaved input as a desktop window resizes or a mobile device rotates.
- Support a resizable desktop window with a usable minimum size and a compact layout for narrow windows. Keep native window behavior in the runners or a small host adapter when needed.
- Define keyboard commands with Flutter shortcuts and actions, with platform modifiers and predictable focus traversal. Give hover and right-click actions equivalent keyboard and touch paths. Test pointer scrolling, trackpads and interaction while editing text.
- Use logical pixels and resolution-aware assets. Check mixed-DPI displays and moving a desktop window between monitors. Exercise Persian RTL and English LTR at each layout size with directional alignment, text scaling, light and dark themes, focus indicators and screen readers. [Flutter adaptive and responsive design](https://docs.flutter.dev/ui/adaptive-responsive)

## Dependency rollout
| Dependency | Phase / reason |
|---|---|
| flutter, flutter_test | scaffold |
| flutter_riverpod | phase 1: database lifetime and repository injection |
| go_router | phase 1: navigation when feature views land |
| drift, drift_dev, build_runner | phase 1: native SQLite, typed bindings and migration tooling |
| path, path_provider, uuid, unorm_dart | phase 1: app-support file location, stable IDs and Unicode normalization |
| freezed_annotation, freezed, json_annotation/json_serializable (as needed) | phase 1: immutable models and serialization |
| FSRS Dart-compatible implementation | phase 1: validate license, test against reference vectors and pin algorithm version |
| flutter_localizations, intl | phase 1: locale and dates |
| platform TTS and local reminder adapters | phase 2: voice availability, listening and reminder delivery |
| audio capture, ffi and ffigen as needed | phase 3: PCM capture and validated native ASR |
| image picker, camera capture and OCR adapters | phase 3: validate file input, language coverage and offline operation |
| platform share/import adapters | phase 3: mobile share handoff and desktop file entry points |
| secure storage, HTTP client and native widget adapters | phase 4: only when used |
| ML runtime | phase 4+: only after ranking baseline and benchmarks |

Confirm package versions, maintenance, platform requirements and licenses when installing. Choose a backend provider through an ADR when cloud work begins. Keep runtime models versioned and distribute them through approved channels.

## Reliability and testing
Unit tests cover domain rules, dedup, FSRS vectors, matching spans, ranking stability, timezone logic and deletion. Repository tests cover SQLite migrations, atomic writes, outbox and conflict replay. Widget tests cover navigation, accessible inputs, RTL/LTR, themes, resizing and keyboard focus. Integration tests cover real permission states and device changes, offline cold start, model load/cancel, file import/export, restore and interrupted sync. Run formatting, analysis and Flutter tests in CI, plus Android builds on an Android-capable host, iOS and macOS builds on macOS, and Windows builds on Windows. Validate latency and memory on representative devices before shipping.
