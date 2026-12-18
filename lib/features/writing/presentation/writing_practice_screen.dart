import 'dart:async';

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
import '../application/writing_correction_controller.dart';
import '../data/writing_repository.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.writing;

/// FR-7.x: write about the topic with the chosen sentence starters, autosave
/// the draft and submit for correction.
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
  bool _submitting = false;

  static const _starterPrefix = 'starter:';

  @override
  void initState() {
    super.initState();
    _loadDraft();
    // After picking the topic, the learner picks the starters that suit it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          ref.read(chosenStartersProvider(widget.topic.id)).isEmpty) {
        _openStarters();
      }
    });
  }

  Future<void> _loadDraft() async {
    final draft = await _repo.loadDraft(widget.topic.id);
    if (draft != null && draft.isNotEmpty && mounted && _ctrl.text.isEmpty) {
      setState(() => _ctrl.text = draft);
    }
  }

  void _onChanged(String text) {
    setState(() {}); // refresh the ✓ of the starters used in the text
    _debounce?.cancel();
    _debounce = Timer(AppConstants.draftDebounce, () {
      _repo.saveDraft(widget.topic.id, widget.topic.text, text);
    });
  }

  /// Inserts a chosen starter at the cursor and moves the cursor to its end.
  void _insertStarter(TemplateItem t) {
    ref
        .read(usedStartersProvider.notifier)
        .markUsed(t.id.substring(_starterPrefix.length));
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

  /// Choose / change the starters of this topic.
  void _openStarters() => showTopicStartersSheet(
    context,
    topicId: widget.topic.id,
    initialLevel: ref.read(currentStarterLevelProvider),
  );

  /// Chosen starters that appear in the text.
  List<TemplateItem> _used(List<TemplateItem> chosen) {
    final lower = _ctrl.text.toLowerCase();
    return [
      for (final t in chosen)
        if (t.detectKey.isNotEmpty && lower.contains(t.detectKey)) t,
    ];
  }

  Future<void> _submit(List<TemplateItem> chosen) async {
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
      usedTemplates: _used(chosen),
      challengeTarget: null,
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
    final chosen = [
      for (final k in ref.watch(chosenStartersProvider(widget.topic.id)))
        TemplateItem(id: '$_starterPrefix$k', text: starterTextOf(k)),
    ];
    final usedIds = {for (final t in _used(chosen)) t.id};

    return Column(
      children: [
        Card(
          margin: const EdgeInsets.all(12),
          color: _category.color.withValues(alpha: 0.1),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Text(
              widget.topic.text,
              textDirection: TextDirection.ltr,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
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
              // Choose / change the guide's starters for this topic.
              TextButton.icon(
                onPressed: _openStarters,
                icon: Icon(Icons.format_quote_rounded, color: _category.color),
                label: Text(
                  chosen.isEmpty ? l10n.startersChoose : l10n.startersEdit,
                ),
              ),
              const Spacer(),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: _category.color,
                  foregroundColor: _category.onColor,
                ),
                onPressed: _submitting ? null : () => _submit(chosen),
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
        // The learner's helper sentences; tapping one inserts it.
        if (chosen.isNotEmpty)
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            child: SizedBox(
              height: 52,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  itemCount: chosen.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (_, i) => ActionChip(
                    avatar: usedIds.contains(chosen[i].id)
                        ? const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 18,
                          )
                        : null,
                    label: Text(chosen[i].text),
                    onPressed: () => _insertStarter(chosen[i]),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
