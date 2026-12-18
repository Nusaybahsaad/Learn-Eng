import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../core/widgets/responsive.dart';
import '../application/used_starters_controller.dart';
import '../data/sentence_starters.dart';
import '../data/starter_how_to.dart';
import '../domain/sentence_starter.dart';
import 'starter_widgets.dart';

/// The "Sentence Starters Guide" (A1 → C1): starters by topic with ✓ marks,
/// the 10 templates, model answers and how to practise. Opened from the
/// writing and speaking sections; [category] picks the colours and the
/// how-to page shown.
class SentenceStartersScreen extends ConsumerStatefulWidget {
  const SentenceStartersScreen({super.key, required this.category});

  final LearningCategory category;

  @override
  ConsumerState<SentenceStartersScreen> createState() =>
      _SentenceStartersScreenState();
}

class _SentenceStartersScreenState
    extends ConsumerState<SentenceStartersScreen> {
  late StarterLevel _level = ref.read(currentStarterLevelProvider);
  String _query = '';

  bool get _speaking => widget.category == LearningCategory.speaking;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final guide = starterGuideFor(_level);
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: CategoryAppBar(
          category: widget.category,
          title: l10n.sentenceStarters,
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: widget.category.onColor,
            unselectedLabelColor: widget.category.onColor.withValues(
              alpha: 0.7,
            ),
            indicatorColor: widget.category.onColor,
            tabs: [
              Tab(text: l10n.startersTab),
              Tab(text: l10n.starterTemplates),
              Tab(text: l10n.startersModels),
              Tab(text: l10n.startersHowToUse),
            ],
          ),
        ),
        body: ResponsiveBody(
          child: TabBarView(
            children: [
              _StartersTab(
                guide: guide,
                query: _query,
                onLevel: (l) => setState(() => _level = l),
                onQuery: (q) => setState(() => _query = q),
              ),
              _TemplatesTab(speaking: _speaking),
              _ModelsTab(
                guide: guide,
                onLevel: (l) => setState(() => _level = l),
              ),
              _HowToTab(speaking: _speaking),
            ],
          ),
        ),
      ),
    );
  }
}

class _StartersTab extends ConsumerWidget {
  const _StartersTab({
    required this.guide,
    required this.query,
    required this.onLevel,
    required this.onQuery,
  });

  final StarterLevelGuide guide;
  final String query;
  final ValueChanged<StarterLevel> onLevel;
  final ValueChanged<String> onQuery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final level = guide.level;
    final used = ref.watch(usedStartersProvider);
    final usedCount = used.where((k) => k.startsWith('${level.id}|')).length;
    final topics = filterTopics(guide, query);

    return ListView(
      key: PageStorageKey('starters-${level.id}'),
      padding: const EdgeInsets.all(16),
      children: [
        StarterLevelSelector(value: level, onChanged: onLevel),
        const SizedBox(height: 12),
        Card(
          color: level.color,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${level.code} · ${level.labelAr}',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.startersLevelSummary(
                    guide.topics.where((t) => !t.isPatterns).length,
                    guide.starterCount,
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(guide.tip, style: const TextStyle(color: Colors.white)),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: usedCount / guide.starterCount,
                    minHeight: 6,
                    color: Colors.white,
                    backgroundColor: Colors.white24,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.startersUsedCount(usedCount, guide.starterCount),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(
            isDense: true,
            prefixIcon: const Icon(Icons.search),
            hintText: l10n.startersSearch,
          ),
          onChanged: onQuery,
        ),
        const SizedBox(height: 12),
        if (topics.isEmpty) const EmptyState(icon: Icons.search_off),
        for (final t in topics)
          StarterTopicTile(
            key: ValueKey('${level.id}-${t.number}-$query'),
            level: level,
            topic: t,
            initiallyExpanded: query.trim().isNotEmpty,
          ),
      ],
    );
  }
}

class _TemplatesTab extends StatelessWidget {
  const _TemplatesTab({required this.speaking});

  final bool speaking;

  @override
  Widget build(BuildContext context) {
    final mine = speaking ? TemplateUse.speaking : TemplateUse.writing;
    // Templates of this section (and shared ones) come first.
    final ordered = [
      ...starterTemplates.where((t) => t.use != _other(mine)),
      ...starterTemplates.where((t) => t.use == _other(mine)),
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(context.l10n.starterTemplatesIntro),
        const SizedBox(height: 12),
        for (final t in ordered) StarterTemplateCard(template: t),
      ],
    );
  }

  static TemplateUse _other(TemplateUse u) =>
      u == TemplateUse.speaking ? TemplateUse.writing : TemplateUse.speaking;
}

class _ModelsTab extends StatelessWidget {
  const _ModelsTab({required this.guide, required this.onLevel});

  final StarterLevelGuide guide;
  final ValueChanged<StarterLevel> onLevel;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        StarterLevelSelector(value: guide.level, onChanged: onLevel),
        const SizedBox(height: 12),
        Text(context.l10n.startersModelsIntro),
        const SizedBox(height: 12),
        for (final m in guide.models) ModelAnswerCard(model: m),
      ],
    );
  }
}

class _HowToTab extends StatelessWidget {
  const _HowToTab({required this.speaking});

  final bool speaking;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final steps = speaking ? speakingSteps : writingSteps;
    final map = speaking ? speakingMap : writingMap;
    final mapColors = [
      StarterLevel.a1a2.color,
      StarterLevel.b1.color,
      StarterLevel.b2.color,
      StarterLevel.c1.color,
      const Color(0xFF1F3A5F),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final c in startersIntroCards)
          Card(
            child: ListTile(
              title: Text(
                c.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(c.body),
              ),
            ),
          ),
        SectionTitle(
          speaking ? l10n.startersHowSpeaking : l10n.startersHowWriting,
        ),
        for (var i = 0; i < steps.length; i++)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF1F3A5F),
              foregroundColor: Colors.white,
              child: Text('${i + 1}'),
            ),
            title: Text(
              steps[i].title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(steps[i].body),
          ),
        SectionTitle(
          speaking ? l10n.startersAnswerMap : l10n.startersParagraphMap,
        ),
        for (var i = 0; i < map.length; i++)
          Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: mapColors[i],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Text(map[i].$2, style: const TextStyle(color: Colors.white)),
                const Spacer(),
                Text(
                  map[i].$1,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Card(
          color: theme.colorScheme.surfaceContainerHigh,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  speaking ? l10n.startersTips : l10n.startersChecklist,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                for (final s in speaking ? speakingTips : writingChecklist)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          speaking
                              ? Icons.circle
                              : Icons.check_box_outline_blank,
                          size: speaking ? 8 : 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(s)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        Card(
          color: StarterLevel.b1.color.withValues(alpha: 0.12),
          child: ListTile(
            leading: Icon(Icons.lightbulb, color: StarterLevel.b1.color),
            title: Text(
              l10n.startersRememberTitle,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text(startersRemember),
          ),
        ),
      ],
    );
  }
}
