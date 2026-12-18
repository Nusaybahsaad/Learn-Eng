import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../application/topic_starters_controller.dart';
import '../application/used_starters_controller.dart';
import 'starter_widgets.dart';

/// "My helper sentences" for a writing / speaking topic: the starters the
/// learner chose, with a button to choose them from the guide.
///
/// Tapping a starter calls [onTap] when given (writing inserts it), otherwise
/// toggles its ✓ "used" mark (speaking, after listening to the recording).
class TopicStartersCard extends ConsumerWidget {
  const TopicStartersCard({
    super.key,
    required this.topicId,
    required this.color,
    this.onTap,
    this.hint,
  });

  final String topicId;
  final Color color;
  final StarterPick? onTap;

  /// Shown under the chips when the learner has chosen starters.
  final String? hint;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final keys = ref.watch(chosenStartersProvider(topicId));
    final used = ref.watch(usedStartersProvider);

    void choose() => showTopicStartersSheet(
      context,
      topicId: topicId,
      initialLevel: ref.read(currentStarterLevelProvider),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 8, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.format_quote_rounded, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.startersChosen,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                TextButton.icon(
                  onPressed: choose,
                  icon: Icon(keys.isEmpty ? Icons.add : Icons.edit_outlined),
                  label: Text(
                    keys.isEmpty ? l10n.startersChoose : l10n.startersEdit,
                  ),
                ),
              ],
            ),
            if (keys.isEmpty)
              Padding(
                padding: const EdgeInsets.only(right: 6, left: 6),
                child: Text(
                  l10n.startersChooseHint,
                  style: theme.textTheme.bodySmall,
                ),
              )
            else ...[
              Directionality(
                textDirection: TextDirection.ltr,
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final k in keys)
                      InputChip(
                        avatar: used.contains(k)
                            ? const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 18,
                              )
                            : null,
                        label: Text(starterTextOf(k)),
                        onPressed: () => onTap != null
                            ? onTap!(starterTextOf(k), k)
                            : ref.read(usedStartersProvider.notifier).toggle(k),
                        onDeleted: () => ref
                            .read(topicStartersProvider.notifier)
                            .toggle(topicId, k),
                      ),
                  ],
                ),
              ),
              if (hint != null) ...[
                const SizedBox(height: 6),
                Text(hint!, style: theme.textTheme.bodySmall),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
