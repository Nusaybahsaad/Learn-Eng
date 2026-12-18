import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../sentence_starters/application/topic_starters_controller.dart';
import '../../sentence_starters/application/used_starters_controller.dart';
import '../../sentence_starters/presentation/starter_widgets.dart';
import '../../study_timer/presentation/study_session_scope.dart';
import '../../templates/data/template_repository.dart';
import '../../templates/domain/template_models.dart';
import '../../templates/presentation/template_widgets.dart';
import '../application/writing_correction_controller.dart';
import '../data/writing_repository.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.writing;

/// FR-7.x / FR-9.x: write with the template bank, autosave the draft,
/// accept the "use the template" challenge and submit for correction.
class WritingPracticeScreen extends ConsumerWidget {
  const WritingPracticeScreen({
    super.key,
    required this.topicId,
    required this.minutes,
  });

  final String topicId;
  final int minutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topicAsync = ref.watch(topicProvider(topicId));
    return Scaffold(
      appBar: const CategoryAppBar(category: _category),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: topicAsync,
          data: (topic) => topic == null
              ? const EmptyState()
              : StudySessionScope(
                  category: _category,
                  minutes: minutes,
                  child: _Editor(topic: topic),
                ),
        ),
      ),
    );
  }
}

class _Editor extends ConsumerStatefulWidget {
  const _Editor({required this.topic});

  final Topic topic;

  @override
  ConsumerState<_Editor> createState() => _EditorState();
}

class _EditorState extends ConsumerState<_Editor> {
  final _ctrl = TextEditingController();
  final _focus = FocusNode();
  late final WritingRepository _repo = ref.read(writingRepositoryProvider);
  Timer? _debounce;
  bool _showStrip = true;
  bool _submitting = false;
  int? _challengeTarget;

  /// Guide starters inserted in this session; counted like templates.
  final _picked = <TemplateItem>[];

  @override
  void initState() {
    super.initState();
    _loadDraft();
    WidgetsBinding.instance.addPostFrameCallback((_) => _showChallenge());
  }

  Future<void> _loadDraft() async {
    final draft = await _repo.loadDraft(widget.topic.id);
    if (draft != null && draft.isNotEmpty && mounted && _ctrl.text.isEmpty) {
      setState(() => _ctrl.text = draft);
    }
  }

  /// FR-9.1 / FR-9.4: optional challenge before writing.
  Future<void> _showChallenge() async {
    if (!mounted) return;
    final l10n = context.l10n;
    const target = AppConstants.templateChallengeTarget;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(
          Icons.emoji_events_rounded,
          color: Colors.amber,
          size: 40,
        ),
        title: Text(l10n.challengeTitle),
        content: Text(l10n.challengeBody(target), textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.skip),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.acceptChallenge),
          ),
        ],
      ),
    );
    if (mounted) {
      setState(() => _challengeTarget = accepted == true ? target : null);
    }
    // After picking the topic, the learner picks the starters that suit it.
    if (mounted && ref.read(chosenStartersProvider(widget.topic.id)).isEmpty) {
      _openStarters();
    }
  }

  void _onChanged(String text) {
    setState(() {}); // refresh used-template marks
    _debounce?.cancel();
    _debounce = Timer(AppConstants.draftDebounce, () {
      _repo.saveDraft(widget.topic.id, widget.topic.text, text);
    });
  }

  /// FR-7.4: insert template text and move the cursor to its end.
  void _insert(TemplateItem t) {
    final text = _ctrl.text;
    final sel = _ctrl.selection;
    final start = sel.isValid ? sel.start : text.length;
    final end = sel.isValid ? sel.end : text.length;
    final before = text.substring(0, start);
    final needsSpace =
        before.isNotEmpty && !before.endsWith(' ') && !before.endsWith('\n');
    final insert = '${needsSpace ? ' ' : ''}${t.insertText}';
    final newText = text.replaceRange(start, end, insert);
    _ctrl.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: start + insert.length),
    );
    _focus.requestFocus();
    _onChanged(newText);
  }

  /// Inserts a starter from the sentence starters guide.
  void _insertStarter(String text, String key) {
    final item = TemplateItem(id: '$_starterPrefix$key', text: text);
    if (!_picked.any((t) => t.id == item.id)) _picked.add(item);
    ref.read(usedStartersProvider.notifier).markUsed(key);
    _insert(item);
  }

  /// Chosen starters are shown first in the strip; tapping one inserts it.
  void _pick(TemplateItem t) => t.id.startsWith(_starterPrefix)
      ? _insertStarter(t.text, t.id.substring(_starterPrefix.length))
      : _insert(t);

  static const _starterPrefix = 'starter:';

  /// Choose / change the starters of this topic.
  void _openStarters() => showTopicStartersSheet(
    context,
    topicId: widget.topic.id,
    initialLevel: ref.read(currentStarterLevelProvider),
  );

  List<TemplateItem> _used(List<TemplateItem> all) {
    final lower = _ctrl.text.toLowerCase();
    final seen = <String>{};
    return [
      for (final t in all)
        if (t.detectKey.isNotEmpty &&
            lower.contains(t.detectKey) &&
            seen.add(t.detectKey))
          t,
    ];
  }

  Future<void> _submit(List<TemplateItem> templates) async {
    final l10n = context.l10n;
    final text = _ctrl.text.trim();
    if (text.isEmpty) {
      showSnack(context, l10n.writeSomethingFirst);
      return;
    }
    _debounce?.cancel();
    setState(() => _submitting = true);
    final id = _repo.submit(
      topicId: widget.topic.id,
      topicText: widget.topic.text,
      text: text,
      usedTemplates: _used(templates),
      challengeTarget: _challengeTarget,
    );
    final ok = await ref
        .read(writingCorrectionControllerProvider)
        .correct(id, text);
    if (!mounted) return;
    if (!ok) showSnack(context, l10n.pendingCorrection);
    // Leaving the screen ends & saves the study session.
    context.pushReplacement(Routes.writingAnswer(id));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    if (_ctrl.text.trim().isNotEmpty && !_submitting) {
      _repo.saveDraft(widget.topic.id, widget.topic.text, _ctrl.text);
    }
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final suggestions =
        ref.watch(templateSuggestionsProvider(widget.topic.id)).value ??
        const <TemplateItem>[];
    final chosen = [
      for (final k in ref.watch(chosenStartersProvider(widget.topic.id)))
        TemplateItem(id: '$_starterPrefix$k', text: starterTextOf(k)),
    ];
    final strip = [...chosen, ...suggestions];
    final seen = <String>{};
    final templates = [
      for (final t in [...strip, ..._picked])
        if (seen.add(t.id)) t,
    ];
    final used = _used(templates);
    final target = _challengeTarget;

    return Column(
      children: [
        Card(
          margin: const EdgeInsets.all(12),
          color: _category.color.withValues(alpha: 0.1),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.topic.text,
                  textDirection: TextDirection.ltr,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (target != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.emoji_events_rounded,
                        size: 18,
                        color: used.length >= target
                            ? Colors.green
                            : Colors.amber,
                      ),
                      const SizedBox(width: 6),
                      Text(l10n.templatesUsed(used.length, target)),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              controller: _ctrl,
              focusNode: _focus,
              onChanged: _onChanged,
              expands: true,
              maxLines: null,
              textAlignVertical: TextAlignVertical.top,
              textDirection: TextDirection.ltr,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(hintText: l10n.writeYourAnswer),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Row(
            children: [
              // FR-7.6: hide the strip to practise without help.
              TextButton.icon(
                onPressed: () => setState(() => _showStrip = !_showStrip),
                icon: Icon(
                  _showStrip ? Icons.visibility_off : Icons.lightbulb_outline,
                ),
                label: Text(
                  _showStrip ? l10n.hideTemplates : l10n.showTemplates,
                ),
              ),
              // Choose the guide's starters for this topic.
              IconButton(
                tooltip: l10n.startersChooseTitle,
                onPressed: _openStarters,
                color: _category.color,
                icon: const Icon(Icons.format_quote_rounded),
              ),
              const Spacer(),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: _category.color,
                  foregroundColor: _category.onColor,
                ),
                onPressed: _submitting ? null : () => _submit(templates),
                icon: _submitting
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.send_rounded),
                label: Text(_submitting ? l10n.correcting : l10n.submitAnswer),
              ),
            ],
          ),
        ),
        if (_showStrip && strip.isNotEmpty)
          TemplateStrip(
            templates: strip,
            onPick: _pick,
            count: max(AppConstants.templateStripCount, chosen.length),
            color: _category.color,
            usedIds: {for (final t in used) t.id},
          ),
      ],
    );
  }
}
