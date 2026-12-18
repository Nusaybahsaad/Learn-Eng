import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/content_enums.dart';
import '../../../core/enums/level.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../lessons/data/lesson_repository.dart';
import '../../lessons/domain/lesson.dart';
import '../../lessons/presentation/lesson_screen.dart';
import '../../level/data/level_repository.dart';
import '../../level/domain/placement_result.dart';
import '../../../core/widgets/responsive.dart';

/// Beginner Level component (FR-12.x): Letters → Numbers → Basic words,
/// each stage spread over the categories, with progress and unlocking.
class BeginnerScreen extends ConsumerWidget {
  const BeginnerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final completed = ref.watch(completedLessonsProvider).value ?? const {};
    return Scaffold(
      appBar: AppBar(title: Text(l10n.beginnerPath)),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(beginnerLessonsProvider),
          data: (lessons) {
            if (lessons.isEmpty) return const EmptyState(icon: Icons.abc);
            final byStage = {
              for (final s in BeginnerStage.values)
                s: lessons.where((l) => l.stage == s).toList(),
            };
            bool stageDone(BeginnerStage s) =>
                byStage[s]!.every((l) => completed.contains(l.id));
            final allDone = BeginnerStage.values.every(stageDone);

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final stage in BeginnerStage.values)
                  _StageCard(
                    stage: stage,
                    lessons: byStage[stage]!,
                    completed: completed,
                    // FR-12.7: unlocked once the previous stage is finished.
                    locked:
                        stage.index > 0 &&
                        !stageDone(BeginnerStage.values[stage.index - 1]),
                  ),
                if (allDone) ...[
                  const SizedBox(height: 16),
                  // FR-12.9
                  Card(
                    color: Theme.of(context).colorScheme.tertiaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Icon(Icons.celebration_rounded, size: 48),
                          const SizedBox(height: 8),
                          Text(
                            l10n.beginnerFinished,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => context.push(
                                    '${Routes.levelTest}?${Routes.fromSettings}',
                                  ),
                                  child: Text(l10n.retakeTest),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: FilledButton(
                                  onPressed: () async {
                                    await ref
                                        .read(levelRepositoryProvider)
                                        .applyLevel(
                                          Level.a1,
                                          method: PlacementMethod.manual,
                                        );
                                    if (context.mounted) {
                                      context.go(Routes.home);
                                    }
                                  },
                                  child: Text(l10n.moveToA1),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StageCard extends StatelessWidget {
  const _StageCard({
    required this.stage,
    required this.lessons,
    required this.completed,
    required this.locked,
  });

  final BeginnerStage stage;
  final List<Lesson> lessons;
  final Set<String> completed;
  final bool locked;

  IconData get _icon => switch (stage) {
    BeginnerStage.letters => Icons.abc_rounded,
    BeginnerStage.numbers => Icons.pin_rounded,
    BeginnerStage.words => Icons.chat_bubble_outline_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final done = lessons.where((l) => completed.contains(l.id)).length;
    final total = lessons.length;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        enabled: !locked,
        leading: CircleAvatar(child: Icon(locked ? Icons.lock : _icon)),
        title: Text(
          stage.label(context),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        // FR-12.8: progress per stage.
        subtitle: locked
            ? Text(l10n.stageLocked)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: total == 0 ? 0 : done / total,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 4),
                  Text('$done / $total'),
                ],
              ),
        children: [
          for (final lesson in lessons)
            ListTile(
              leading: Icon(lesson.category.icon, color: lesson.category.color),
              title: Text(lesson.title),
              subtitle: Text(lesson.category.label(context)),
              trailing: completed.contains(lesson.id)
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : const Icon(Icons.chevron_right),
              onTap: () => openLesson(context, lesson),
            ),
        ],
      ),
    );
  }
}
