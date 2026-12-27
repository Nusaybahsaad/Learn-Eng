import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../data/vocab_repository.dart';
import 'flashcards_tab.dart';
import 'level_words_tab.dart';
import 'new_words_section.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.vocabulary;

/// Vocabulary component: the Oxford word list of the learner's level,
/// flashcards of the learner's own words and "My words" (FR-10.3).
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
            children: [LevelWordsTab(), FlashcardsTab(), _MyWordsTab()],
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
