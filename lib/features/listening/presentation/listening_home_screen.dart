import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../level/data/level_repository.dart';
import '../../study_timer/presentation/session_duration_sheet.dart';
import '../data/builtin_playlists.dart';
import '../data/listening_repository.dart';
import '../domain/listening.dart';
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
/// automatically. The built-in playlists (American / British channel) come
/// first, each of their videos on its own card, then the Admin's videos.
class ListeningVideosScreen extends ConsumerStatefulWidget {
  const ListeningVideosScreen({super.key});

  @override
  ConsumerState<ListeningVideosScreen> createState() =>
      _ListeningVideosScreenState();
}

class _ListeningVideosScreenState extends ConsumerState<ListeningVideosScreen> {
  /// null = all videos.
  ListeningAccent? _accent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final level = ref.watch(currentLevelProvider);
    final playlists = builtinPlaylistsFor(level);
    return Scaffold(
      appBar: CategoryAppBar(category: _category, title: l10n.listeningOptionA),
      body: ResponsiveBody(
        child: AsyncValueView(
          value: ref.watch(listeningVideosProvider),
          data: (all) {
            final videos = _accent == null
                ? all
                : [
                    for (final v in all)
                      if (v.accent == _accent) v,
                  ];
            final shownPlaylists = [
              for (final p in playlists)
                if (_accent == null || p.accent == _accent) p,
            ];
            final header = <Widget>[
              if (playlists.isNotEmpty) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final a in <ListeningAccent?>[
                      null,
                      ...ListeningAccent.values,
                    ])
                      ChoiceChip(
                        label: Text(_accentLabel(context, a)),
                        selected: _accent == a,
                        onSelected: (_) => setState(() => _accent = a),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                for (final p in shownPlaylists) ...[
                  _PlaylistCard(playlist: p),
                  const SizedBox(height: 12),
                ],
              ],
            ];
            if (videos.isEmpty) {
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  ...header,
                  EmptyState(
                    icon: Icons.smart_display_outlined,
                    message: l10n.noVideosForLevel(level.label(context)),
                  ),
                ],
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: header.length + videos.length,
              itemBuilder: (context, i) => i < header.length
                  ? header[i]
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _VideoCard(video: videos[i - header.length]),
                    ),
            );
          },
        ),
      ),
    );
  }
}

String _accentLabel(BuildContext context, ListeningAccent? accent) =>
    switch (accent) {
      null => context.l10n.listeningAll,
      ListeningAccent.american => context.l10n.accentAmerican,
      ListeningAccent.british => context.l10n.accentBritish,
    };

/// One playlist of the level, with a link to open it whole on YouTube.
class _PlaylistCard extends StatelessWidget {
  const _PlaylistCard({required this.playlist});

  final BuiltinPlaylist playlist;

  Future<void> _open(BuildContext context) async {
    var ok = false;
    try {
      ok = await launchUrl(
        Uri.parse(playlist.url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      ok = false;
    }
    if (!ok && context.mounted) showSnack(context, context.l10n.errorGeneric);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _category.color,
          child: Icon(Icons.playlist_play_rounded, color: _category.onColor),
        ),
        title: Text(
          '${_accentLabel(context, playlist.accent)} · ${playlist.level.code}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${playlist.channel} · '
          '${l10n.playlistVideosCount(playlist.videos.length)}',
        ),
        trailing: IconButton(
          tooltip: l10n.openPlaylistOnYoutube,
          icon: const Icon(Icons.open_in_new),
          onPressed: () => _open(context),
        ),
        onTap: () => _open(context),
      ),
    );
  }
}

class _VideoCard extends StatelessWidget {
  const _VideoCard({required this.video});

  final ListeningVideo video;

  @override
  Widget build(BuildContext context) {
    final v = video;
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () async {
          final m = await showSessionDurationSheet(context, _category);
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
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      v.thumbnail!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => ColoredBox(
                        color: _category.color.withValues(alpha: 0.2),
                        child: Icon(
                          Icons.smart_display,
                          color: _category.color,
                          size: 48,
                        ),
                      ),
                    ),
                    if (v.duration.isNotEmpty)
                      PositionedDirectional(
                        end: 8,
                        bottom: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.75),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            v.duration,
                            textDirection: TextDirection.ltr,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ListTile(
              title: Text(
                v.title,
                textDirection: v.accent == null ? null : TextDirection.ltr,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                v.accent == null
                    ? v.description
                    : '${_accentLabel(context, v.accent)} · ${v.description}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
