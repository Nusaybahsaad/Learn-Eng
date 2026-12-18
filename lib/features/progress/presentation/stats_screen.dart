import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../level/data/level_repository.dart';
import '../../level/domain/placement_result.dart';
import '../data/progress_repository.dart';
import '../domain/daily_progress.dart';
import 'daily_goal_card.dart';
import '../../../core/widgets/responsive.dart';

/// FR-3.8: weekly hours per day, category breakdown and placement history.
class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.statsTitle)),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const DailyGoalCard(),
            SectionTitle(l10n.thisWeek),
            AsyncValueView(
              value: ref.watch(weekProgressProvider),
              data: (days) => _WeekSection(days: days),
            ),
            SectionTitle(l10n.placementHistory),
            AsyncValueView(
              value: ref.watch(placementHistoryProvider),
              data: (history) => Column(
                children: [
                  if (history.isEmpty) const EmptyState(),
                  for (final r in history)
                    ListTile(
                      leading: Icon(
                        r.method == PlacementMethod.test
                            ? Icons.quiz_outlined
                            : Icons.touch_app_outlined,
                      ),
                      title: Text(
                        l10n.resultLevel(
                          r.outcome == null
                              ? '-'
                              : (r.outcome!.code == '<A1'
                                    ? l10n.belowA1
                                    : r.outcome!.code),
                          r.approvedLevel.label(context),
                        ),
                      ),
                      subtitle: Text(formatDate(context, r.date)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekSection extends StatelessWidget {
  const _WeekSection({required this.days});

  final List<DailyProgress> days;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final maxMinutes = days
        .map(
          (d) =>
              d.minutesDone > d.targetMinutes ? d.minutesDone : d.targetMinutes,
        )
        .fold<int>(1, (a, b) => a > b ? a : b);
    final total = days.fold<int>(0, (a, d) => a + d.minutesDone);

    final byCategory = {
      for (final c in LearningCategory.values)
        c: days.fold<int>(0, (a, d) => a + d.minutesFor(c)),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.totalThisWeek(formatStudyTime(context, total)),
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 160,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (final d in days)
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                '${d.minutesDone}',
                                style: theme.textTheme.labelSmall,
                              ),
                              const SizedBox(height: 4),
                              Container(
                                height: 110 * d.minutesDone / maxMinutes + 2,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: d.goalReached
                                      ? Colors.green
                                      : theme.colorScheme.primary,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                DateFormat.E(
                                  locale,
                                ).format(DateTime.parse(d.date)),
                                style: theme.textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SectionTitle(l10n.byCategory),
        for (final c in LearningCategory.values)
          ListTile(
            dense: true,
            leading: CircleAvatar(
              radius: 14,
              backgroundColor: c.color,
              child: Icon(c.icon, size: 16, color: c.onColor),
            ),
            title: Text(c.label(context)),
            subtitle: LinearProgressIndicator(
              value: total == 0 ? 0 : byCategory[c]! / total,
              color: c.color,
              backgroundColor: c.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(4),
            ),
            trailing: Text(formatStudyTime(context, byCategory[c]!)),
          ),
      ],
    );
  }
}
