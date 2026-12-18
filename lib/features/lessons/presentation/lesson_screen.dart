import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/audio_play_button.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../auth/data/auth_repository.dart';
import '../../study_timer/presentation/session_duration_sheet.dart';
import '../../study_timer/presentation/study_session_scope.dart';
import '../data/lesson_repository.dart';
import '../domain/lesson.dart';
import 'exercise_player.dart';
import '../../../core/widgets/responsive.dart';

/// Lesson → exercises → result (SRS §6 step 5, Grammar / Vocabulary).
class LessonScreen extends ConsumerWidget {
  const LessonScreen({
    super.key,
    required this.lessonId,
    required this.minutes,
  });

  final String lessonId;
  final int minutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lessonAsync = ref.watch(lessonProvider(lessonId));
    final category = lessonAsync.value?.category ?? LearningCategory.grammar;
    return Scaffold(
      appBar: CategoryAppBar(
        category: category,
        title: lessonAsync.value?.title,
      ),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: lessonAsync,
          data: (lesson) => lesson == null
              ? const EmptyState()
              : StudySessionScope(
                  category: lesson.category,
                  minutes: minutes,
                  child: _LessonBody(lesson: lesson),
                ),
        ),
      ),
    );
  }
}

enum _Phase { lesson, exercises, result }

class _LessonBody extends ConsumerStatefulWidget {
  const _LessonBody({required this.lesson});

  final Lesson lesson;

  @override
  ConsumerState<_LessonBody> createState() => _LessonBodyState();
}

class _LessonBodyState extends ConsumerState<_LessonBody> {
  _Phase _phase = _Phase.lesson;
  int _correct = 0;
  int _total = 0;

  Future<void> _complete({int? score}) async {
    final uid = ref.read(requireUidProvider);
    await ref
        .read(lessonRepositoryProvider)
        .markCompleted(uid, widget.lesson, score: score);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lesson = widget.lesson;
    final color = lesson.category.color;
    final exercises = ref.watch(exercisesProvider(lesson.id));

    switch (_phase) {
      case _Phase.exercises:
        final list = exercises.value ?? const [];
        return ExercisePlayer(
          exercises: list,
          color: color,
          onFinished: (c, t) {
            setState(() {
              _correct = c;
              _total = t;
              _phase = _Phase.result;
            });
            _complete(score: t == 0 ? null : (c * 100 ~/ t));
          },
        );
      case _Phase.result:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.emoji_events_rounded, size: 80, color: color),
                const SizedBox(height: 16),
                Text(
                  l10n.resultTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.resultScore(_correct, _total),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 24),
                OutlinedButton(
                  onPressed: () => setState(() => _phase = _Phase.exercises),
                  child: Text(l10n.retry),
                ),
              ],
            ),
          ),
        );
      case _Phase.lesson:
        final hasExercises = exercises.value?.isNotEmpty ?? false;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    lesson.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                if (lesson.audioUrl != null)
                  AudioPlayButton(source: lesson.audioUrl!, color: color),
              ],
            ),
            const SizedBox(height: 12),
            Directionality(
              textDirection: TextDirection.ltr,
              child: SelectableText(
                lesson.content,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(height: 1.6),
              ),
            ),
            const SizedBox(height: 24),
            if (exercises.isLoading)
              const Center(child: CircularProgressIndicator())
            else if (hasExercises)
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: lesson.category.onColor,
                ),
                onPressed: () => setState(() => _phase = _Phase.exercises),
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(l10n.startExercises),
              )
            else ...[
              Text(l10n.noExercises, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () async {
                  await _complete();
                  if (context.mounted) showSnack(context, l10n.completed);
                },
                icon: const Icon(Icons.check),
                label: Text(l10n.markComplete),
              ),
            ],
          ],
        );
    }
  }
}

/// List of the current level's lessons for a category.
class LessonListView extends ConsumerWidget {
  const LessonListView({super.key, required this.category});

  final LearningCategory category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completed = ref.watch(completedLessonsProvider).value ?? const {};
    return AsyncValueView(
      value: ref.watch(categoryLessonsProvider(category)),
      data: (lessons) => lessons.isEmpty
          ? const EmptyState()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: lessons.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final lesson = lessons[i];
                final done = completed.contains(lesson.id);
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: category.color,
                      foregroundColor: category.onColor,
                      child: done ? const Icon(Icons.check) : Text('${i + 1}'),
                    ),
                    title: Text(lesson.title),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => openLesson(context, lesson),
                  ),
                );
              },
            ),
    );
  }
}

/// Asks for the session duration then opens the lesson.
Future<void> openLesson(BuildContext context, Lesson lesson) async {
  final minutes = await showSessionDurationSheet(context, lesson.category);
  if (minutes != null && context.mounted) {
    context.push(Routes.lesson(lesson.id, minutes));
  }
}
