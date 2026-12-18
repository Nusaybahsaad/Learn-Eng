import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../auth/data/auth_repository.dart';
import '../../lessons/data/lesson_repository.dart';
import '../../study_timer/presentation/study_session_scope.dart';
import '../application/grammar_notes_controller.dart';
import '../data/grammar_rules.dart';
import '../domain/grammar_rule.dart';
import '../../../core/widgets/responsive.dart';

/// One built-in grammar rule: explanation, form, examples and practice.
class GrammarRuleScreen extends ConsumerWidget {
  const GrammarRuleScreen({
    super.key,
    required this.ruleId,
    required this.minutes,
  });

  final String ruleId;
  final int minutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rule = grammarRuleById(ruleId);
    return Scaffold(
      appBar: CategoryAppBar(
        category: LearningCategory.grammar,
        title: rule?.title,
      ),
      body: ResponsiveBody(
        child: rule == null
            ? const EmptyState()
            : StudySessionScope(
                category: LearningCategory.grammar,
                minutes: minutes,
                child: _RuleBody(rule: rule),
              ),
      ),
    );
  }
}

class _RuleBody extends ConsumerWidget {
  const _RuleBody({required this.rule});

  final GrammarRule rule;

  Future<void> _complete(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final uid = ref.read(requireUidProvider);
    await ref
        .read(lessonRepositoryProvider)
        .markItemCompleted(
          uid,
          rule.id,
          level: rule.level,
          category: LearningCategory.grammar,
        );
    if (context.mounted) showSnack(context, l10n.completed);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final color = LearningCategory.grammar.color;
    final total = grammarRulesFor(rule.level).length;
    final done =
        ref.watch(completedLessonsProvider).value?.contains(rule.id) ?? false;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: color,
              foregroundColor: LearningCategory.grammar.onColor,
              child: Text('${rule.number}'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(rule.title, style: theme.textTheme.titleLarge),
                  Text(
                    rule.titleEn,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ),
            Chip(
              label: Text(l10n.grammarRuleOf(rule.number, total)),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        const SizedBox(height: 20),
        _Section(
          title: l10n.grammarWhatIsIt,
          icon: Icons.lightbulb_outline,
          color: color,
          children: [Text(rule.whatIsIt, style: _bodyStyle(theme))],
        ),
        _Section(
          title: l10n.grammarWhen,
          icon: Icons.schedule_outlined,
          color: color,
          children: [for (final item in rule.when) _Bullet(item)],
        ),
        _Section(
          title: l10n.grammarHow,
          icon: Icons.build_outlined,
          color: color,
          children: [for (final item in rule.how) _Formula(item)],
        ),
        if (rule.notes.isNotEmpty)
          _Section(
            title: l10n.grammarNotes,
            icon: Icons.sticky_note_2_outlined,
            color: color,
            children: [for (final item in rule.notes) _Bullet(item)],
          ),
        _Section(
          title: l10n.grammarExamples,
          icon: Icons.format_quote_outlined,
          color: color,
          children: [
            for (final example in rule.examples) _Example(example: example),
          ],
        ),
        _Section(
          title: l10n.grammarWarning,
          icon: Icons.warning_amber_rounded,
          color: theme.colorScheme.error,
          children: [Text(rule.warning, style: _bodyStyle(theme))],
        ),
        _Section(
          title: l10n.grammarPractice,
          icon: Icons.edit_outlined,
          color: color,
          children: [Text(rule.practice, style: _bodyStyle(theme))],
        ),
        _Section(
          title: l10n.grammarWritingSpace,
          icon: Icons.draw_outlined,
          color: color,
          children: [_WritingSpace(key: ValueKey(rule.id), ruleId: rule.id)],
        ),
        const SizedBox(height: 8),
        if (done)
          Center(
            child: Text(
              l10n.completed,
              style: theme.textTheme.titleMedium?.copyWith(color: color),
            ),
          )
        else
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: color,
              foregroundColor: LearningCategory.grammar.onColor,
            ),
            onPressed: () => _complete(context, ref),
            icon: const Icon(Icons.check),
            label: Text(l10n.markComplete),
          ),
      ],
    );
  }
}

TextStyle? _bodyStyle(ThemeData theme) =>
    theme.textTheme.bodyLarge?.copyWith(height: 1.6);

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.icon,
    required this.color,
    required this.children,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• '),
          Expanded(child: Text(text, style: _bodyStyle(Theme.of(context)))),
        ],
      ),
    );
  }
}

/// A formula / pattern line, always shown left-to-right.
class _Formula extends StatelessWidget {
  const _Formula(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: SelectableText(
          text,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontFamily: 'monospace',
            height: 1.5,
          ),
        ),
      ),
    );
  }
}

class _Example extends StatelessWidget {
  const _Example({required this.example});

  final GrammarExample example;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Directionality(
            textDirection: TextDirection.ltr,
            child: SelectableText(
              example.en,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            example.ar,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.outline,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// Free writing area at the end of the lesson; autosaved on the device.
class _WritingSpace extends ConsumerStatefulWidget {
  const _WritingSpace({super.key, required this.ruleId});

  final String ruleId;

  @override
  ConsumerState<_WritingSpace> createState() => _WritingSpaceState();
}

class _WritingSpaceState extends ConsumerState<_WritingSpace> {
  late final GrammarNotesRepository _repo = ref.read(
    grammarNotesRepositoryProvider,
  );
  late final TextEditingController _ctrl = TextEditingController(
    text: _repo.load(widget.ruleId),
  );
  Timer? _debounce;

  void _onChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(
      AppConstants.draftDebounce,
      () => _repo.save(widget.ruleId, text),
    );
  }

  @override
  void dispose() {
    if (_debounce?.isActive ?? false) {
      _debounce!.cancel();
      _repo.save(widget.ruleId, _ctrl.text);
    }
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Directionality(
          textDirection: TextDirection.ltr,
          child: TextField(
            controller: _ctrl,
            onChanged: _onChanged,
            minLines: 5,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            style: _bodyStyle(theme),
            decoration: InputDecoration(
              hintText: l10n.grammarWritingHint,
              hintTextDirection: Directionality.of(context),
              border: const OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.grammarWritingSaved,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}
