import 'package:material_ui/material_ui.dart';

import '../../../core/enums/content_enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/audio_play_button.dart';
import '../domain/lesson.dart';

/// Runs a list of exercises one by one and reports the score
/// (FR-10.1 / FR-10.2: fill-in, multiple choice, reorder, flashcards).
class ExercisePlayer extends StatefulWidget {
  const ExercisePlayer({
    super.key,
    required this.exercises,
    required this.color,
    required this.onFinished,
  });

  final List<Exercise> exercises;
  final Color color;
  final void Function(int correct, int total) onFinished;

  @override
  State<ExercisePlayer> createState() => _ExercisePlayerState();
}

class _ExercisePlayerState extends State<ExercisePlayer> {
  int _index = 0;
  int _correct = 0;
  bool? _lastCorrect;

  Exercise get _current => widget.exercises[_index];

  void _answered(bool correct) {
    setState(() {
      _lastCorrect = correct;
      if (correct) _correct++;
    });
  }

  void _next() {
    if (_index == widget.exercises.length - 1) {
      widget.onFinished(_correct, widget.exercises.length);
      return;
    }
    setState(() {
      _index++;
      _lastCorrect = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ex = _current;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LinearProgressIndicator(
            value: (_index + 1) / widget.exercises.length,
            color: widget.color,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Text(
            '${_index + 1} / ${widget.exercises.length} · ${ex.type.label(context)}',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              child: KeyedSubtree(
                key: ValueKey(ex.id),
                child: switch (ex.type) {
                  ExerciseType.multipleChoice => _MultipleChoice(
                    exercise: ex,
                    locked: _lastCorrect != null,
                    onAnswer: _answered,
                  ),
                  ExerciseType.fillBlank => _FillBlank(
                    exercise: ex,
                    locked: _lastCorrect != null,
                    onAnswer: _answered,
                  ),
                  ExerciseType.reorder => _Reorder(
                    exercise: ex,
                    locked: _lastCorrect != null,
                    onAnswer: _answered,
                  ),
                  ExerciseType.flashcard => _FlashcardExercise(
                    number: _index + 1,
                    exercise: ex,
                    locked: _lastCorrect != null,
                    onAnswer: _answered,
                  ),
                },
              ),
            ),
          ),
          if (_lastCorrect != null) ...[
            if (ex.type != ExerciseType.flashcard)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: (_lastCorrect! ? Colors.green : Colors.red).withValues(
                    alpha: 0.12,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _lastCorrect!
                      ? l10n.correctAnswer
                      : l10n.wrongAnswer(ex.answer),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: widget.color),
              onPressed: _next,
              child: Text(l10n.next),
            ),
          ],
        ],
      ),
    );
  }
}

class _Question extends StatelessWidget {
  const _Question(this.exercise);

  final Exercise exercise;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            exercise.question,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        if (exercise.mediaUrl != null && exercise.mediaUrl!.isNotEmpty)
          AudioPlayButton(source: exercise.mediaUrl!),
      ],
    );
  }
}

class _MultipleChoice extends StatefulWidget {
  const _MultipleChoice({
    required this.exercise,
    required this.locked,
    required this.onAnswer,
  });

  final Exercise exercise;
  final bool locked;
  final ValueChanged<bool> onAnswer;

  @override
  State<_MultipleChoice> createState() => _MultipleChoiceState();
}

class _MultipleChoiceState extends State<_MultipleChoice> {
  String? _picked;

  @override
  Widget build(BuildContext context) {
    final ex = widget.exercise;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Question(ex),
        const SizedBox(height: 16),
        for (final o in ex.options)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor: !widget.locked
                    ? null
                    : ex.isCorrect(o)
                    ? Colors.green.withValues(alpha: 0.2)
                    : (_picked == o ? Colors.red.withValues(alpha: 0.2) : null),
              ),
              onPressed: widget.locked
                  ? null
                  : () {
                      setState(() => _picked = o);
                      widget.onAnswer(ex.isCorrect(o));
                    },
              child: Text(o),
            ),
          ),
      ],
    );
  }
}

class _FillBlank extends StatefulWidget {
  const _FillBlank({
    required this.exercise,
    required this.locked,
    required this.onAnswer,
  });

  final Exercise exercise;
  final bool locked;
  final ValueChanged<bool> onAnswer;

  @override
  State<_FillBlank> createState() => _FillBlankState();
}

class _FillBlankState extends State<_FillBlank> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Question(widget.exercise),
        const SizedBox(height: 16),
        TextField(
          controller: _ctrl,
          enabled: !widget.locked,
          decoration: InputDecoration(hintText: l10n.typeAnswer),
          onSubmitted: (_) => _check(),
        ),
        const SizedBox(height: 12),
        if (!widget.locked)
          FilledButton.tonal(onPressed: _check, child: Text(l10n.check)),
      ],
    );
  }

  void _check() {
    if (_ctrl.text.trim().isEmpty) return;
    widget.onAnswer(widget.exercise.isCorrect(_ctrl.text));
  }
}

class _Reorder extends StatefulWidget {
  const _Reorder({
    required this.exercise,
    required this.locked,
    required this.onAnswer,
  });

  final Exercise exercise;
  final bool locked;
  final ValueChanged<bool> onAnswer;

  @override
  State<_Reorder> createState() => _ReorderState();
}

class _ReorderState extends State<_Reorder> {
  late final List<String> _pool = [...widget.exercise.options]..shuffle();
  final List<String> _built = [];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Question(widget.exercise),
        const SizedBox(height: 8),
        Text(l10n.tapWordsToBuild),
        const SizedBox(height: 16),
        Container(
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.outline),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (var i = 0; i < _built.length; i++)
                  InputChip(
                    label: Text(_built[i]),
                    onPressed: widget.locked
                        ? null
                        : () => setState(() => _pool.add(_built.removeAt(i))),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var i = 0; i < _pool.length; i++)
                ActionChip(
                  label: Text(_pool[i]),
                  onPressed: widget.locked
                      ? null
                      : () => setState(() => _built.add(_pool.removeAt(i))),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (!widget.locked)
          FilledButton.tonal(
            onPressed: _built.isEmpty
                ? null
                : () => widget.onAnswer(
                    widget.exercise.isCorrect(_built.join(' ')),
                  ),
            child: Text(l10n.check),
          ),
      ],
    );
  }
}

class _FlashcardExercise extends StatefulWidget {
  const _FlashcardExercise({
    required this.number,
    required this.exercise,
    required this.locked,
    required this.onAnswer,
  });

  final int number;
  final Exercise exercise;
  final bool locked;
  final ValueChanged<bool> onAnswer;

  @override
  State<_FlashcardExercise> createState() => _FlashcardExerciseState();
}

class _FlashcardExerciseState extends State<_FlashcardExercise> {
  bool _flipped = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ex = widget.exercise;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WordCard(
          number: widget.number,
          exercise: ex,
          revealed: _flipped,
          onTap: () => setState(() => _flipped = true),
        ),
        const SizedBox(height: 16),
        if (_flipped && !widget.locked)
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => widget.onAnswer(false),
                  child: Text(l10n.reviewAgain),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () => widget.onAnswer(true),
                  child: Text(l10n.iKnewIt),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// Dictionary-style vocabulary card: the English word first, then (after a
/// tap) its Arabic translation, part of speech, definition, collocations and
/// an example sentence.
class WordCard extends StatelessWidget {
  const WordCard({
    super.key,
    required this.number,
    required this.exercise,
    required this.revealed,
    required this.onTap,
  });

  final int number;
  final Exercise exercise;
  final bool revealed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final ex = exercise;
    final accent = scheme.tertiary;
    final hasAudio = ex.mediaUrl != null && ex.mediaUrl!.isNotEmpty;

    return GestureDetector(
      onTap: revealed ? null : onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.primary.withValues(alpha: 0.3)),
        ),
        // English content: keep the layout left-to-right even in Arabic UI.
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$number',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.outline,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      ex.question,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                  if (hasAudio) AudioPlayButton(source: ex.mediaUrl!),
                  const Spacer(),
                  if (revealed)
                    Flexible(
                      flex: 2,
                      child: Text(
                        ex.answer,
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.end,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: accent,
                        ),
                      ),
                    ),
                ],
              ),
              if (ex.partOfSpeech.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    ex.partOfSpeech,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: scheme.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
              AnimatedSize(
                duration: const Duration(milliseconds: 250),
                alignment: Alignment.topCenter,
                child: revealed
                    ? _details(context)
                    : Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Center(
                          child: Text(
                            context.l10n.tapToReveal,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: scheme.outline,
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _details(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final ex = exercise;
    final collocations = ex.options.where((o) => o.trim().isNotEmpty);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (ex.definition.isNotEmpty) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
              border: Border(left: BorderSide(color: scheme.primary, width: 4)),
            ),
            child: Text(ex.definition, style: theme.textTheme.bodyLarge),
          ),
        ],
        if (collocations.isNotEmpty) const SizedBox(height: 6),
        for (final c in collocations)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
            ),
            child: Text(
              c,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        if (ex.example.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(
            '“${ex.example}”',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontStyle: FontStyle.italic,
              color: Colors.green.shade700,
            ),
          ),
        ],
      ],
    );
  }
}

/// A simple flip card used for flashcards.
class FlipCard extends StatelessWidget {
  const FlipCard({
    super.key,
    required this.front,
    required this.back,
    required this.flipped,
    required this.onTap,
    this.subtitle,
    this.audioUrl,
  });

  final String front;
  final String back;
  final String? subtitle;
  final bool flipped;
  final VoidCallback onTap;
  final String? audioUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, anim) =>
            ScaleTransition(scale: anim, child: child),
        child: Container(
          key: ValueKey(flipped),
          height: 240,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: flipped
                ? scheme.secondaryContainer
                : scheme.primaryContainer,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                flipped ? back : front,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (flipped && subtitle != null && subtitle!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(subtitle!, textAlign: TextAlign.center),
              ],
              if (!flipped && audioUrl != null && audioUrl!.isNotEmpty)
                AudioPlayButton(source: audioUrl!),
              const SizedBox(height: 8),
              Text(
                context.l10n.tapToFlip,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
