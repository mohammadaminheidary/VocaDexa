# Data model (planned Drift schema)

Use a single local SQLite database for committed learning data; media files live under app-private storage with referenced IDs, not large blobs. Every user-owned syncable entity has an opaque UUID, owner/profile scope, created_at and updated_at in UTC, revision and tombstone when appropriate. SQLite foreign keys on, indexes for common queries, schema migrations versioned. Tables below are a logical plan, not executed migrations.

Use the same schema on Android, iOS, macOS and Windows. Resolve the database directory in the storage adapter and store media references relative to the app's private media root. This keeps backups and restores portable across OS path conventions.

| Table | Principal fields and rules |
|---|---|
| profiles | id, optional account_id, locale, source_language, target_language, daily_goal, timezone |
| words | id, profile_id, language, headword, normalized_headword, part_of_speech, status, favorite, created_at, updated_at, deleted_at; index profile/language/normalized_headword |
| word_senses | id, word_id, sense_key, meaning_fa, meaning_en, optional contextual label; different senses supported |
| examples | id, sense_id, sentence_en, translation_fa, position |
| word_relations | id, word_id, relation_type synonym/antonym, related_text, optional related_word_id |
| media | id, owner_id, type, private_path, checksum, mime, size, remote_ref; never store OS absolute path in sync payload |
| word_media | word_id, media_id, role (image/audio) |
| collections | id, profile_id, parent_id, name, order, deleted_at; no cyclic parents |
| collection_words | collection_id, word_id, added_at; unique pair |
| cards | id, word_id, sense_id, prompt_type, direction, custom_front/back, suspended |
| review_state | card_id unique, due_at, stability, difficulty, last_review_at, repetitions, lapses, algorithm_version |
| review_events | event_id, card_id, rating, reviewed_at, duration_ms, prior_state_version, resulting_due; immutable history |
| practice_sessions | id, profile_id, mode, started_at, ended_at, active_seconds, completed |
| practice_attempts | id, session_id, word_id, card_id nullable, mode, correct, duration_ms, attempted_at; avoid recording full sensitive responses by default |
| learning_events | id, profile_id, type, item_ref, event_at, bounded numeric/context metadata; opt out/reset |
| learner_features | profile_id, skill/topic, aggregate, sample_count, updated_at, feature_version; derived, rebuildable |
| lexicon_entries | id, normalized_word, language, optional licensed gloss, frequency/level/topic metadata, source_id |
| recommendation_events | id, profile_id, candidate_id, shown_at, decision, engine_version, reason_code |
| reading_documents | id, profile_id, title, optional private content reference, source_type, created_at |
| scan_sessions | id, profile_id, source_type, document_id nullable, created_at; text saved only deliberately |
| preferences | profile_id, key, typed value; theme, reminders, permissions preferences |
| sync_outbox | event_id, entity_type, entity_id, operation, base_revision, payload, retry_count, next_retry_at |
| sync_cursor | profile_id, server_cursor, last_success_at |

Word matching: normalize Unicode/case/whitespace consistently; distinguish identical spelling with different meanings/parts of speech. Warn before adding a possible duplicate, allow a distinct sense and keep collection membership separate. Absence from the library means *not registered*, not necessarily unknown. Keep learning status separate from scheduling and user feedback.

## Review and statistics
Each review operation updates review state and inserts immutable event in one transaction; never calculate FSRS solely from last response. Recall probability derives from versioned algorithm and elapsed time. Practice attempts are distinct; only explicitly graded review attempts advance scheduler. Group streak and daily statistics by the user's local study date; store UTC event timestamps and relevant timezone/day key for consistency. Build aggregate views from raw events.

## Offline sync
UI reads local data reactively; all syncable local mutations atomically enqueue outbox records. Optional authenticated backend accepts idempotency keys and optimistic revisions; sync pulls from cursor, merges by entity semantics and resumes after interruption. Merge immutable events by event_id; resolve mutable edits using revision-aware server conflicts with user-visible resolution when both diverge; avoid silent loss of word meanings. Tombstones prevent deleted rows resurrecting; retain until safe acknowledgement. Derived review state is recomputed from ordered event history when concurrent reviews occur. Backup/export includes schema/version and user-approved attachments, with validation and no credentials. Restore test before rollout. Account deletion and local reset must remove associated caches, pending operations, private media and derived features; cloud deletion is documented and confirmed.
