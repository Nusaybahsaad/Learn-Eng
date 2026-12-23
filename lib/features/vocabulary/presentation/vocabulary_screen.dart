import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../core/widgets/speak_button.dart';
import '../../lessons/presentation/exercise_player.dart';
import '../../lessons/presentation/lesson_screen.dart';
import '../../study_timer/presentation/session_duration_sheet.dart';
import '../../study_timer/presentation/study_session_scope.dart';
import '../data/vocab_repository.dart';
import '../domain/vocab_entry.dart';
import 'level_words_tab.dart';
import 'new_words_section.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.vocabulary;

/// Vocabulary component: the Oxford word list of the learner's level,
/// Admin flashcards per level (FR-10.2) and "My words" collected from
/// Reading & Listening (FR-10.3).
class VocabularyScreen extends StatelessWidget {
  const VocabularyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: CategoryAppBar(
          category: _category,
          bottom: TabBar(
            labelColor: _category.onColor,
            unselectedLabelColor: _category.onColor.withValues(alpha: 0.7),
            indicatorColor: _category.onColor,
            tabs: [
              Tab(text: l10n.levelWordList),
              Tab(text: l10n.flashcards),
              Tab(text: l10n.myWords),
            ],
          ),
        ),
        body: const ResponsiveBody(
          child: TabBarView(
            children: [
              LevelWordsTab(),
              LessonListView(category: _category),
              _MyWordsTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class _MyWordsTab extends ConsumerStatefulWidget {
  const _MyWordsTab();

  @override
  ConsumerState<_MyWordsTab> createState() => _MyWordsTabState();
}

class _MyWordsTabState extends ConsumerState<_MyWordsTab> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AsyncValueView(
      value: ref.watch(myWordsProvider),
      data: (all) {
        final q = _query.toLowerCase();
        final words = q.isEmpty
            ? all
            : all
                  .where(
                    (w) =>
                        w.word.toLowerCase().contains(q) ||
                        w.meaning.toLowerCase().contains(q),
                  )
                  .toList();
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
            if (all.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: _category.color,
                      foregroundColor: _category.onColor,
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
                    icon: const Icon(Icons.style_rounded),
                    label: Text(l10n.reviewMyWords),
                  ),
                ),
              ),
            Expanded(
              child: words.isEmpty
                  ? EmptyState(message: l10n.noWordsYet)
                  : ListView.builder(
                      itemCount: words.length,
                      itemBuilder: (_, i) =>
                          VocabTile(entry: words[i], color: _category.color),
                    ),
            ),
          ],
        );
      },
    );
  }
}

/// Reviews "My words" as flashcards inside a timed session (FR-10.3/10.4).
class MyWordsReviewScreen extends ConsumerWidget {
  const MyWordsReviewScreen({super.key, required this.minutes});

  final int minutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: CategoryAppBar(category: _category, title: context.l10n.myWords),
      body: ResponsiveBody(
        child: StudySessionScope(
          category: _category,
          minutes: minutes,
          child: AsyncValueView(
            value: ref.watch(myWordsProvider),
            data: (words) => words.isEmpty
                ? const EmptyState()
                : _ReviewDeck(words: [...words]..shuffle()),
          ),
        ),
      ),
    );
  }
}

class _ReviewDeck extends StatefulWidget {
  const _ReviewDeck({required this.words});

  final List<VocabEntry> words;

  @override
  State<_ReviewDeck> createState() => _ReviewDeckState();
}

class _ReviewDeckState extends State<_ReviewDeck> {
  late final List<VocabEntry> _queue = widget.words;
  int _index = 0;
  bool _flipped = false;

  void _answer(bool knew) {
    setState(() {
      final current = _queue[_index];
      if (!knew) _queue.add(current); // show again later
      _index = (_index + 1) % _queue.length;
      _flipped = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final w = _queue[_index];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          FlipCard(
            front: w.word,
            back: w.meaning,
            subtitle: w.description,
            flipped: _flipped,
            onTap: () => setState(() => _flipped = !_flipped),
          ),
          const SizedBox(height: 8),
          Center(
            child: SpeakButton(
              text: w.word,
              asset: w.audioAsset,
              color: _category.color,
              size: 36,
            ),
          ),
          const SizedBox(height: 16),
          if (_flipped)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _answer(false),
                    child: Text(l10n.reviewAgain),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => _answer(true),
                    child: Text(l10n.iKnewIt),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
