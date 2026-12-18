import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../level/data/level_repository.dart';
import '../../study_timer/presentation/session_duration_sheet.dart';
import '../data/listening_repository.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.listening;

/// FR-6.1: option (a) in-app video or option (b) external video log.
class ListeningHomeScreen extends StatelessWidget {
  const ListeningHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: CategoryAppBar(
        category: _category,
        actions: [
          IconButton(
            tooltip: l10n.listeningHistory,
            onPressed: () => context.push(Routes.listeningHistory),
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _OptionCard(
              icon: Icons.smart_display_rounded,
              title: l10n.listeningOptionA,
              subtitle: l10n.listeningOptionADesc,
              onTap: () => context.push(Routes.listeningVideos),
            ),
            const SizedBox(height: 12),
            _OptionCard(
              icon: Icons.edit_calendar_rounded,
              title: l10n.listeningOptionB,
              subtitle: l10n.listeningOptionBDesc,
              onTap: () => context.push(Routes.listeningExternal),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: _category.color,
          child: Icon(icon, color: _category.onColor),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

/// FR-6.2: videos of the current level, title & description shown
/// automatically.
class ListeningVideosScreen extends ConsumerWidget {
  const ListeningVideosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: CategoryAppBar(
        category: _category,
        title: context.l10n.listeningOptionA,
      ),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(listeningVideosProvider),
          data: (videos) => videos.isEmpty
              ? EmptyState(
                  icon: Icons.smart_display_outlined,
                  message: context.l10n.noVideosForLevel(
                    ref.watch(currentLevelProvider).label(context),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: videos.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final v = videos[i];
                    return Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () async {
                          final m = await showSessionDurationSheet(
                            context,
                            _category,
                          );
                          if (m != null && context.mounted) {
                            context.push(Routes.listeningVideo(v.id, m));
                          }
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (v.thumbnail != null)
                              AspectRatio(
                                aspectRatio: 16 / 9,
                                child: Image.network(
                                  v.thumbnail!,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => ColoredBox(
                                    color: _category.color.withValues(
                                      alpha: 0.2,
                                    ),
                                    child: Icon(
                                      Icons.smart_display,
                                      color: _category.color,
                                      size: 48,
                                    ),
                                  ),
                                ),
                              ),
                            ListTile(
                              title: Text(
                                v.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                v.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
