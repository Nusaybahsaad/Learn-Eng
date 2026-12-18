import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/l10n/l10n.dart';
import '../domain/template_models.dart';

/// FR-7.2 / FR-7.3: horizontal strip above the keyboard with 3 suggestions
/// plus a "lightbulb" button that opens the full list.
class TemplateStrip extends StatelessWidget {
  const TemplateStrip({
    super.key,
    required this.templates,
    required this.onPick,
    required this.color,
    this.usedIds = const {},
    this.count = AppConstants.templateStripCount,
  });

  final List<TemplateItem> templates;
  final ValueChanged<TemplateItem> onPick;
  final Color color;
  final Set<String> usedIds;

  /// How many templates the strip shows (the rest are in the sheet).
  final int count;

  @override
  Widget build(BuildContext context) {
    final strip = templates.take(count).toList();
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
      child: SizedBox(
        height: 52,
        child: Row(
          children: [
            IconButton(
              tooltip: context.l10n.templates,
              icon: Icon(Icons.lightbulb_rounded, color: color),
              onPressed: () => showTemplatesSheet(
                context,
                templates: templates,
                onPick: onPick,
                usedIds: usedIds,
              ),
            ),
            Expanded(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 8,
                  ),
                  itemCount: strip.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (_, i) => ActionChip(
                    avatar: usedIds.contains(strip[i].id)
                        ? const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 18,
                          )
                        : null,
                    label: Text(strip[i].text),
                    onPressed: () => onPick(strip[i]),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> showTemplatesSheet(
  BuildContext context, {
  required List<TemplateItem> templates,
  required ValueChanged<TemplateItem> onPick,
  Set<String> usedIds = const {},
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (ctx, scroll) => Column(
        children: [
          Text(
            context.l10n.templates,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              controller: scroll,
              itemCount: templates.length,
              itemBuilder: (_, i) {
                final t = templates[i];
                return ListTile(
                  leading: Icon(
                    usedIds.contains(t.id)
                        ? Icons.check_circle
                        : Icons.format_quote_rounded,
                    color: usedIds.contains(t.id) ? Colors.green : null,
                  ),
                  title: Text(t.text, textDirection: TextDirection.ltr),
                  subtitle: Text(t.questionType.label(context)),
                  onTap: () {
                    Navigator.pop(ctx);
                    onPick(t);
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
