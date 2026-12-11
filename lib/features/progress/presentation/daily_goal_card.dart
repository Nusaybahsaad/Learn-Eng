import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../data/progress_repository.dart';

/// FR-3.3: today's done (x), remaining (y) and a progress bar.
class DailyGoalCard extends ConsumerWidget {
  const DailyGoalCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final progress = ref.watch(todayProgressProvider).value;
    final done = progress?.minutesDone ?? 0;
    final left = progress?.minutesLeft ?? 0;
    final ratio = progress?.ratio ?? 0;

    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.flag_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  l10n.todayGoal,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  '${(ratio * 100).round()}%',
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 14),
            LinearProgressIndicator(
              value: ratio,
              minHeight: 12,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 12),
            if (progress?.goalReached ?? false)
              Text(
                l10n.goalReached,
                style: const TextStyle(fontWeight: FontWeight.bold),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: Text(l10n.doneToday(formatStudyTime(context, done))),
                  ),
                  Text(l10n.remaining(formatStudyTime(context, left))),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
