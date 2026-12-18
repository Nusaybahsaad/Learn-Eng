import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/level.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../data/admin_repository.dart';
import '../domain/admin_entities.dart';
import '../../../core/widgets/responsive.dart';

/// Lists the documents of one content type with level filter, add, edit
/// and delete (FR-11.3 → FR-11.12).
class AdminListScreen extends ConsumerStatefulWidget {
  const AdminListScreen({super.key, required this.entityKey, this.parentId});

  final String entityKey;
  final String? parentId;

  @override
  ConsumerState<AdminListScreen> createState() => _AdminListScreenState();
}

class _AdminListScreenState extends ConsumerState<AdminListScreen> {
  Level? _level;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final entity = adminEntityByKey(widget.entityKey);
    if (entity == null) {
      return const Scaffold(body: ResponsiveBody(child: EmptyState()));
    }

    final docs = ref.watch(
      adminDocsProvider((entity: entity.key, parentId: widget.parentId)),
    );

    return Scaffold(
      appBar: AppBar(title: Text(entity.title(l10n))),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(
          Routes.adminEdit(entity.key, lessonId: widget.parentId),
        ),
        icon: const Icon(Icons.add),
        label: Text(l10n.add),
      ),
      body: ResponsiveBody(
        child: Column(
          children: [
            if (entity.hasLevel)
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
                      label: Text(l10n.any),
                      selected: _level == null,
                      onSelected: (_) => setState(() => _level = null),
                    ),
                    for (final lv in Level.values) ...[
                      const SizedBox(width: 6),
                      ChoiceChip(
                        label: Text(lv.label(context)),
                        selected: _level == lv,
                        onSelected: (_) => setState(() => _level = lv),
                      ),
                    ],
                  ],
                ),
              ),
            Expanded(
              child: AsyncValueView(
                value: docs,
                data: (all) {
                  final list = _level == null
                      ? all
                      : all
                            .where((d) => d.data['levelId'] == _level!.id)
                            .toList();
                  if (list.isEmpty) return const EmptyState();
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 96),
                    itemCount: list.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 6),
                    itemBuilder: (context, i) {
                      final doc = list[i];
                      return Card(
                        child: ListTile(
                          leading: Icon(entity.icon),
                          title: Text(
                            '${doc.data[entity.titleKey] ?? ''}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: entity.subtitle == null
                              ? null
                              : Text(entity.subtitle!(context, doc.data)),
                          onTap: () => context.push(
                            Routes.adminEdit(
                              entity.key,
                              id: doc.id,
                              lessonId: widget.parentId,
                            ),
                          ),
                          trailing: PopupMenuButton<String>(
                            onSelected: (v) async {
                              if (v == 'children') {
                                context.push(
                                  Routes.adminList(
                                    entity.childEntity!,
                                    lessonId: doc.id,
                                  ),
                                );
                              } else if (v == 'delete') {
                                final ok = await showConfirmDialog(
                                  context,
                                  message: l10n.deleteConfirm,
                                  destructive: true,
                                );
                                if (ok) {
                                  await ref
                                      .read(adminRepositoryProvider)
                                      .delete(entity, doc.id);
                                }
                              }
                            },
                            itemBuilder: (_) => [
                              if (entity.childEntity != null)
                                PopupMenuItem(
                                  value: 'children',
                                  child: Text(
                                    adminEntityByKey(
                                      entity.childEntity!,
                                    )!.title(l10n),
                                  ),
                                ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text(l10n.delete),
                              ),
                            ],
                          ),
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
