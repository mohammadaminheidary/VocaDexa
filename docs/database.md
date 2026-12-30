# SQLite and Drift reference

Schema version **2** adds a nullable personal note to each word. The repository keeps its SQL definitions in `lib/core/database/schema/` and frozen snapshots for v1 and v2 in `test/core/database/schema/`. The app opens `database/vocadexa.sqlite` under the platform application-support directory. SQLite runs on a background isolate with WAL, a five-second busy timeout and foreign keys enabled for each Drift connection. Riverpod shares that connection through the app composition root.

## Entity relationships

```mermaid
erDiagram
    profiles ||--o{ preferences : configures
    profiles ||--o{ words : owns
    words ||--o{ word_senses : defines
    word_senses ||--o{ examples : illustrates
    words ||--o{ word_relations : originates
    words o|--o{ word_relations : targets
    profiles ||--o{ media : owns
    media ||--o{ word_media : attaches
    words ||--o{ word_media : has
    profiles ||--o{ collections : owns
    collections o|--o{ collections : contains
    collections ||--o{ collection_words : includes
    words ||--o{ collection_words : belongs
    words ||--o{ cards : prompts
    word_senses o|--o{ cards : focuses
    cards ||--o| review_state : schedules
    cards ||--o{ review_events : records
    profiles ||--o{ practice_sessions : studies
    practice_sessions ||--o{ practice_attempts : contains
    words ||--o{ practice_attempts : tests
    cards o|--o{ practice_attempts : prompts
    profiles ||--o{ learning_events : records
    words o|--o{ learning_events : concerns
    profiles ||--o{ learner_features : aggregates
    words o|--o{ learner_features : measures
    profiles ||--o{ recommendation_events : receives
    lexicon_entries o|--o{ recommendation_events : sources
    recommendation_events o|--o{ recommendation_events : follows
    profiles ||--o{ reading_documents : owns
    profiles ||--o{ scan_sessions : scans
    reading_documents o|--o{ scan_sessions : sourced
    profiles ||--o{ sync_outbox : queues
    profiles ||--o| sync_cursor : checkpoints
```

## Column conventions

- `id` is a text UUID for user-created entities and append events. Tables such as `review_state` and `sync_cursor` use the referenced record as their primary key. Junction and preference keys use the indicated tuple. `lexicon_entries.id` is a source-independent ID for a future licensed entry.
- `profile_id` scopes records. Composite foreign keys require the same profile on both ends. Card and attempt references also verify that the sense or card belongs to the specified word.
- Every instant ending in `_at` is an SQLite integer in UTC Unix milliseconds. `study_day` is a local ISO calendar date stored with an IANA timezone identifier. Durations use milliseconds or seconds as indicated by their suffix. Drift maps Boolean columns to Dart `bool`.
- Mutable syncable records carry creation and update times, a positive local `revision`, and a nullable `deleted_at` where ordinary deletion is supported. Session start and junction addition serve as the creation instant for those records. Event instants and derived-state version fields replace mutable metadata on history and aggregates.
- Media and intentionally saved reading content use opaque, flat file keys. A future file adapter resolves them below app-private `media/` or `reading/` storage. Database rows can represent metadata and paths; capturing, moving and deleting file bytes requires the corresponding feature adapter.

## Profiles and vocabulary

| Table | Additional columns and relationships |
| --- | --- |
| `profiles` | `locale`, `source_language`, `target_language`, `daily_goal`, `timezone`. The local profile is the root for owned records. |
| `preferences` | Primary key `(profile_id, preference_key)`. `value_json` stores a JSON value with its type preserved. Keys represent explicit settings such as theme or reminders. |
| `words` | `language`, `headword`, `normalized_headword`, `part_of_speech`, `status` (`new`, `learning`, `known`), `favorite`, optional `personal_note`. The normalized identity has a unique partial index over active rows. |
| `word_senses` | `word_id`, `sense_key`, `meaning_fa`, `meaning_en`, optional `context_label`. One meaning is required. Active sense keys are unique per word. |
| `examples` | `sense_id`, `sentence_en`, optional `translation_fa`, `position`. Indexed for ordered reads by sense. |
| `word_relations` | `word_id`, `relation_type` (`synonym`, `antonym`), `related_text`, optional `related_word_id` in the same profile. Active relation text is unique per word and type. |
| `media` | `type` (`image`, `audio`), unique `private_file_key`, optional `checksum`, `mime_type`, `size_bytes`, optional future `remote_ref`. |
| `word_media` | Primary key `(word_id, media_id, role)`. The role must match the media type. Indexed for both word and media lookups. |
| `collections` | Optional `parent_id`, `name`, `position`. SQLite rejects cycles on insert and reparenting. Indexed by profile and parent. |
| `collection_words` | Primary key `(collection_id, word_id)`, with `added_at` and mutable membership metadata. Indexed from either side. |

## Cards, review and practice

| Table | Additional columns and relationships |
| --- | --- |
| `cards` | `word_id`, optional `sense_id` for that word, `prompt_type`, `direction`, optional `custom_front` and `custom_back`, `suspended`. |
| `review_state` | `card_id` primary key, `due_at`, `stability`, `difficulty`, optional `last_review_at`, `repetitions`, `lapses`, `phase`, optional `learning_step`, `algorithm_version`, `parameters_version`, `state_version`, `updated_at`. Indexed by profile and due time. Version zero is initial state. |
| `review_events` | `card_id`, `rating` (1–4), `reviewed_at`, `study_day`, `timezone`, optional `duration_ms`, `prior_state_version`, `resulting_due_at`, `resulting_stability`, `resulting_difficulty`, `resulting_repetitions`, `resulting_lapses`, `resulting_phase`, optional `resulting_learning_step`, `algorithm_version`, `parameters_version`. Indexed by card/time and study day. |
| `practice_sessions` | `mode`, `started_at`, optional `ended_at`, `active_seconds`, `study_day`, `timezone`, `completed`. A completed session requires an end time. |
| `practice_attempts` | `session_id`, `word_id`, optional `card_id` for that word, `mode`, `correct`, `duration_ms`, `attempted_at`. Indexed for session and vocabulary history. |

## Learning, reading and sync

| Table | Additional columns and relationships |
| --- | --- |
| `learning_events` | `type` (`answer`, `study`, `mastery`), optional `word_id` and `skill_code`, `event_at`, `correct`, `response_ms`, `active_seconds`, `mastery` (0–1). Per-type checks require the corresponding signal. |
| `learner_features` | Optional `word_id`, `feature_key`, numeric `aggregate`, `sample_count`, `updated_at`, `feature_version`. Unique per profile, feature, version and optional word. A feature can represent mastery or weakness for a word, topic or skill. |
| `lexicon_entries` | `language`, `normalized_word`, `entry_key`, optional licensed `gloss`, optional `frequency`, `level_code` and `topic_code`, `source_id`. Source/language/word/entry keys distinguish licensed senses. |
| `recommendation_events` | `candidate_id`, optional `lexicon_entry_id`, `kind`, `event_at`, `engine_version`, optional `reason_code` and `feedback_score` (1–5). A decision or feedback uses `impression_id` for a shown event in the same profile for the same candidate. Generated `impression_kind` enforces the shown-event reference. One terminal decision is allowed per impression. |
| `reading_documents` | `title`, optional unique `private_content_key`, `source_type`. The file key represents deliberately retained content. |
| `scan_sessions` | `source_type`, optional `document_id`. A session records scan provenance without storing raw capture. |
| `sync_outbox` | Local `queue_position` is the ordering key. Unique UUID `id` identifies a retryable operation on `entity_type` and `entity_id`. Stores `operation` (`upsert`, `delete`, `append`), optional `base_revision`, `payload_version`, `payload_json`, `created_at`, `retry_count`, `next_retry_at`. Indexed for per-profile queue order, retries and entity lookup. |
| `sync_cursor` | `profile_id` primary key, opaque `server_cursor` and `last_success_at`. |

## Repository responsibilities and deletion

- **Profile** creates a local identity and watches profiles. **Vocabulary** normalizes lookup keys, watches active words and senses, rejects duplicates, checks revisions on word edits and deletes, and writes the word tombstone. Each persisted local change and its queued operation share a transaction.
- **Review** creates cards and their initial schedules, reads live card schedules, and saves review events with version checks. It accepts the outcome of a scheduling engine as input. **Sync** exposes the ordered queue and cursor through a pure Dart read contract. The remaining tables are available through typed Drift bindings for future feature repositories.
- Review, practice attempt, learning and recommendation events reject updates and replacement by event ID. Authorized physical purges can remove history. Foreign-key cascades clean up dependent records on profile purge. Ordinary word deletion retains its child rows and the readers hide them. Future child readers must apply the same live-ancestor rule.
- Files and SQLite require separate cleanup. A future reset or attachment workflow must safely delete the private file bytes as well as the records, including after interruption. A dataset entry referenced by recommendation history is protected from physical deletion until references are resolved.

## Migrations

1. Edit the Drift schema and add explicit forward migration steps in `database_migrations.dart`. Run each upgrade in a transaction and verify `PRAGMA foreign_key_check` before completing migrations that rebuild tables. Keep prior SQL snapshots immutable.
2. Regenerate the Drift bindings and export a snapshot for the new schema version. For version 1 the reproducible commands are:

   ```sh
   dart run build_runner build
   dart run drift_dev schema export lib/core/database/app_database.dart > test/core/database/schema/vN.sql
   ```

3. Test direct creation and each supported upgrade against frozen old schemas with populated fixtures. Assert retained IDs, UTC timestamps, constraints, tombstones and pending changes. Exercise rollback and reopen on a file. Version 2 supports upgrading from v1 and rejects unsupported version changes.
4. Verify the device integration with `flutter test integration_test/database_test.dart -d <device-id>`.

## Dependencies

The [lockfile](../pubspec.lock) records the resolution tested on Flutter 3.50.1 and Dart 3.14.0. Drift, drift_dev, sqlite3 and flutter_riverpod use the MIT license. The uuid and unorm_dart packages also use MIT terms. Path, path_provider, build_runner and the Flutter SDK test packages use BSD-style terms. SQLite itself is in the public domain. First-time builds may download a SQLite binary for the build target. The installed app opens it locally.

## Future synchronization

When a backend is selected, the worker should use the outbox UUID as its idempotency key. Process dependency order, preserve per-entity order across retries and durably record retry scheduling. Acknowledge operations only after server confirmation and persist each applied inbound batch with its cursor in the same transaction. Reconcile server revisions independently of the local revision chain. Keep tombstones until the protocol establishes safe retention and present conflicting edits to the user when automatic merging would lose meaning. Merge immutable history by event UUID and rebuild review state using an agreed ordered history and versioned scheduler.

Require explicit user setup before upload. Keep local learning signals and derived features local unless a future policy explicitly includes them. Keep private file keys, OS paths, credentials, transcripts and raw media out of generic outbox payloads. A future media transport should use portable remote references and separately authorized transfers. Backup, restore, authentication and remote deletion require their own rollout.
