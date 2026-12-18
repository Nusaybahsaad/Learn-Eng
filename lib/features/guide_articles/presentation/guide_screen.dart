import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/content_enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_value_view.dart';
import '../data/guide_articles_repository.dart';
import '../../../core/widgets/responsive.dart';

/// FR-13.x: learning guide with tips / methods filter.
class GuideScreen extends ConsumerStatefulWidget {
  const GuideScreen({super.key});

  @override
  ConsumerState<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends ConsumerState<GuideScreen> {
  TipCategory? _filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.guideTitle)),
      body: ResponsiveBody(
        child: Column(
          children: [
            SizedBox(
              height: 56,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                children: [
                  ChoiceChip(
                    label: Text(l10n.allFilter),
                    selected: _filter == null,
                    onSelected: (_) => setState(() => _filter = null),
                  ),
                  for (final c in TipCategory.values) ...[
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text(c.label(context)),
                      selected: _filter == c,
                      onSelected: (_) => setState(() => _filter = c),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: AsyncValueView(
                value: ref.watch(guideTipsProvider),
                data: (all) {
                  final tips = _filter == null
                      ? all
                      : all.where((t) => t.category == _filter).toList();
                  if (tips.isEmpty) {
                    return const EmptyState(icon: Icons.lightbulb_outline);
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: tips.length,
                    itemBuilder: (context, i) {
                      final t = tips[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ExpansionTile(
                          shape: const Border(),
                          leading: Icon(
                            t.category == TipCategory.tip
                                ? Icons.lightbulb_rounded
                                : Icons.route_rounded,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          title: Text(
                            t.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(t.category.label(context)),
                          childrenPadding: const EdgeInsets.fromLTRB(
                            16,
                            0,
                            16,
                            16,
                          ),
                          expandedCrossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SelectableText(
                              t.body,
                              style: const TextStyle(height: 1.6),
                            ),
                          ],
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
