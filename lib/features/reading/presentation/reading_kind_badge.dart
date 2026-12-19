import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/reading.dart';

/// Small "Story" / "Article" badge for a reading text.
class ReadingKindBadge extends StatelessWidget {
  const ReadingKindBadge({super.key, required this.kind});

  final ReadingKind kind;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final (label, icon, bg, fg) = switch (kind) {
      ReadingKind.story => (
        l10n.readingKindStory,
        Icons.auto_stories_outlined,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      ReadingKind.article => (
        l10n.readingKindArticle,
        Icons.article_outlined,
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
