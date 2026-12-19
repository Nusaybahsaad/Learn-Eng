import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../study_timer/presentation/study_session_scope.dart';
import '../../vocabulary/domain/vocab_entry.dart';
import '../../vocabulary/presentation/new_words_section.dart';
import '../data/reading_repository.dart';
import '../domain/reading.dart';
import 'reading_kind_badge.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.reading;

/// FR-5.2 → FR-5.5: read in-app with the timer, record new words,
/// and keep the reading log automatically.
class ReadingScreen extends ConsumerWidget {
  const ReadingScreen({super.key, required this.textId, required this.minutes});

  final String textId;
  final int minutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textAsync = ref.watch(readingTextProvider(textId));
    return Scaffold(
      appBar: CategoryAppBar(
        category: _category,
        title: textAsync.value?.title,
      ),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: textAsync,
          data: (text) => text == null
              ? const EmptyState()
              : _ReadingSession(text: text, minutes: minutes),
        ),
      ),
    );
  }
}

class _ReadingSession extends ConsumerStatefulWidget {
  const _ReadingSession({required this.text, required this.minutes});

  final ReadingText text;
  final int minutes;

  @override
  ConsumerState<_ReadingSession> createState() => _ReadingSessionState();
}

class _ReadingSessionState extends ConsumerState<_ReadingSession> {
  late final ReadingRepository _repo = ref.read(readingRepositoryProvider);
  late final String _logId = _repo.createLog(widget.text);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return StudySessionScope(
      category: _category,
      minutes: widget.minutes,
      onSessionSaved: (seconds) => _repo.addDuration(_logId, seconds),
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.text.kind case final kind?) ...[
                    ReadingKindBadge(kind: kind),
                    const SizedBox(height: 8),
                  ],
                  Text(widget.text.title, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 12),
                  SelectableText(
                    widget.text.body,
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.7),
                    // FR-5.8: select a word → "Add word".
                    contextMenuBuilder: (context, editable) {
                      final value = editable.textEditingValue;
                      final selected = value.selection
                          .textInside(value.text)
                          .trim();
                      return AdaptiveTextSelectionToolbar.buttonItems(
                        anchors: editable.contextMenuAnchors,
                        buttonItems: [
                          if (selected.isNotEmpty)
                            ContextMenuButtonItem(
                              label: l10n.addWord,
                              onPressed: () {
                                editable.hideToolbar();
                                addWordFlow(
                                  context,
                                  ref,
                                  logId: _logId,
                                  source: VocabSource.reading,
                                  prefill: selected,
                                );
                              },
                            ),
                          ...editable.contextMenuButtonItems,
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(l10n.tapWordHint, style: theme.textTheme.bodySmall),
          ),
          const Divider(height: 32),
          NewWordsSection(
            logId: _logId,
            source: VocabSource.reading,
            color: _category.color,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
