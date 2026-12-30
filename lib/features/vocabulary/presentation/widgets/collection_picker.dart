import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/providers/word_entry_providers.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/theme/app_tokens.dart';
import '../add_word_view_model.dart';
import 'word_entry_field.dart';

class CollectionPicker extends ConsumerStatefulWidget {
  const CollectionPicker({super.key});

  @override
  ConsumerState<CollectionPicker> createState() => _CollectionPickerState();
}

class _CollectionPickerState extends ConsumerState<CollectionPicker> {
  final _name = TextEditingController();
  bool _creating = false;
  bool _emptyName = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final actionStyle = TextButton.styleFrom(
      foregroundColor: AppPalette.of(context).strongAccent,
    );
    final collections = ref.watch(wordEntryCollectionsProvider);
    final selection = ref.watch(addWordViewModelProvider);
    final model = ref.read(addWordViewModelProvider.notifier);
    void create() {
      if (!model.stageCollection(_name.text, collections.value ?? [])) {
        setState(() => _emptyName = true);
        return;
      }
      _name.clear();
      FocusScope.of(context).unfocus();
      setState(() {
        _creating = false;
        _emptyName = false;
      });
    }

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: FractionallySizedBox(
        heightFactor: .82,
        child: SafeArea(
          top: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.xl,
                  0,
                  AppSpace.xl,
                  AppSpace.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      strings.chooseCollections,
                      style: theme.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppSpace.sm),
                    Expanded(
                      child: ListView(
                        children: [
                          switch (collections) {
                            AsyncData(:final value)
                                when value.isEmpty &&
                                    selection.newCollections.isEmpty =>
                              EntryMessage(strings.noCollections),
                            AsyncLoading() => const LinearProgressIndicator(),
                            AsyncError() => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                EntryMessage(
                                  strings.collectionLoadFailed,
                                  error: true,
                                ),
                                TextButton(
                                  style: actionStyle,
                                  onPressed: () => ref.invalidate(
                                    wordEntryCollectionsProvider,
                                  ),
                                  child: Text(strings.retry),
                                ),
                              ],
                            ),
                            _ => const SizedBox.shrink(),
                          },
                          for (final collection in collections.value ?? [])
                            CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(collection.label),
                              value: selection.collections.any(
                                (item) => item.id == collection.id,
                              ),
                              onChanged: (_) =>
                                  model.toggleCollection(collection),
                            ),
                          for (final name in selection.newCollections)
                            CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(name),
                              value: true,
                              onChanged: (_) => model.removeNewCollection(name),
                            ),
                          if (_creating) ...[
                            const SizedBox(height: AppSpace.sm),
                            TextField(
                              autofocus: true,
                              controller: _name,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => create(),
                              decoration: InputDecoration(
                                labelText: strings.collectionName,
                                errorText: _emptyName
                                    ? strings.collectionNameRequired
                                    : null,
                                border: const OutlineInputBorder(),
                              ),
                            ),
                          ],
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: TextButton.icon(
                              style: actionStyle,
                              onPressed: _creating
                                  ? create
                                  : () => setState(() => _creating = true),
                              icon: const Icon(
                                Icons.create_new_folder_outlined,
                              ),
                              label: Text(strings.createCollection),
                            ),
                          ),
                        ],
                      ),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(strings.done),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
