import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../application/how_to_learn_seen_controller.dart';
import '../domain/how_to_learn_section.dart';

/// Opens [category]; the first time, shows the "How to learn" card for it.
Future<void> openCategory(
  BuildContext context,
  WidgetRef ref,
  LearningCategory category,
) async {
  final seen = ref.read(howToLearnSeenProvider);
  if (seen.isSeen(category)) {
    context.push(category.route);
    return;
  }

  final result = await showModalBottomSheet<_SheetResult>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (_) =>
        _HowToLearnSheet(section: HowToLearnSection.forCategory(category)),
  );
  await seen.markSeen(category);
  if (!context.mounted) return;

  switch (result) {
    case _SheetResult.start:
      context.push(category.route);
    case _SheetResult.fullGuide:
      context.push(Routes.howToLearn);
    case null:
      break;
  }
}

enum _SheetResult { start, fullGuide }

class _HowToLearnSheet extends StatelessWidget {
  const _HowToLearnSheet({required this.section});

  final HowToLearnSection section;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: HowToLearnSectionView(section: section),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilledButton(
                  onPressed: () =>
                      Navigator.of(context).pop(_SheetResult.start),
                  child: Text(l10n.howToLearnGotIt),
                ),
                const SizedBox(height: 4),
                TextButton(
                  onPressed: () =>
                      Navigator.of(context).pop(_SheetResult.fullGuide),
                  child: Text(l10n.howToLearnFullGuide),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Title, paragraphs and numbered steps of one guide section.
class HowToLearnSectionView extends StatelessWidget {
  const HowToLearnSectionView({super.key, required this.section});

  final HowToLearnSection section;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final body = theme.textTheme.bodyLarge?.copyWith(height: 1.6);
    final steps = section.steps(l10n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: section.color.withValues(alpha: 0.15),
              child: Icon(section.icon, color: section.color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                section.title(l10n),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final p in section.intro(l10n))
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(p, style: body),
          ),
        for (var i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 13,
                  backgroundColor: section.color,
                  child: Text(
                    '${i + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(steps[i], style: body)),
              ],
            ),
          ),
        if (steps.isNotEmpty) const SizedBox(height: 4),
        for (final p in section.outro(l10n))
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(p, style: body),
          ),
      ],
    );
  }
}
