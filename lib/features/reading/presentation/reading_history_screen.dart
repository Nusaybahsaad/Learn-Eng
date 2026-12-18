import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../vocabulary/data/vocab_repository.dart';
import '../../vocabulary/domain/vocab_entry.dart';
import '../../vocabulary/presentation/new_words_section.dart';
import '../data/reading_repository.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.reading;

/// FR-5.6: previous reading logs with search, word edit & delete.
class ReadingHistoryScreen extends ConsumerStatefulWidget {
  const ReadingHistoryScreen({super.key});

  @override
  ConsumerState<ReadingHistoryScreen> createState() =>
      _ReadingHistoryScreenState();
}

class _ReadingHistoryScreenState extends ConsumerState<ReadingHistoryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final words = ref.watch(myWordsProvider).value ?? const <VocabEntry>[];
    return Scaffold(
      appBar: CategoryAppBar(category: _category, title: l10n.readingHistory),
      body: ResponsiveBody(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: l10n.search,
                ),
                onChanged: (v) => setState(() => _query = v.toLowerCase()),
              ),
            ),
            Expanded(
              child: AsyncValueView(
                value: ref.watch(readingLogsProvider),
                data: (logs) {
                  final filtered = _query.isEmpty
                      ? logs
                      : logs.where((log) {
                          if (log.textTitle.toLowerCase().contains(_query)) {
                            return true;
                          }
                          return words.any(
                            (w) =>
                                w.logId == log.id &&
                                (w.word.toLowerCase().contains(_query) ||
                                    w.meaning.toLowerCase().contains(_query)),
                          );
                        }).toList();
                  if (filtered.isEmpty) return const EmptyState();
                  return ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, i) {
                      final log = filtered[i];
                      final count = words
                          .where((w) => w.logId == log.id)
                          .length;
                      return ExpansionTile(
                        leading: Icon(_category.icon, color: _category.color),
                        title: Text(log.textTitle),
                        subtitle: Text(
                          [
                            if (log.date != null)
                              formatDate(context, log.date!),
                            formatStudyTime(context, log.seconds ~/ 60),
                            l10n.wordsCount(count),
                          ].join(' · '),
                        ),
                        children: [
                          NewWordsSection(
                            logId: log.id,
                            source: VocabSource.reading,
                            color: _category.color,
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: TextButton.icon(
                              style: TextButton.styleFrom(
                                foregroundColor: Theme.of(
                                  context,
                                ).colorScheme.error,
                              ),
                              onPressed: () async {
                                final ok = await showConfirmDialog(
                                  context,
                                  message: l10n.deleteConfirm,
                                  destructive: true,
                                );
                                if (ok) {
                                  await ref
                                      .read(readingRepositoryProvider)
                                      .deleteLog(log.id);
                                }
                              },
                              icon: const Icon(Icons.delete_outline),
                              label: Text(l10n.delete),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
