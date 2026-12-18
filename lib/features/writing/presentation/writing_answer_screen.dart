import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../writing_correction/presentation/correction_view.dart';
import '../application/writing_correction_controller.dart';
import '../data/writing_repository.dart';
import '../domain/writing_answer.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.writing;

/// Correction result of one answer: highlighted errors, summary,
/// templates used vs. the challenge target (FR-7.8, FR-9.3).
class WritingAnswerScreen extends ConsumerWidget {
  const WritingAnswerScreen({super.key, required this.answerId});

  final String answerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: CategoryAppBar(category: _category, title: l10n.correctionResult),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(writingAnswerProvider(answerId)),
          data: (answer) {
            if (answer == null) return const EmptyState();
            final ranges = findTemplateRanges(answer.text, answer.templateKeys);
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  answer.topicText,
                  textDirection: TextDirection.ltr,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                if (answer.status == AnswerStatus.pending)
                  Card(
                    color: Colors.amber.withValues(alpha: 0.2),
                    child: ListTile(
                      leading: const Icon(Icons.cloud_off),
                      title: Text(l10n.statusPending),
                      subtitle: Text(l10n.pendingCorrection),
                      trailing: IconButton(
                        tooltip: l10n.retry,
                        icon: const Icon(Icons.refresh),
                        onPressed: () async {
                          final ok = await ref
                              .read(writingCorrectionControllerProvider)
                              .correct(answer.id, answer.text);
                          if (!ok && context.mounted) {
                            showSnack(context, l10n.pendingCorrection);
                          }
                        },
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: HighlightedAnswer(
                      text: answer.text,
                      errors: answer.errors,
                      templateRanges: ranges,
                    ),
                  ),
                ),
                if (answer.challengeTarget != null ||
                    answer.templateIds.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.emoji_events_rounded,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.templatesUsed(
                            answer.templateIds.length,
                            answer.challengeTarget ?? answer.templateIds.length,
                          ),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                if (answer.status == AnswerStatus.corrected)
                  CorrectionSummary(
                    text: answer.text,
                    errors: answer.errors,
                    score: answer.score ?? 0,
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// FR-7.9: previous writing answers and their correction results.
class WritingHistoryScreen extends ConsumerWidget {
  const WritingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: CategoryAppBar(category: _category, title: l10n.writingHistory),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(writingHistoryProvider),
          data: (answers) => answers.isEmpty
              ? const EmptyState()
              : ListView.builder(
                  itemCount: answers.length,
                  itemBuilder: (context, i) {
                    final a = answers[i];
                    final corrected = a.status == AnswerStatus.corrected;
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: corrected
                            ? _category.color
                            : Colors.amber.withValues(alpha: 0.4),
                        foregroundColor: _category.onColor,
                        child: corrected
                            ? Text('${a.score ?? 0}')
                            : const Icon(Icons.hourglass_top),
                      ),
                      title: Text(
                        a.topicText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.ltr,
                      ),
                      subtitle: Text(
                        [
                          if (a.date != null) formatDate(context, a.date!),
                          corrected
                              ? '${l10n.statusCorrected} · ${l10n.errorsCount(a.errors.length)}'
                              : l10n.statusPending,
                        ].join(' · '),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          final ok = await showConfirmDialog(
                            context,
                            message: l10n.deleteConfirm,
                            destructive: true,
                          );
                          if (ok) {
                            await ref
                                .read(writingRepositoryProvider)
                                .delete(a.id);
                          }
                        },
                      ),
                      onTap: () => context.push(Routes.writingAnswer(a.id)),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
