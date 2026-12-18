import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../lessons/data/lesson_repository.dart';
import '../../lessons/presentation/lesson_screen.dart';
import '../../level/data/level_repository.dart';
import '../../study_timer/presentation/session_duration_sheet.dart';
import '../data/grammar_rules.dart';
import '../domain/grammar_rule.dart';
import '../../../core/widgets/responsive.dart';

/// Grammar component (FR-10.1): the level's built-in rules + admin lessons.
class GrammarScreen extends ConsumerWidget {
  const GrammarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    const category = LearningCategory.grammar;
    final level = ref.watch(currentLevelProvider);
    final rules = grammarRulesFor(level);
    final completed = ref.watch(completedLessonsProvider).value ?? const {};
    final lessons =
        ref.watch(categoryLessonsProvider(category)).value ?? const [];

    return Scaffold(
      appBar: const CategoryAppBar(category: category),
      body: ResponsiveBody(
        child: rules.isEmpty && lessons.isEmpty
            ? const EmptyState()
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _Header(l10n.grammarRules),
                  const SizedBox(height: 8),
                  for (final rule in rules) ...[
                    _RuleTile(rule: rule, done: completed.contains(rule.id)),
                    const SizedBox(height: 8),
                  ],
                  if (lessons.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    _Header(l10n.grammarExtraLessons),
                    const SizedBox(height: 8),
                    for (final lesson in lessons) ...[
                      Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: category.color,
                            foregroundColor: category.onColor,
                            child: Icon(
                              completed.contains(lesson.id)
                                  ? Icons.check
                                  : Icons.menu_book_outlined,
                            ),
                          ),
                          title: Text(lesson.title),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => openLesson(context, lesson),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ],
              ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}

class _RuleTile extends StatelessWidget {
  const _RuleTile({required this.rule, required this.done});

  final GrammarRule rule;
  final bool done;

  @override
  Widget build(BuildContext context) {
    const category = LearningCategory.grammar;
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: category.color,
          foregroundColor: category.onColor,
          child: done ? const Icon(Icons.check) : Text('${rule.number}'),
        ),
        title: Text(rule.title),
        subtitle: Text(
          rule.titleEn,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => openGrammarRule(context, rule),
      ),
    );
  }
}

/// Asks for the session duration then opens the rule.
Future<void> openGrammarRule(BuildContext context, GrammarRule rule) async {
  final minutes = await showSessionDurationSheet(
    context,
    LearningCategory.grammar,
  );
  if (minutes != null && context.mounted) {
    context.push(Routes.grammarRule(rule.id, minutes));
  }
}
