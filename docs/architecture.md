# Architecture

## Goals
Personal word library, offline study, user-controlled vocabulary discovery from spoken/typed/OCR content, adaptive review and recommendations. Android/iOS are the first targets. No backend or third-party model is committed at scaffold time.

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
| home_widget | privacy-safe home screen summary and native actions | review, deep links |
| conversation | route reserved only; generative conversation not selected | future decision |

## Navigation
GoRouter will provide onboarding/auth guards, five main tabs (home, words, scan, practice, progress), nested details and modal add-word routes, profile/settings, scanner input modes (typed/speech/camera), reading and recommendations. Reserve conversation route until its functionality is approved. Do not block local study behind login. Use platform share/deep-link handoff after local storage and onboarding are ready. Native widget entry points must honor the same guards.

## Dependency rollout
| Dependency | Phase / reason |
|---|---|
| flutter, flutter_test | scaffold |
| flutter_riverpod, go_router | phase 1: actual view models and navigation |
| drift, drift_flutter or compatible SQLite connector, drift_dev, build_runner | phase 1: relational storage, migrations |
| freezed_annotation, freezed, json_annotation/json_serializable (as needed) | phase 1: immutable models and serialization |
| FSRS Dart-compatible implementation | phase 1: validate license, test against reference vectors and pin algorithm version |
| flutter_localizations, intl | phase 1: locale and dates |
| flutter_tts / platform TTS | phase 2: word audio, listening |
| record or compatible audio capture, ffi, ffigen | phase 3: capture and validated native ASR |
| camera/image_picker and OCR adapter | phase 3: verify iOS/Android and offline model availability |
| share intent adapter + native iOS extension if required | phase 3 |
| secure storage, HTTP client, notifications and widget adapters | phase 4: only when used |
| ML runtime | phase 4+: only after ranking baseline and benchmarks |

Confirm package versions, maintenance, platform requirements and licenses when installing. This scaffold intentionally contains no unused third-party dependencies. Don't invent a backend framework or provider without a decision. Runtime models are downloaded securely/versioned rather than committed.

## Reliability and testing
Unit: domain rules, dedup, FSRS vectors, matching spans, ranking stability, timezone logic, data deletion. Repository: temporary SQLite migrations and atomic writes, outbox, conflict replay. Widget: navigation, accessible inputs, rtl/ltr and themes. Integration: real microphone/camera permission states, offline cold start, model load/cancel, export/share, restore, interrupted sync. Native platform builds and device latency/memory benchmarks are mandatory before shipping. CI should run formatting, analyze and tests once native projects and dependencies exist.
