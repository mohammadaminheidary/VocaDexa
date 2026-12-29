# Privacy and security baseline

- Local-first, optional account; clearly explain cloud sync and consent. Do not send audio or transcripts to third parties by default.
- Request microphone, camera, photo and notification access when the user enables the feature. Handle denial and revocation. Add Apple usage descriptions, macOS sandbox entitlements, Android permissions and any Windows packaging capabilities when their adapters are integrated.
- Private app storage, secure OS keychain/keystore for tokens; never put secrets into source, logs, exports or widgets. Evaluate database encryption threat model before release.
- Explicit opt-in to save recordings/transcripts; default discard raw capture after processing. Temporary files cleaned on success, cancel, timeout and next launch.
- Local learning-event aggregation with ability to reset; no hidden collection of messages from Telegram/browser. Share receives only content explicitly sent.
- Sanitize and size-limit imported text/images; validate file paths, MIME and decompression. Version and hash downloaded model files; use trusted HTTPS source.
- Logs should record diagnostic codes and timings only, not user words, meanings, text, images, audio or auth tokens.
- Exports/backup: warn before sharing personal data, validate import schema, no tokens; deletion removes local and cloud data according to explicitly documented retention.
- Future backend: per-user access control, TLS, server-side authorization, rate limits, idempotent sync, conflict handling and deletion/restore tests.
