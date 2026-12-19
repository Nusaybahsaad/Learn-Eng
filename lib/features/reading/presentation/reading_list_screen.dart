import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../study_timer/presentation/session_duration_sheet.dart';
import '../data/reading_repository.dart';
import 'reading_kind_badge.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.reading;

/// FR-5.1: reading texts of the current level.
class ReadingListScreen extends ConsumerWidget {
  const ReadingListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: CategoryAppBar(
        category: _category,
        actions: [
          IconButton(
            tooltip: l10n.readingHistory,
            onPressed: () => context.push(Routes.readingHistory),
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(readingTextsProvider),
          data: (texts) => texts.isEmpty
              ? const EmptyState(icon: Icons.menu_book_outlined)
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: texts.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final t = texts[i];
                    return Card(
                      child: ListTile(
                        leading: Icon(_category.icon, color: _category.color),
                        title: Text(t.title),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (t.kind case final kind?)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                ),
                                child: ReadingKindBadge(kind: kind),
                              ),
                            Text(
                              t.body,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        trailing: Text(l10n.wordsCount(t.wordCount)),
                        onTap: () async {
                          final m = await showSessionDurationSheet(
                            context,
                            _category,
                          );
                          if (m != null && context.mounted) {
                            context.push(Routes.readingText(t.id, m));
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
