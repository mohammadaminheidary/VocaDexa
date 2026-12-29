# Roadmap and selected scope

## Phase 0 — scaffold
Project layout, contracts, architecture, data model plan, safe bootstrap script, four native runners and a widget smoke test. Establish Android, iOS, macOS and Windows build baselines on their supported hosts. Record any toolchain blockers before starting feature work.

## Phase 1 — offline foundation
The [database foundation](database.md) establishes the version 1 Drift schema, Riverpod composition, and initial profile, vocabulary and review persistence. Upcoming work includes GoRouter, FA/EN localization, RTL/LTR, light/dark theme and an accessible app shell that adapts to window size and input. Resolve the scaffold's Material import deprecation when adding the app shell. Onboarding/home, vocabulary CRUD (FA/EN meanings, examples/translations, POS, synonyms/antonyms, image, favorites, search/filter, duplicates, learning status), nested collections, details/add screens. Flashcards and an FSRS engine, with reference-vector tests. Local profile/settings. Word export and reset baseline.

## Phase 2 — study and progress
TTS and listening; MCQ, writing, spelling, cloze, matching and personal quizzes; speaking mode depends on phase 3. Practice sessions, accuracy, progress charts, count total/learned/due, history/calendar, study time, daily goals, streak and collection progress. Local notifications. Adaptive event logging and deterministic practice personalization/forgetting prediction using FSRS. All offline.

## Phase 3 — scan and speech
Build the typed text scanner for tokenization, comparisons, duplicate-aware highlighting and add/known/ignore feedback. Complete the TinyASR license decision and native proof of concept for each target before adding audio capture, live transcription, offline speech-to-text and spoken answers. Validate OCR from image files on desktop and camera/image input on mobile. Add the personal reading library and mobile share or desktop file handoff. Reuse the scanner across inputs and request native permissions when needed.

## Phase 4 — personalized discovery and cloud
Licensed lexicon/candidate source; new-word ranking, learner features, weak-point identification, recommendation feedback and evaluation; optional on-device ML if benchmark benefit. Optional registration/login, profile sync, cloud backup and cross-device sync with deletion and restore. Smart notification timing, home screen widget. Choose backend/auth/cloud stack via ADR before implementing. 
## Deferred / scope conflict
Conversation page selected, but generative AI conversation capability was not selected. Reserve route/module only, pending a user decision. PDF import, image-to-word meaning generation, Anki/CSV import, dedicated pronunciation grading, generative stories and automatic translations are not in approved feature scope. 
## Acceptance
Each phase requires relevant tests, documented dependency licenses and native validation on supported targets for the features it changes. Keep core study available offline without an account. See [platform requirements](platforms.md) for build hosts and adapter validation.
