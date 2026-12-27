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

  /// Selected part-of-speech code; `null` shows every group.
  String? _pos;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final level = ref.watch(currentLevelProvider);
    return AsyncValueView(
      value: ref.watch(levelWordsProvider),
      data: (all) {
        final searched = all.where((w) => w.matches(_query)).toList();

        // Count of each part of speech among the searched words.
        final counts = <String, int>{};
        for (final w in searched) {
          for (final p in w.partsOfSpeech) {
            counts[p] = (counts[p] ?? 0) + 1;
          }
        }
        final codes = counts.keys.toList()
          ..sort((a, b) => partOfSpeechRank(a).compareTo(partOfSpeechRank(b)));

        // Rows of the list: a group header followed by its words.
        final rows = <_Row>[];
        void addGroup(String code, List<LevelWord> words) {
          if (words.isEmpty) return;
          rows.add(_HeaderRow(code, words.length));
          rows.addAll(words.map((w) => _WordRow(w, code)));
        }

        if (_pos != null) {
          addGroup(
            _pos!,
            searched.where((w) => w.partsOfSpeech.contains(_pos)).toList(),
          );
        } else {
          // Every word sits once, under its main (first) part of speech.
          final groups = <String, List<LevelWord>>{};
          for (final w in searched) {
            final code = w.partsOfSpeech.isEmpty ? '' : w.partsOfSpeech.first;
            groups.putIfAbsent(code, () => []).add(w);
          }
          final keys = groups.keys.toList()
            ..sort(
              (a, b) => partOfSpeechRank(a).compareTo(partOfSpeechRank(b)),
            );
          for (final k in keys) {
            addGroup(k, groups[k]!);
          }
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: l10n.search,
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _PosChip(
                    label: '${l10n.allFilter} · ${searched.length}',
                    selected: _pos == null,
                    onTap: () => setState(() => _pos = null),
                  ),
                  for (final c in codes)
                    _PosChip(
                      label: '${partOfSpeechGroupLabel(c)} · ${counts[c]}',
                      icon: partOfSpeechIcon(c),
                      selected: _pos == c,
                      onTap: () => setState(() => _pos = _pos == c ? null : c),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.levelWordsHeader(level.code, all.length),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              ),
            ),
            Expanded(
              child: rows.isEmpty
                  ? EmptyState(message: l10n.emptyList)
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                      itemCount: rows.length,
                      itemBuilder: (_, i) => switch (rows[i]) {
                        _HeaderRow(:final code, :final count) => _GroupHeader(
                          code: code,
                          count: count,
                        ),
                        _WordRow(:final word, :final group) => _WordTile(
                          word: word,
                          group: group,
                        ),
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

sealed class _Row {
  const _Row();
}

class _HeaderRow extends _Row {
  const _HeaderRow(this.code, this.count);
  final String code;
  final int count;
}

class _WordRow extends _Row {
  const _WordRow(this.word, this.group);
  final LevelWord word;
  final String group;
}

class _PosChip extends StatelessWidget {
  const _PosChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: FilterChip(
        label: Text(label),
        avatar: icon == null
            ? null
            : Icon(
                icon,
                size: 18,
                color: selected ? _category.onColor : _category.color,
              ),
        showCheckmark: false,
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: _category.color,
        labelStyle: TextStyle(
          color: selected ? _category.onColor : null,
          fontWeight: selected ? FontWeight.bold : FontWeight.w500,
        ),
        side: BorderSide(
          color: selected
              ? _category.color
              : _category.color.withValues(alpha: 0.35),
        ),
        shape: const StadiumBorder(),
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({required this.code, required this.count});

  final String code;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 18, 4, 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: _category.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              partOfSpeechIcon(code),
              size: 18,
              color: _category.color,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            partOfSpeechGroupLabel(code),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            partOfSpeechArabic(code),
            textDirection: TextDirection.rtl,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: _category.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$count',
              style: theme.textTheme.labelMedium?.copyWith(
                color: _category.color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WordTile extends StatelessWidget {
  const _WordTile({required this.word, required this.group});

  final LevelWord word;

  /// Part of speech of the group the tile is shown under.
  final String group;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // Other parts of speech the word also belongs to.
    final others = word.partsOfSpeech.where((p) => p != group).toList();
    final ltr = Directionality.of(context) == TextDirection.ltr;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      elevation: 0,
      color: scheme.surfaceContainerHigh,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: () => showLevelWordSheet(context, word),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 6, 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            word.word,
                            textDirection: TextDirection.ltr,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        for (final p in others)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(start: 6),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: scheme.outlineVariant,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                p,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.outline,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (word.arabic.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        word.arabic,
                        textDirection: TextDirection.rtl,
                        textAlign: ltr ? TextAlign.left : TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SpeakButton(
                text: word.word,
                asset: word.audioAsset,
                color: _category.color,
              ),
            ],
          ),
        ),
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
