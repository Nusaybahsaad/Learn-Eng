import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/speak_button.dart';
import '../../level/data/level_repository.dart';
import '../data/level_words_repository.dart';
import '../data/vocab_repository.dart';
import '../domain/level_word.dart';
import '../domain/vocab_entry.dart';

const _category = LearningCategory.vocabulary;

/// Oxford word list of the learner's current level only (A1–C1).
class LevelWordsTab extends ConsumerStatefulWidget {
  const LevelWordsTab({super.key});

  @override
  ConsumerState<LevelWordsTab> createState() => _LevelWordsTabState();
}

class _LevelWordsTabState extends ConsumerState<LevelWordsTab> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final level = ref.watch(currentLevelProvider);
    return AsyncValueView(
      value: ref.watch(levelWordsProvider),
      data: (all) {
        final words = all.where((w) => w.matches(_query)).toList();
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: l10n.search,
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.levelWordsHeader(level.code, all.length),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
              ),
            ),
            Expanded(
              child: words.isEmpty
                  ? EmptyState(message: l10n.emptyList)
                  : ListView.separated(
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: words.length,
                      separatorBuilder: (_, _) =>
                          const Divider(height: 1, indent: 16, endIndent: 16),
                      itemBuilder: (_, i) => _WordTile(word: words[i]),
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _WordTile extends StatelessWidget {
  const _WordTile({required this.word});

  final LevelWord word;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      onTap: () => showLevelWordSheet(context, word),
      title: Text(
        word.word,
        textDirection: TextDirection.ltr,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        word.arabic,
        textDirection: TextDirection.rtl,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (word.partsOfSpeech.isNotEmpty)
            Text(
              word.partsOfSpeech.join(' · '),
              style: theme.textTheme.labelSmall?.copyWith(
                color: _category.color,
                fontWeight: FontWeight.bold,
              ),
            ),
          SpeakButton(
            text: word.word,
            asset: word.audioAsset,
            color: _category.color,
          ),
        ],
      ),
    );
  }
}

/// Full card of one word: meaning, definition, collocations and example.
Future<void> showLevelWordSheet(BuildContext context, LevelWord word) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, controller) =>
          _WordDetails(word: word, controller: controller),
    ),
  );
}

class _WordDetails extends ConsumerWidget {
  const _WordDetails({required this.word, required this.controller});

  final LevelWord word;
  final ScrollController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final saved = (ref.watch(myWordsProvider).value ?? const []).any(
      (e) => e.source == VocabSource.wordList && e.logId == word.id,
    );

    Widget section(String title, Widget child) => Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              color: _category.color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );

    return ListView(
      controller: controller,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      children: [
        Row(
          textDirection: TextDirection.ltr,
          children: [
            Expanded(
              child: Text(
                word.word,
                textDirection: TextDirection.ltr,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SpeakButton(
              text: word.word,
              asset: word.audioAsset,
              color: _category.color,
              size: 32,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          word.arabic,
          textDirection: TextDirection.rtl,
          style: theme.textTheme.titleMedium?.copyWith(
            color: _category.color,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (word.partsOfSpeech.isNotEmpty) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final p in word.partsOfSpeech)
                Chip(
                  label: Text(partOfSpeechLabel(p)),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
        if (word.definition.isNotEmpty)
          section(
            l10n.wordDefinition,
            Text(word.definition, textDirection: TextDirection.ltr),
          ),
        if (word.collocations.isNotEmpty)
          section(
            l10n.wordCollocations,
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final c in word.collocations)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Text(
                      '• $c',
                      textDirection: TextDirection.ltr,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
          ),
        if (word.example.isNotEmpty)
          section(
            l10n.wordExample,
            Row(
              textDirection: TextDirection.ltr,
              children: [
                Expanded(
                  child: Text(
                    '“${word.example}”',
                    textDirection: TextDirection.ltr,
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                ),
                SpeakButton(
                  text: word.example,
                  asset: word.exampleAudioAsset,
                  color: _category.color,
                ),
              ],
            ),
          ),
        const SizedBox(height: 24),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: _category.color,
            foregroundColor: _category.onColor,
          ),
          onPressed: saved
              ? null
              : () {
                  ref
                      .read(vocabRepositoryProvider)
                      .add(
                        VocabEntry(
                          source: VocabSource.wordList,
                          logId: word.id,
                          word: word.word,
                          meaning: word.arabic,
                          description: word.example,
                        ),
                      );
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(l10n.addedToMyWords)));
                },
          icon: Icon(saved ? Icons.check : Icons.bookmark_add_rounded),
          label: Text(saved ? l10n.alreadyInMyWords : l10n.addToMyWords),
        ),
      ],
    );
  }
}
