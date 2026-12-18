import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/enums/content_enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/services/audio_service.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/audio_play_button.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../sentence_starters/application/topic_starters_controller.dart';
import '../../sentence_starters/application/used_starters_controller.dart';
import '../../sentence_starters/data/sentence_starters.dart';
import '../../sentence_starters/data/starter_how_to.dart';
import '../../sentence_starters/domain/sentence_starter.dart';
import '../../sentence_starters/presentation/starter_widgets.dart';
import '../../sentence_starters/presentation/topic_starters_card.dart';
import '../../study_timer/presentation/session_duration_sheet.dart';
import '../../study_timer/presentation/study_session_scope.dart';
import '../../templates/data/template_repository.dart';
import '../../templates/domain/template_models.dart';
import '../data/speaking_repository.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.speaking;

/// FR-8.1: speaking topics of the current level.
class SpeakingTopicsScreen extends ConsumerWidget {
  const SpeakingTopicsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: CategoryAppBar(
        category: _category,
        actions: [
          IconButton(
            tooltip: context.l10n.sentenceStarters,
            onPressed: () =>
                context.push(Routes.sentenceStarters(_category.id)),
            icon: const Icon(Icons.format_quote_rounded),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(topicsProvider(TopicKind.speaking)),
          data: (topics) => topics.isEmpty
              ? const EmptyState(icon: Icons.mic_none)
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: topics.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final t = topics[i];
                    return Card(
                      child: ListTile(
                        leading: Icon(_category.icon, color: _category.color),
                        title: Text(t.text, textDirection: TextDirection.ltr),
                        subtitle: Text(t.questionType.label(context)),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () async {
                          final m = await showSessionDurationSheet(
                            context,
                            _category,
                          );
                          if (m != null && context.mounted) {
                            context.push(Routes.speakingPractice(t.id, m));
                          }
                        },
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

/// FR-8.1 → FR-8.6: record an answer with optional helper phrases and
/// listen back (self-assessment, no automatic correction).
class SpeakingPracticeScreen extends ConsumerWidget {
  const SpeakingPracticeScreen({
    super.key,
    required this.topicId,
    required this.minutes,
  });

  final String topicId;
  final int minutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const CategoryAppBar(category: _category),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(topicProvider(topicId)),
          data: (topic) => topic == null
              ? const EmptyState()
              : StudySessionScope(
                  category: _category,
                  minutes: minutes,
                  child: _Recorder(topic: topic),
                ),
        ),
      ),
    );
  }
}

class _Recorder extends ConsumerStatefulWidget {
  const _Recorder({required this.topic});

  final Topic topic;

  @override
  ConsumerState<_Recorder> createState() => _RecorderState();
}

class _RecorderState extends ConsumerState<_Recorder> {
  late final AudioService _audio = ref.read(audioServiceProvider);
  bool _recording = false;
  bool _saving = false;
  DateTime? _startedAt;
  Timer? _ticker;
  PersistentBottomSheetController? _sheet;

  Future<void> _toggle() async {
    final l10n = context.l10n;
    if (_recording) {
      _ticker?.cancel();
      final file = await _audio.stopRecording();
      final seconds = DateTime.now().difference(_startedAt!).inSeconds;
      setState(() {
        _recording = false;
        _saving = file != null;
      });
      _sheet?.close();
      if (file == null) return;
      try {
        await ref
            .read(speakingRepositoryProvider)
            .save(file, widget.topic, seconds);
        if (mounted) showSnack(context, l10n.recordingSaved);
      } catch (_) {
        if (mounted) showSnack(context, l10n.errorGeneric);
      } finally {
        if (mounted) setState(() => _saving = false);
      }
    } else {
      await _audio.stop();
      final ok = await _audio.startRecording();
      if (!mounted) return;
      if (!ok) {
        showSnack(context, l10n.micPermissionDenied);
        return;
      }
      setState(() {
        _recording = true;
        _startedAt = DateTime.now();
      });
      _ticker = Timer.periodic(
        const Duration(seconds: 1),
        (_) => setState(() {}),
      );
    }
  }

  /// FR-8.3 / FR-8.4: draggable, non-modal sheet with 3–4 phrases.
  void _showHelp(List<String> phrases) {
    if (_sheet != null) {
      _sheet!.close();
      return;
    }
    final l10n = context.l10n;
    _sheet = Scaffold.of(context).showBottomSheet(
      (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.35,
        minChildSize: 0.2,
        maxChildSize: 0.7,
        builder: (ctx, scroll) => ListView(
          controller: scroll,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(ctx).colorScheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.tips_and_updates, color: _category.color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.helpPhrases,
                    style: Theme.of(ctx).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  onPressed: () => _sheet?.close(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            for (final p in phrases)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    p,
                    textDirection: TextDirection.ltr,
                    style: Theme.of(ctx).textTheme.bodyLarge,
                  ),
                ),
              ),
            // Sentence starters guide: the 60-second answer map with the
            // starter of the learner's level for each step.
            const SizedBox(height: 8),
            Text(
              l10n.startersAnswerMap,
              style: Theme.of(ctx).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            for (final step in starterTemplates.first.steps)
              _AnswerMapStep(step: step, tag: _answerMapTag()),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                _sheet?.close();
                context.push(Routes.sentenceStarters(_category.id));
              },
              icon: const Icon(Icons.format_quote_rounded),
              label: Text(l10n.startersAllForLevel),
            ),
          ],
        ),
      ),
    );
    _sheet!.closed.whenComplete(() {
      if (mounted) setState(() => _sheet = null);
    });
    setState(() {});
  }

  String _answerMapTag() => switch (ref.read(currentStarterLevelProvider)) {
    StarterLevel.a1a2 => 'A1–A2',
    StarterLevel.b1 => 'B1',
    StarterLevel.b2 || StarterLevel.c1 => 'B2–C1',
  };

  @override
  void dispose() {
    _ticker?.cancel();
    if (_recording) _audio.cancelRecording();
    _audio.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final phrases =
        ref.watch(templateSuggestionsProvider(widget.topic.id)).value ??
        const [];
    // The learner's chosen starters first, then up to 4 other phrases.
    final helpPhrases = [
      for (final k in ref.watch(chosenStartersProvider(widget.topic.id)))
        starterTextOf(k),
      for (final p in phrases.take(4)) p.text,
    ];
    final recordings = ref.watch(topicRecordingsProvider(widget.topic.id));
    final elapsed = _startedAt == null || !_recording
        ? Duration.zero
        : DateTime.now().difference(_startedAt!);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: _category.color.withValues(alpha: 0.1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              widget.topic.text,
              textDirection: TextDirection.ltr,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        // The guide's 5 steps: topic → categories → 2 starters each →
        // speak & record → listen and ✓ the starters used.
        Card(
          clipBehavior: Clip.antiAlias,
          child: ExpansionTile(
            shape: const Border(),
            leading: Icon(Icons.route_outlined, color: _category.color),
            title: Text(l10n.practiceSteps),
            children: [
              for (var i = 0; i < speakingSteps.length; i++)
                ListTile(
                  dense: true,
                  leading: CircleAvatar(
                    radius: 12,
                    backgroundColor: _category.color,
                    foregroundColor: Colors.white,
                    child: Text('${i + 1}'),
                  ),
                  title: Text(speakingSteps[i].title),
                  subtitle: Text(speakingSteps[i].body),
                ),
            ],
          ),
        ),
        TopicStartersCard(
          topicId: widget.topic.id,
          color: _category.color,
          hint: l10n.startersMarkUsedHint,
        ),
        const SizedBox(height: 24),
        Center(
          child: Column(
            children: [
              GestureDetector(
                onTap: _saving ? null : _toggle,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: _recording ? 120 : 104,
                  height: _recording ? 120 : 104,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _recording ? Colors.red : _category.color,
                    boxShadow: [
                      BoxShadow(
                        color: (_recording ? Colors.red : _category.color)
                            .withValues(alpha: 0.4),
                        blurRadius: _recording ? 24 : 8,
                      ),
                    ],
                  ),
                  child: _saving
                      ? const Padding(
                          padding: EdgeInsets.all(36),
                          child: CircularProgressIndicator(color: Colors.white),
                        )
                      : Icon(
                          _recording ? Icons.stop_rounded : Icons.mic_rounded,
                          color: Colors.white,
                          size: 52,
                        ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _recording
                    ? '${l10n.recording}  ${formatClock(elapsed)}'
                    : l10n.startRecording,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              // FR-8.2: small help / hint button.
              OutlinedButton.icon(
                onPressed: () => _showHelp(helpPhrases),
                icon: const Icon(Icons.tips_and_updates_outlined),
                label: Text(l10n.helpPhrases),
              ),
            ],
          ),
        ),
        SectionTitle(l10n.myRecordings),
        Text(l10n.selfAssessHint, style: Theme.of(context).textTheme.bodySmall),
        AsyncValueView(
          value: recordings,
          data: (list) => Column(
            children: [
              for (final r in list)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: AudioPlayButton(
                    source: r.source,
                    color: _category.color,
                  ),
                  title: Text(
                    r.date == null ? '-' : formatDate(context, r.date!),
                  ),
                  subtitle: Text(formatClock(Duration(seconds: r.seconds))),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      final ok = await showConfirmDialog(
                        context,
                        message: l10n.deleteConfirm,
                        destructive: true,
                      );
                      if (ok) {
                        await ref.read(speakingRepositoryProvider).delete(r);
                      }
                    },
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// One step of the answer map: its name and the starter for the level.
class _AnswerMapStep extends StatelessWidget {
  const _AnswerMapStep({required this.step, required this.tag});

  final TemplateStep step;
  final String tag;

  @override
  Widget build(BuildContext context) {
    final option = step.options.firstWhere(
      (o) => o.tag == tag,
      orElse: () => step.options.first,
    );
    return Card(
      child: ListTile(
        dense: true,
        leading: StarterTag(option.tag, color: starterTagColor(option.tag)),
        title: Text(
          option.text,
          textDirection: TextDirection.ltr,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        subtitle: Text('${step.titleAr} · ${step.titleEn}'),
      ),
    );
  }
}
