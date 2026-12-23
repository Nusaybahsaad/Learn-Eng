import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../core/widgets/speak_button.dart';
import '../data/vocab_repository.dart';
import '../domain/vocab_entry.dart';

/// Lists / adds / edits the new words of one reading or listening log
/// (FR-5.3, FR-5.4, FR-5.6, FR-6.7).
class NewWordsSection extends ConsumerWidget {
  const NewWordsSection({
    super.key,
    required this.logId,
    required this.source,
    this.color,
  });

  final String logId;
  final VocabSource source;
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final words = ref.watch(logWordsProvider(logId)).value ?? const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          '${l10n.newWords} (${words.length})',
          trailing: TextButton.icon(
            onPressed: () =>
                addWordFlow(context, ref, logId: logId, source: source),
            icon: const Icon(Icons.add),
            label: Text(l10n.addWord),
          ),
        ),
        if (words.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              l10n.noWordsYet,
              style: TextStyle(color: Theme.of(context).colorScheme.outline),
            ),
          ),
        for (final w in words) VocabTile(entry: w, color: color),
      ],
    );
  }
}

class VocabTile extends ConsumerWidget {
  const VocabTile({super.key, required this.entry, this.color});

  final VocabEntry entry;
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return ListTile(
      leading: Icon(Icons.bookmark_rounded, color: color),
      title: Text(
        entry.word,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        [
          entry.meaning,
          if (entry.description.isNotEmpty) entry.description,
        ].join('\n'),
      ),
      isThreeLine: entry.description.isNotEmpty,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SpeakButton(text: entry.word, asset: entry.audioAsset, color: color),
          PopupMenuButton<String>(
            onSelected: (v) async {
              final repo = ref.read(vocabRepositoryProvider);
              if (v == 'edit') {
                final updated = await showWordDialog(context, initial: entry);
                if (updated != null) await repo.update(updated);
              } else if (v == 'delete') {
                final ok = await showConfirmDialog(
                  context,
                  message: l10n.deleteConfirm,
                  destructive: true,
                );
                if (ok) await repo.delete(entry.id);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
              PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
            ],
          ),
        ],
      ),
    );
  }
}

Future<void> addWordFlow(
  BuildContext context,
  WidgetRef ref, {
  required String logId,
  required VocabSource source,
  String? prefill,
}) async {
  final entry = await showWordDialog(
    context,
    initial: VocabEntry(
      source: source,
      logId: logId,
      word: prefill ?? '',
      meaning: '',
    ),
  );
  if (entry != null) ref.read(vocabRepositoryProvider).add(entry);
}

/// Word / meaning / short description form.
Future<VocabEntry?> showWordDialog(
  BuildContext context, {
  required VocabEntry initial,
}) {
  return showModalBottomSheet<VocabEntry>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _WordForm(initial: initial),
  );
}

class _WordForm extends StatefulWidget {
  const _WordForm({required this.initial});

  final VocabEntry initial;

  @override
  State<_WordForm> createState() => _WordFormState();
}

class _WordFormState extends State<_WordForm> {
  final _formKey = GlobalKey<FormState>();
  late final _word = TextEditingController(text: widget.initial.word);
  late final _meaning = TextEditingController(text: widget.initial.meaning);
  late final _desc = TextEditingController(text: widget.initial.description);

  @override
  void dispose() {
    _word.dispose();
    _meaning.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isEdit = widget.initial.id.isNotEmpty;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              isEdit ? l10n.editWord : l10n.addWord,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _word,
              autofocus: _word.text.isEmpty,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(labelText: l10n.word),
              validator: (v) => requiredValidator(context, v),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _meaning,
              autofocus: _word.text.isNotEmpty,
              decoration: InputDecoration(labelText: l10n.meaning),
              validator: (v) => requiredValidator(context, v),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _desc,
              maxLines: 2,
              decoration: InputDecoration(labelText: l10n.shortDescription),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                if (!_formKey.currentState!.validate()) return;
                Navigator.pop(
                  context,
                  widget.initial.copyWith(
                    word: _word.text.trim(),
                    meaning: _meaning.text.trim(),
                    description: _desc.text.trim(),
                  ),
                );
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
