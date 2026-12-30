# Intelligence architecture

## Speech pipeline
Microphone permission -> record PCM frames -> SpeechRecognizer port -> streaming partial/final transcript -> editable text -> TextScanner -> review candidates. Finalize on stop, cancel safely, handle interruptions and missing models; never treat an ASR guess as confirmed. For spoken responses compare normalized expected vs recognized words; ASR is not a phoneme-level pronunciation score.

The [TinyASR Android proof of concept](tinyasr-android-poc.md) exposes native dictation in an opt-in ARM64 debug build. It verifies the separately installed bilingual and VAD files and performs FFI work off the UI isolate. Standard builds use the simulation. The [speech provider decision](decisions/002-speech-provider.md) records the pinned revisions and distribution status. Validate latency, memory, power use, and recognition on representative Android devices before adopting the engine in production.

## Vocabulary scanning
Inputs: typed/pasted text, ASR, OCR and share. Normalize for case and Unicode, tokenize English while retaining original text offsets for highlights. Query the personal lexicon in batches; distinguish exact matches, possible variants, not-registered words. Punctuation, contractions, hyphenation, repeated tokens and language mixing need tests. Optional future lemma matching can be a replaceable analyzer enhancement; not selected as a mandatory feature. Deduplicated suggestions retain all source spans. User can mark already known, add, ignore or correct a word, and select a sense/meaning. Persist feedback, not the full transcript unless explicitly saved. OCR uses the same pipeline after user correction.

## Adaptive learning
Capture local event signals: correct/incorrect, time-to-answer, exercise type, word/card ID, review rating, recommendation impression/accept/reject, recent study frequency. Never equate absence from collection with ignorance. FSRS schedules *existing* cards, measures retrievability, and predicts due reviews. Recommendations rank *new* words from a separately licensed candidate lexicon (frequency, topic/category, known-word exclusion, estimated level, recently seen text, feedback); scan candidates are available without an external lexicon. A ranked exercise selector uses weak skill/word groups and recent attempts. Cold start: user-set level/goal and simple deterministic score. As feedback accumulates, update bounded user weights and confidence, with exploration and duplicate suppression. Later train/evaluate an optional ranking model only if baseline metrics justify it. No mandatory external LLM.

Metrics: acceptance/skip rate, repeated dismissals, review completion, accuracy and actual retention over time; evaluate time-split data, avoid leakage from future answers; track calibration and compare baseline vs personalized ranker. User controls suggestions, can reset learned profile, and sees reason codes (e.g. recently scanned / weak topic). Engine must remain replaceable and offline.

## Boundaries
Ports live in feature domain; adapters implement them without leaking platform or model types. See speech, text_scanner and recommendations contracts. The Android proof-of-concept script provisions model files separately. The app carries no training pipeline or cloud recognition service.
