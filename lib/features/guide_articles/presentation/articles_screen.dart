import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../level/data/level_repository.dart';
import '../data/guide_articles_repository.dart';
import '../../../core/widgets/responsive.dart';

/// FR-14.x: published articles, optional "my level only" filter.
class ArticlesScreen extends ConsumerStatefulWidget {
  const ArticlesScreen({super.key});

  @override
  ConsumerState<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends ConsumerState<ArticlesScreen> {
  bool _myLevel = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final level = ref.watch(currentLevelProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.articlesTitle)),
      body: ResponsiveBody(
        child: Column(
          children: [
            SwitchListTile(
              title: Text(l10n.myLevelOnly),
              value: _myLevel,
              onChanged: (v) => setState(() => _myLevel = v),
            ),
            Expanded(
              child: AsyncValueView(
                value: ref.watch(publishedArticlesProvider),
                data: (all) {
                  final list = _myLevel
                      ? all
                            .where((a) => a.level == null || a.level == level)
                            .toList()
                      : all;
                  if (list.isEmpty) {
                    return const EmptyState(icon: Icons.article_outlined);
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: list.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) {
                      final a = list[i];
                      return Card(
                        child: ListTile(
                          title: Text(
                            a.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            a.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: a.level == null
                              ? null
                              : LevelBadge(level: a.level!),
                          onTap: () => context.push(Routes.article(a.id)),
                        ),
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

class ArticleDetailScreen extends ConsumerWidget {
  const ArticleDetailScreen({super.key, required this.articleId});

  final String articleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final articleAsync = ref.watch(articleProvider(articleId));
    return Scaffold(
      appBar: AppBar(title: Text(articleAsync.value?.title ?? '')),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: articleAsync,
          data: (a) => a == null
              ? const EmptyState()
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      a.title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        if (a.level != null) LevelBadge(level: a.level!),
                        const SizedBox(width: 8),
                        if (a.date != null) Text(formatDate(context, a.date!)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SelectableText(
                      a.body,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge?.copyWith(height: 1.7),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
