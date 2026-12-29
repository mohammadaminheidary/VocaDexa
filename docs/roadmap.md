# Roadmap and selected scope

## Phase 0 — scaffold
This branch: project layout, contracts, architectural decisions, data model plan, bootstrap script and smoke test. No feature logic or real interface.

## Phase 1 — offline foundation
Generate native host projects, validate Flutter tooling; add Riverpod, GoRouter and Drift when used; localization FA/EN RTL/LTR, light/dark theme and accessible app shell. Onboarding/home, vocabulary CRUD (FA/EN meanings, examples/translations, POS, synonyms/antonyms, image, favorites, search/filter, duplicates, learning status), nested collections, details/add screens. Flashcards and FSRS review; unit and migration tests. Local profile/settings. Word export and reset baseline.

## Phase 2 — study and progress
TTS and listening; MCQ, writing, spelling, cloze, matching and personal quizzes; speaking mode depends on phase 3. Practice sessions, accuracy, progress charts, count total/learned/due, history/calendar, study time, daily goals, streak and collection progress. Local notifications. Adaptive event logging and deterministic practice personalization/forgetting prediction using FSRS. All offline.

## Phase 3 — scan and speech
Typed text scanner: tokenization, comparisons, duplicate-aware highlighting, registered vs not registered, add/known/ignore feedback. TinyASR license decision, native PoC and device benchmarks before integration: audio capture, live transcription, offline speech-to-text, speech-based word input/extraction, spoken answers. OCR camera/image, personal reading library, browser/Telegram share handoff. Reuse scanner after each input; gate native permissions. Do not claim pronunciation grading.

## Phase 4 — personalized discovery and cloud
Licensed lexicon/candidate source; new-word ranking, learner features, weak-point identification, recommendation feedback and evaluation; optional on-device ML if benchmark benefit. Optional registration/login, profile sync, cloud backup and cross-device sync with deletion and restore. Smart notification timing, home screen widget. Choose backend/auth/cloud stack via ADR before implementing. 
## Deferred / scope conflict
Conversation page selected, but generative AI conversation capability was not selected. Reserve route/module only, pending a user decision. PDF import, image-to-word meaning generation, Anki/CSV import, dedicated pronunciation grading, generative stories and automatic translations are not in approved feature scope. 
## Acceptance
Each phase requires passing relevant tests and real devices for platform integrations, documented dependency licenses, and no feature hidden behind unnecessary network/account requirements.
