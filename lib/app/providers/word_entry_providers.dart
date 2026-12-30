import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/audio/platform_pronunciation_service.dart';
import '../../core/audio/pronunciation_service.dart';
import '../../features/collections/data/drift_collection_repository.dart';
import '../../features/collections/domain/collection_repository.dart';
import '../../features/profile/domain/profile_repository.dart';
import '../../features/speech/data/android_speech_capture.dart';
import '../../features/speech/data/demo_speech.dart';
import '../../features/speech/data/tinyasr_recognizer.dart';
import '../../features/speech/domain/speech_capture.dart';
import '../../features/speech/domain/speech_recognizer.dart';
import '../../features/vocabulary/domain/add_word.dart';
import 'database_providers.dart';

final collectionRepositoryProvider = Provider<CollectionRepository>(
  (ref) => DriftCollectionRepository(ref.watch(databaseProvider)),
);

final addWordProvider = Provider<AddWord>(
  (ref) => AddWord(
    ref.watch(vocabularyRepositoryProvider),
    ref.watch(collectionRepositoryProvider),
    ref.watch(reviewRepositoryProvider),
    ref.watch(databaseProvider).transaction,
  ),
);

final wordEntryProfileProvider = FutureProvider.autoDispose<LocalProfile>((
  ref,
) {
  final profiles = ref.watch(profileRepositoryProvider);
  return ref.watch(databaseProvider).transaction(() async {
    final existing = await profiles.findFirst();
    return existing ??
        await profiles.create(
          locale: 'en',
          sourceLanguage: 'fa',
          targetLanguage: 'en',
          timezone: 'UTC',
        );
  });
});

final wordEntryCollectionsProvider =
    StreamProvider.autoDispose<List<WordCollection>>((ref) async* {
      final collections = ref.watch(collectionRepositoryProvider);
      final profile = await ref.watch(wordEntryProfileProvider.future);
      yield* collections.watchCollections(profile.id);
    });

bool get _useTinyAsr =>
    kDebugMode &&
    !kIsWeb &&
    defaultTargetPlatform == TargetPlatform.android &&
    const bool.fromEnvironment('VOCADEXA_TINYASR_POC');

final speechCaptureProvider = Provider<SpeechCaptureSource>(
  (ref) =>
      _useTinyAsr ? AndroidSpeechCaptureSource() : DemoSpeechCaptureSource(),
);
final speechRecognizerProvider = Provider<SpeechRecognizer>(
  (ref) => _useTinyAsr ? TinyAsrRecognizer() : DemoSpeechRecognizer(),
);
final pronunciationProvider = Provider<PronunciationService>(
  (ref) => PlatformPronunciationService(),
);
