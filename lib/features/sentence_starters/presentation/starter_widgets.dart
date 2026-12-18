import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../application/used_starters_controller.dart';
import '../data/sentence_starters.dart';
import '../domain/sentence_starter.dart';

/// Called with the starter's text and its ✓ key.
typedef StarterPick = void Function(String text, String key);

/// A1–A2 / B1 / B2 / C1 switch.
class StarterLevelSelector extends StatelessWidget {
  const StarterLevelSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final StarterLevel value;
  final ValueChanged<StarterLevel> onChanged;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SegmentedButton<StarterLevel>(
        showSelectedIcon: false,
        segments: [
          for (final l in StarterLevel.values)
            ButtonSegment(value: l, label: Text(l.code)),
        ],
        selected: {value},
        onSelectionChanged: (s) => onChanged(s.first),
      ),
    );
  }
}

/// Topics of a level filtered by [query] (matches English text, titles and
/// Arabic titles).
List<StarterTopic> filterTopics(StarterLevelGuide guide, String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return guide.topics;
  return [
    for (final t in guide.topics)
      if (t.titleEn.toLowerCase().contains(q) || t.titleAr.contains(q))
        t
      else if (t.starters.any((s) => s.toLowerCase().contains(q)))
        StarterTopic(
          number: t.number,
          titleEn: t.titleEn,
          titleAr: t.titleAr,
          starters: [
            for (final s in t.starters)
              if (s.toLowerCase().contains(q)) s,
          ],
        ),
  ];
}

/// One topic with its starters. Each starter has a ✓ box; tapping a starter
/// calls [onPick] when given (writing), otherwise toggles the ✓.
class StarterTopicTile extends ConsumerWidget {
  const StarterTopicTile({
    super.key,
    required this.level,
    required this.topic,
    this.onPick,
    this.initiallyExpanded = false,
  });

  final StarterLevel level;
  final StarterTopic topic;
  final StarterPick? onPick;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final used = ref.watch(usedStartersProvider);
    final keys = [for (final s in topic.starters) starterKey(level, topic, s)];
    final usedCount = keys.where(used.contains).length;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        key: PageStorageKey('${level.id}-${topic.number}'),
        initiallyExpanded: initiallyExpanded,
        shape: const Border(),
        leading: CircleAvatar(
          radius: 16,
          backgroundColor: level.color,
          foregroundColor: Colors.white,
          child: topic.isPatterns
              ? const Icon(Icons.star_rounded, size: 18)
              : Text(
                  '${topic.number}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
        ),
        title: Text(topic.titleAr),
        subtitle: Text(
          '${topic.titleEn} · $usedCount/${topic.starters.length}',
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.start,
          style: theme.textTheme.bodySmall,
        ),
        children: [
          for (var i = 0; i < topic.starters.length; i++)
            _StarterRow(
              text: topic.starters[i],
              starterKey: keys[i],
              used: used.contains(keys[i]),
              onPick: onPick,
            ),
        ],
      ),
    );
  }
}

class _StarterRow extends ConsumerWidget {
  const _StarterRow({
    required this.text,
    required this.starterKey,
    required this.used,
    this.onPick,
  });

  final String text;
  final String starterKey;
  final bool used;
  final StarterPick? onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void toggle() => ref.read(usedStartersProvider.notifier).toggle(starterKey);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ListTile(
        dense: true,
        leading: Checkbox(value: used, onChanged: (_) => toggle()),
        title: Text(text, style: Theme.of(context).textTheme.bodyLarge),
        trailing: onPick == null
            ? null
            : const Icon(Icons.add_circle_outline, size: 20),
        onTap: onPick == null ? toggle : () => onPick!(text, starterKey),
      ),
    );
  }
}

/// Small coloured label (e.g. `B1`, `رسمي`).
class StarterTag extends StatelessWidget {
  const StarterTag(this.text, {super.key, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

Color starterTagColor(String tag) => switch (tag) {
  'A1–A2' || 'غير رسمي' => StarterLevel.a1a2.color,
  'B1' || 'رسمي' => StarterLevel.b1.color,
  'B2' => StarterLevel.b2.color,
  _ => StarterLevel.c1.color,
};

/// One of the 10 templates: when/how, then the steps with their starters.
class StarterTemplateCard extends StatelessWidget {
  const StarterTemplateCard({super.key, required this.template, this.onPick});

  final StarterTemplate template;

  /// When given, tapping a starter inserts it.
  final ValueChanged<String>? onPick;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final useLabel = switch (template.use) {
      TemplateUse.speaking => l10n.catSpeaking,
      TemplateUse.writing => l10n.catWriting,
      TemplateUse.both => '${l10n.catSpeaking} + ${l10n.catWriting}',
    };
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        leading: Text(
          template.number.toString().padLeft(2, '0'),
          style: theme.textTheme.titleLarge?.copyWith(
            color: StarterLevel.b1.color,
            fontWeight: FontWeight.bold,
          ),
        ),
        title: Text(template.titleAr),
        subtitle: Text(
          '${template.titleEn} · $useLabel',
          style: theme.textTheme.bodySmall,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Labeled(label: l10n.startersWhenToUse, text: template.when),
          const SizedBox(height: 4),
          _Labeled(label: l10n.startersHowToApply, text: template.how),
          const SizedBox(height: 12),
          for (var i = 0; i < template.steps.length; i++)
            _TemplateStepView(
              index: i + 1,
              step: template.steps[i],
              onPick: onPick,
            ),
        ],
      ),
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.text});

  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text),
        ],
      ),
    );
  }
}

class _TemplateStepView extends StatelessWidget {
  const _TemplateStepView({
    required this.index,
    required this.step,
    this.onPick,
  });

  final int index;
  final TemplateStep step;
  final ValueChanged<String>? onPick;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
                child: Text('$index', style: const TextStyle(fontSize: 12)),
              ),
              const SizedBox(width: 8),
              Text(
                step.titleAr,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 6),
              Text(step.titleEn, style: theme.textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 6),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final o in step.options)
                  ActionChip(
                    avatar: StarterTag(o.tag, color: starterTagColor(o.tag)),
                    label: Text(o.text),
                    onPressed: onPick == null ? null : () => onPick!(o.text),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A model answer with its starters highlighted and the Arabic meaning.
class ModelAnswerCard extends StatelessWidget {
  const ModelAnswerCard({super.key, required this.model});

  final ModelAnswer model;

  static final _marks = RegExp(r'\[\[(.+?)\]\]');

  List<TextSpan> _spans(TextStyle highlight) {
    final spans = <TextSpan>[];
    var last = 0;
    for (final m in _marks.allMatches(model.text)) {
      if (m.start > last) {
        spans.add(TextSpan(text: model.text.substring(last, m.start)));
      }
      spans.add(TextSpan(text: m.group(1), style: highlight));
      last = m.end;
    }
    if (last < model.text.length) {
      spans.add(TextSpan(text: model.text.substring(last)));
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final speaking = model.kind == PracticeKind.speaking;
    final color = speaking ? StarterLevel.b1.color : StarterLevel.a1a2.color;
    return Card(
      color: color.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                StarterTag(
                  speaking ? l10n.catSpeaking : l10n.catWriting,
                  color: color,
                ),
                const Spacer(),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              model.title,
              textDirection: TextDirection.ltr,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text.rich(
              TextSpan(
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
                children: _spans(
                  const TextStyle(
                    color: Color(0xFFD9541E),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              textDirection: TextDirection.ltr,
            ),
            const Divider(height: 24),
            Text(
              '${l10n.startersMeaning}: ${model.meaning}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// Bottom sheet with every starter of a level; tapping one calls [onPick].
/// Used by the writing editor.
Future<void> showStarterPickerSheet(
  BuildContext context, {
  required StarterLevel initialLevel,
  required StarterPick onPick,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => _StarterPicker(
      initialLevel: initialLevel,
      onPick: (text, key) {
        Navigator.pop(ctx);
        onPick(text, key);
      },
    ),
  );
}

class _StarterPicker extends StatefulWidget {
  const _StarterPicker({required this.initialLevel, required this.onPick});

  final StarterLevel initialLevel;
  final StarterPick onPick;

  @override
  State<_StarterPicker> createState() => _StarterPickerState();
}

class _StarterPickerState extends State<_StarterPicker> {
  late StarterLevel _level = widget.initialLevel;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final topics = filterTopics(starterGuideFor(_level), _query);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      builder: (ctx, scroll) => Column(
        children: [
          Text(
            l10n.sentenceStarters,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: StarterLevelSelector(
              value: _level,
              onChanged: (l) => setState(() => _level = l),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: TextField(
              decoration: InputDecoration(
                isDense: true,
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.startersSearch,
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: ListView(
              controller: scroll,
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
              children: [
                for (final t in topics)
                  StarterTopicTile(
                    key: ValueKey('${_level.id}-${t.number}-$_query'),
                    level: _level,
                    topic: t,
                    onPick: widget.onPick,
                    initiallyExpanded: _query.trim().isNotEmpty,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
