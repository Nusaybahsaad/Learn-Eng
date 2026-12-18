import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../vocabulary/domain/vocab_entry.dart';
import '../../vocabulary/presentation/new_words_section.dart';
import '../data/listening_repository.dart';
import '../domain/listening.dart';
import 'external_log_screen.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.listening;

/// FR-6.8: listening history (both options) with edit & delete.
class ListeningHistoryScreen extends ConsumerWidget {
  const ListeningHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: CategoryAppBar(category: _category, title: l10n.listeningHistory),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(listeningLogsProvider),
          data: (logs) => logs.isEmpty
              ? const EmptyState()
              : ListView.builder(
                  itemCount: logs.length,
                  itemBuilder: (context, i) {
                    final log = logs[i];
                    final external = log.type == ListeningType.external;
                    return ExpansionTile(
                      leading: Icon(
                        external ? Icons.edit_calendar : Icons.smart_display,
                        color: _category.color,
                      ),
                      title: Text(log.title),
                      subtitle: Text(
                        [
                          external ? l10n.externalVideo : l10n.inAppVideo,
                          if (log.date != null) formatDate(context, log.date!),
                          formatStudyTime(context, log.seconds ~/ 60),
                        ].join(' · '),
                      ),
                      children: [
                        if (log.info.isNotEmpty)
                          ListTile(
                            dense: true,
                            leading: const Icon(Icons.info_outline),
                            title: Text(log.info),
                          ),
                        NewWordsSection(
                          logId: log.id,
                          source: VocabSource.listening,
                          color: _category.color,
                        ),
                        OverflowBar(
                          alignment: MainAxisAlignment.end,
                          children: [
                            if (external)
                              TextButton.icon(
                                onPressed: () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        ExternalLogScreen(existing: log),
                                  ),
                                ),
                                icon: const Icon(Icons.edit),
                                label: Text(l10n.edit),
                              ),
                            TextButton.icon(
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
                                      .read(listeningRepositoryProvider)
                                      .deleteLog(log.id);
                                }
                              },
                              icon: const Icon(Icons.delete_outline),
                              label: Text(l10n.delete),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
        ),
      ),
    );
  }
}
