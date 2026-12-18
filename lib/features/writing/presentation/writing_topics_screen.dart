import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/enums/content_enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../study_timer/presentation/session_duration_sheet.dart';
import '../../templates/data/template_repository.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.writing;

/// FR-7.1: writing topics of the current level.
class WritingTopicsScreen extends ConsumerWidget {
  const WritingTopicsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: CategoryAppBar(
        category: _category,
        actions: [
          IconButton(
            tooltip: l10n.sentenceStarters,
            onPressed: () =>
                context.push(Routes.sentenceStarters(_category.id)),
            icon: const Icon(Icons.format_quote_rounded),
          ),
          IconButton(
            tooltip: l10n.writingHistory,
            onPressed: () => context.push(Routes.writingHistory),
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(topicsProvider(TopicKind.writing)),
          data: (topics) => topics.isEmpty
              ? const EmptyState(icon: Icons.edit_note)
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: topics.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final t = topics[i];
                    return Card(
                      child: ListTile(
                        leading: Icon(_category.icon, color: _category.color),
                        title: Text(t.text, textDirection: TextDirection.ltr),
                        subtitle: Text(
                          t.subtitle ?? t.questionType.label(context),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () async {
                          final m = await showSessionDurationSheet(
                            context,
                            _category,
                          );
                          if (m != null && context.mounted) {
                            context.push(Routes.writingPractice(t.id, m));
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
