import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers/word_entry_providers.dart';
import '../../collections/domain/collection_repository.dart';
import '../domain/add_word.dart';
import '../domain/vocabulary_repository.dart';
import '../domain/word_normalization.dart';

enum EntryFieldKind { word, persian, definition, note }

typedef EntryField = ({EntryFieldKind kind, int? meaningId});
const EntryField wordField = (kind: EntryFieldKind.word, meaningId: null);
const EntryField noteField = (kind: EntryFieldKind.note, meaningId: null);

enum SavePhase { editing, saving, saved }

enum SaveError { duplicate, unavailableCollection, failed }

final addWordViewModelProvider =
    NotifierProvider.autoDispose<AddWordViewModel, AddWordState>(
      AddWordViewModel.new,
    );

final wordMatchesProvider = FutureProvider.autoDispose<WordMatches?>((
  ref,
) async {
  final (headword, part) = ref.watch(
    addWordViewModelProvider.select(
      (form) =>
          (normalizeWordKey(form.text(wordField), language: 'en'), form.part),
    ),
  );
  if (headword.isEmpty) return null;
  final addWord = ref.watch(addWordProvider);
  final profile = ref.watch(wordEntryProfileProvider.future);
  final ready = Completer<bool>();
  final debounce = Timer(
    const Duration(milliseconds: 180),
    () => ready.complete(true),
  );
  ref.onDispose(() {
    debounce.cancel();
    if (!ready.isCompleted) ready.complete(false);
  });
  if (!await ready.future || !ref.mounted) return null;
  return addWord.findMatches((await profile).id, headword, part);
}, retry: (_, _) => null);

class AddWordState {
  const AddWordState({
    this.fields = const {},
    this.meaningIds = const [0],
    this.part = WordPartOfSpeech.other,
    this.favorite = false,
    this.collections = const [],
    this.newCollections = const [],
    this.validated = false,
    this.phase = SavePhase.editing,
    this.error,
  });

  final Map<EntryField, String> fields;
  final List<int> meaningIds;
  final WordPartOfSpeech part;
  final bool favorite;
  final List<WordCollection> collections;
  final List<String> newCollections;
  final bool validated;
  final SavePhase phase;
  final SaveError? error;

  String text(EntryField field) => fields[field] ?? '';
  List<MeaningDraft> get meanings => [
    for (final id in meaningIds)
      MeaningDraft(
        persian: text((kind: EntryFieldKind.persian, meaningId: id)),
        english: text((kind: EntryFieldKind.definition, meaningId: id)),
      ),
  ];
  bool get hasWord =>
      normalizeWordKey(text(wordField), language: 'en').isNotEmpty;
  bool get hasMeaning => meanings.any((meaning) => !meaning.isEmpty);
  bool get dirty =>
      phase != SavePhase.saved &&
      (fields.values.any((text) => text.isNotEmpty) ||
          meaningIds.length > 1 ||
          part != WordPartOfSpeech.other ||
          favorite ||
          collections.isNotEmpty ||
          newCollections.isNotEmpty);

  AddWordState copyWith({
    Map<EntryField, String>? fields,
    List<int>? meaningIds,
    WordPartOfSpeech? part,
    bool? favorite,
    List<WordCollection>? collections,
    List<String>? newCollections,
    bool? validated,
    SavePhase? phase,
    SaveError? error,
  }) => AddWordState(
    fields: fields ?? this.fields,
    meaningIds: meaningIds ?? this.meaningIds,
    part: part ?? this.part,
    favorite: favorite ?? this.favorite,
    collections: collections ?? this.collections,
    newCollections: newCollections ?? this.newCollections,
    validated: validated ?? this.validated,
    phase: phase ?? this.phase,
    error: error,
  );
}

class AddWordViewModel extends Notifier<AddWordState> {
  int _nextMeaning = 1;

  @override
  AddWordState build() => const AddWordState();

  void updateText(EntryField field, String value) {
    if (state.phase == SavePhase.editing && state.text(field) != value) {
      state = state.copyWith(fields: {...state.fields, field: value});
    }
  }

  void toggleFavorite() => state = state.copyWith(favorite: !state.favorite);
  void selectPart(WordPartOfSpeech part) => state = state.copyWith(part: part);
  void addMeaning() =>
      state = state.copyWith(meaningIds: [...state.meaningIds, _nextMeaning++]);

  void removeMeaning(int id) {
    if (state.meaningIds.length <= 1) return;
    state = state.copyWith(
      meaningIds: state.meaningIds.where((item) => item != id).toList(),
      fields: Map.of(state.fields)
        ..removeWhere((field, _) => field.meaningId == id),
    );
  }

  void toggleCollection(WordCollection collection) {
    final selected = state.collections.any((item) => item.id == collection.id);
    state = state.copyWith(
      collections: [
        for (final item in state.collections)
          if (item.id != collection.id) item,
        if (!selected) collection,
      ],
    );
  }

  bool stageCollection(String input, List<WordCollection> existing) {
    final name = input.trim();
    if (name.isEmpty) return false;
    final key = name.toLowerCase();
    final match = existing
        .where((item) => item.label.toLowerCase() == key)
        .firstOrNull;
    if (match != null) {
      if (!state.collections.any((item) => item.id == match.id)) {
        toggleCollection(match);
      }
    } else if (!state.newCollections.any((item) => item.toLowerCase() == key)) {
      state = state.copyWith(newCollections: [...state.newCollections, name]);
    }
    return true;
  }

  void removeNewCollection(String name) => state = state.copyWith(
    newCollections: state.newCollections.where((item) => item != name).toList(),
  );

  Future<bool> save() async {
    final draft = state;
    if (draft.phase != SavePhase.editing) return false;
    if (!draft.hasWord || !draft.hasMeaning) {
      state = draft.copyWith(validated: true);
      return false;
    }
    state = draft.copyWith(phase: SavePhase.saving);
    final addWord = ref.read(addWordProvider);
    try {
      final profile = await ref.read(wordEntryProfileProvider.future);
      await addWord.save(
        profile.id,
        headword: draft.text(wordField),
        part: draft.part,
        meanings: draft.meanings,
        favorite: draft.favorite,
        note: draft.text(noteField),
        collectionIds: draft.collections.map((item) => item.id),
        newCollectionNames: draft.newCollections,
      );
      if (ref.mounted) state = state.copyWith(phase: SavePhase.saved);
      return true;
    } on VocabularyWriteException catch (error) {
      _saveFailed(switch (error.failure) {
        VocabularyWriteFailure.duplicateWord ||
        VocabularyWriteFailure.duplicateSense => SaveError.duplicate,
        _ => SaveError.failed,
      });
    } on UnavailableCollection {
      _saveFailed(SaveError.unavailableCollection);
    } catch (_) {
      _saveFailed(SaveError.failed);
    }
    return false;
  }

  void _saveFailed(SaveError error) {
    if (ref.mounted)
      state = state.copyWith(phase: SavePhase.editing, error: error);
  }
}
