# Data model

VocaDexa stores its offline records in one versioned Drift/SQLite database. The same schema is used on Android, iOS, macOS and Windows. The [database reference](database.md) contains all 23 tables, their columns and relationships, the Mermaid ERD, and migration commands.

User-owned entities receive UUIDs from their write adapters. Junctions and one-to-one records use their parents' stable keys. Profile-scoped foreign keys enforce ownership and keep cards attached to the correct word and sense. All persisted instants use UTC Unix milliseconds. Daily study reporting uses the recorded local study date and timezone.

## Vocabulary identity and deletion

Active word identity uses the profile, language, normalized headword and part of speech. English and Persian text is preserved as entered, with a separate NFKC, lowercase and whitespace-normalized lookup key. Persian lookup folds Arabic yeh and kaf to their Persian forms and preserves zero-width non-joiners. A single word can hold multiple explicitly keyed senses. Different parts of speech remain independently addressable and collection membership has its own identity.

An ordinary word deletion writes a tombstone and an outbox entry in one transaction. Vocabulary reads hide its senses and the review repository hides its schedules. The row and dependent history stay available for reconciliation. An explicit profile purge can physically cascade through SQLite. Cleanup of private files belongs to a future reset and file lifecycle workflow.

## Review and statistics

A review operation atomically saves an immutable rating event, the supplied scheduling output, and the associated outbox entry. Review submissions carry a stable event UUID and expected state version. An identical retry has no effect. The phase, learning step, algorithm and parameter versions establish which scheduler produced the stored state. Practice correctness, latency and active study duration are available as separate data. Recommendation impressions, decisions and feedback are recorded separately from scheduling. Learner features are versioned, rebuildable aggregates.

## Offline sync

The local database is authoritative for application reads. Existing syncable repository writes enqueue versioned local operations in their SQLite transaction. The outbox retains enqueue order and per-profile retry fields. The profile cursor can store a resumable server checkpoint once a transport is chosen. See the [sync contract and rollout](database.md#future-synchronization) for idempotency, revision reconciliation, tombstone retention and privacy.
