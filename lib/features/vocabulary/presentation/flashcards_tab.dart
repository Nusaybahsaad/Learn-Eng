import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../core/widgets/responsive.dart';
import '../../../core/widgets/speak_button.dart';
import '../../study_timer/presentation/session_duration_sheet.dart';
import '../../study_timer/presentation/study_session_scope.dart';
import '../data/level_words_repository.dart';
import '../data/vocab_repository.dart';
import '../domain/level_word.dart';
import '../domain/vocab_entry.dart';

const _category = LearningCategory.vocabulary;

/// Flashcards built only from the learner's own words ("My words"). The tab
/// asks for the session length first, then opens the timed card session.
class FlashcardsTab extends ConsumerWidget {
  const FlashcardsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return AsyncValueView(
      value: ref.watch(myWordsProvider),
      data: (words) {
        if (words.isEmpty) {
          return EmptyState(message: l10n.flashcardsEmpty);
        }
        return Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: _category.color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.style_rounded,
                    size: 64,
                    color: _category.color,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.flashcardsCount(words.length),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.flashcardsIntro,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: _category.color,
                      foregroundColor: _category.onColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () async {
                      final m = await showSessionDurationSheet(
                        context,
                        _category,
                      );
                      if (m != null && context.mounted) {
                        context.push('${Routes.myWordsReview}?m=$m');
                      }
                    },
                    icon: const Icon(Icons.timer_outlined),
                    label: Text(l10n.startSession),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Timed flashcard session over "My words" (FR-10.3/10.4).
class FlashcardsSessionScreen extends ConsumerWidget {
  const FlashcardsSessionScreen({super.key, required this.minutes});

  final int minutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: CategoryAppBar(
        category: _category,
        title: context.l10n.flashcards,
      ),
      body: ResponsiveBody(
        child: StudySessionScope(
          category: _category,
          minutes: minutes,
          child: AsyncValueView(
            value: ref.watch(myWordsProvider),
            data: (words) => words.isEmpty
                ? EmptyState(message: context.l10n.flashcardsEmpty)
                : _Deck(words: words),
          ),
        ),
      ),
    );
  }
}

class _Deck extends StatefulWidget {
  const _Deck({required this.words});

  final List<VocabEntry> words;

  @override
  State<_Deck> createState() => _DeckState();
}

class _DeckState extends State<_Deck> {
  late List<VocabEntry> _queue;
  late int _total;
  int _known = 0;
  bool _flipped = false;

  @override
  void initState() {
    super.initState();
    _restart();
  }

  void _restart() {
    _queue = [...widget.words]..shuffle();
    _total = _queue.length;
    _known = 0;
    _flipped = false;
  }

  void _answer(bool knew) {
    setState(() {
      final current = _queue.removeAt(0);
      if (knew) {
        _known++;
      } else {
        _queue.add(current); // show again at the end
      }
      _flipped = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    if (_queue.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.emoji_events_rounded,
                size: 72,
                color: _category.color,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.flashcardsDone(_total),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: _category.color,
                  foregroundColor: _category.onColor,
                ),
                onPressed: () => setState(_restart),
                icon: const Icon(Icons.replay_rounded),
                label: Text(l10n.flashcardsRestart),
              ),
            ],
          ),
        ),
      );
    }

    final w = _queue.first;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 4, 0),
          child: Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: _known / _total,
                    minHeight: 8,
                    color: _category.color,
                    backgroundColor: _category.color.withValues(alpha: 0.15),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '$_known / $_total',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: _category.color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                tooltip: l10n.flashcardsRestart,
                onPressed: () => setState(_restart),
                icon: const Icon(Icons.shuffle_rounded),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: _Flashcard(
              key: ValueKey('${w.id}-$_flipped'),
              entry: w,
              flipped: _flipped,
              onTap: () => setState(() => _flipped = !_flipped),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          child: _flipped
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () => _answer(false),
                          icon: const Icon(Icons.replay_rounded),
                          label: Text(l10n.reviewAgain),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: _category.color,
                            foregroundColor: _category.onColor,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () => _answer(true),
                          icon: const Icon(Icons.check_rounded),
                          label: Text(l10n.iKnewIt),
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

/// One card. Front: the word, its parts of speech and pronunciation.
/// Back: meaning, definition, collocations and example — the full Oxford
/// entry for words saved from the word list, the learner's note otherwise.
class _Flashcard extends ConsumerWidget {
  const _Flashcard({
    super.key,
    required this.entry,
    required this.flipped,
    required this.onTap,
  });

  final VocabEntry entry;
  final bool flipped;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final LevelWord? info =
        entry.source == VocabSource.wordList && entry.logId.isNotEmpty
        ? ref.watch(levelWordByIdProvider(entry.logId)).value
        : null;
    final pos = info?.partsOfSpeech ?? const <String>[];

    Widget posChips() => Wrap(
      alignment: WrapAlignment.center,
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final p in pos)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: _category.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              partOfSpeechLabel(p),
              style: theme.textTheme.labelMedium?.copyWith(
                color: _category.color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );

    Widget section(String title, Widget child) => Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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

    final front = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          entry.word,
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        if (pos.isNotEmpty) ...[const SizedBox(height: 12), posChips()],
        const SizedBox(height: 12),
        SpeakButton(
          text: entry.word,
          asset: entry.audioAsset,
          color: _category.color,
          size: 40,
        ),
      ],
    );

    final example = info?.example ?? '';
    final back = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          textDirection: TextDirection.ltr,
          children: [
            Expanded(
              child: Text(
                entry.word,
                textDirection: TextDirection.ltr,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SpeakButton(
              text: entry.word,
              asset: entry.audioAsset,
              color: _category.color,
            ),
          ],
        ),
        if (pos.isNotEmpty) ...[
          const SizedBox(height: 8),
          Align(alignment: Alignment.centerLeft, child: posChips()),
        ],
        const SizedBox(height: 12),
        Text(
          entry.meaning,
          textDirection: TextDirection.rtl,
          style: theme.textTheme.titleLarge?.copyWith(
            color: _category.color,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (info != null && info.definition.isNotEmpty)
          section(
            l10n.wordDefinition,
            Text(info.definition, textDirection: TextDirection.ltr),
          ),
        if (info != null && info.collocations.isNotEmpty)
          section(
            l10n.wordCollocations,
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final c in info.collocations)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: scheme.outlineVariant),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      c,
                      textDirection: TextDirection.ltr,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
          ),
        if (example.isNotEmpty)
          section(
            l10n.wordExample,
            Row(
              textDirection: TextDirection.ltr,
              children: [
                Expanded(
                  child: Text(
                    '“$example”',
                    textDirection: TextDirection.ltr,
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                ),
                SpeakButton(
                  text: example,
                  asset: info!.exampleAudioAsset,
                  color: _category.color,
                ),
              ],
            ),
          )
        // Words typed by the learner: their own note / example.
        else if (info == null && entry.description.isNotEmpty)
          section(
            l10n.wordExample,
            Text(entry.description, textDirection: TextDirection.ltr),
          ),
      ],
    );

    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.9, end: 1),
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        builder: (_, scale, child) =>
            Transform.scale(scale: scale, child: child),
        child: Container(
          constraints: const BoxConstraints(minHeight: 320),
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          decoration: BoxDecoration(
            color: flipped
                ? scheme.surfaceContainerHigh
                : _category.color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _category.color.withValues(alpha: flipped ? 0.25 : 0.5),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 260),
                child: flipped ? back : Center(child: front),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  l10n.tapToFlip,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.outline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
