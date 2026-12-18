import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../study_timer/application/study_timer_controller.dart';
import '../../study_timer/presentation/study_session_scope.dart';
import '../../vocabulary/domain/vocab_entry.dart';
import '../../vocabulary/presentation/new_words_section.dart';
import '../data/listening_repository.dart';
import '../domain/listening.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.listening;

/// `youtube_player_iframe` relies on `webview_flutter`, which has no Windows /
/// Linux implementation: there the video is opened in YouTube instead.
bool get _embeddedPlayerSupported =>
    kIsWeb ||
    defaultTargetPlatform == TargetPlatform.android ||
    defaultTargetPlatform == TargetPlatform.iOS ||
    defaultTargetPlatform == TargetPlatform.macOS;

/// FR-6.3 → FR-6.5: in-app YouTube player; the timer runs only while the
/// video is playing.
class VideoPlayerScreen extends ConsumerWidget {
  const VideoPlayerScreen({
    super.key,
    required this.videoId,
    required this.minutes,
  });

  final String videoId;
  final int minutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoAsync = ref.watch(listeningVideoProvider(videoId));
    return AsyncValueView(
      value: videoAsync,
      data: (video) => video == null || video.videoId == null
          ? Scaffold(
              appBar: const CategoryAppBar(category: _category),
              body: ResponsiveBody(
                child: EmptyState(message: context.l10n.invalidYoutube),
              ),
            )
          : _PlayerView(video: video, minutes: minutes),
    );
  }
}

class _PlayerView extends ConsumerStatefulWidget {
  const _PlayerView({required this.video, required this.minutes});

  final ListeningVideo video;
  final int minutes;

  @override
  ConsumerState<_PlayerView> createState() => _PlayerViewState();
}

class _PlayerViewState extends ConsumerState<_PlayerView> {
  late final ListeningRepository _repo = ref.read(listeningRepositoryProvider);
  late final String _logId = _repo.createInAppLog(widget.video);
  late final StudyTimerController _timer = ref.read(
    studyTimerProvider.notifier,
  );
  YoutubePlayerController? _controller;
  StreamSubscription<YoutubePlayerValue>? _sub;

  @override
  void initState() {
    super.initState();
    if (!_embeddedPlayerSupported) return;
    // FR-6.4: play/pause, seek, speed (YouTube settings menu), fullscreen.
    final controller = YoutubePlayerController.fromVideoId(
      videoId: widget.video.videoId!,
      params: const YoutubePlayerParams(
        showFullscreenButton: true,
        strictRelatedVideos: true,
        enableCaption: true,
      ),
    );
    _controller = controller;
    _sub = controller.stream.listen((value) {
      if (value.playerState == PlayerState.playing) {
        _timer.resume();
      } else if (value.playerState == PlayerState.paused ||
          value.playerState == PlayerState.ended ||
          value.playerState == PlayerState.buffering) {
        _timer.pause();
      }
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    _controller?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    // When the session time is up, stop the video too.
    ref.listen(studyTimerProvider.select((s) => s.finished), (_, finished) {
      if (finished) _controller?.pauseVideo();
    });

    return Scaffold(
      appBar: CategoryAppBar(
        category: _category,
        title: widget.video.title,
        // Escape hatch: some videos refuse to play inside an embedded
        // player, so the original is always one tap away.
        actions: [
          IconButton(
            icon: const Icon(Icons.open_in_new),
            tooltip: l10n.openInYoutube,
            onPressed: () => _openOnYoutube(context, widget.video),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: StudySessionScope(
          category: _category,
          minutes: widget.minutes,
          startRunning: false,
          onSessionSaved: (s) => _repo.addDuration(_logId, s),
          child: ListView(
            children: [
              if (_controller case final controller?)
                // The player package still uses flutter/material: bridge the
                // theme & localizations from material_ui.
                // ignore: deprecated_member_use
                MaterialUiCompatibilityBridge(
                  child: YoutubePlayer(controller: controller),
                )
              else
                _ExternalPlayer(video: widget.video, onOpened: _timer.resume),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.video.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(widget.video.description),
                    const SizedBox(height: 8),
                    Text(
                      _controller == null
                          ? l10n.externalPlayerHint
                          : l10n.listenTimeHint,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Divider(),
              NewWordsSection(
                logId: _logId,
                source: VocabSource.listening,
                color: _category.color,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> _openOnYoutube(BuildContext context, ListeningVideo video) async {
  var ok = false;
  try {
    ok = await launchUrl(
      Uri.parse('https://www.youtube.com/watch?v=${video.videoId}'),
      mode: LaunchMode.externalApplication,
    );
  } catch (_) {
    ok = false;
  }
  if (!ok && context.mounted) showSnack(context, context.l10n.errorGeneric);
}

/// Fallback for platforms without an embeddable web view (Windows / Linux).
class _ExternalPlayer extends StatelessWidget {
  const _ExternalPlayer({required this.video, required this.onOpened});

  final ListeningVideo video;
  final VoidCallback onOpened;

  Future<void> _open() async {
    final url = 'https://www.youtube.com/watch?v=${video.videoId}';
    final ok = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (ok) onOpened();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: InkWell(
            onTap: _open,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (video.thumbnail != null)
                  Image.network(
                    video.thumbnail!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => ColoredBox(
                      color: _category.color.withValues(alpha: 0.2),
                    ),
                  ),
                const Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    size: 72,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: FilledButton.icon(
            onPressed: _open,
            icon: const Icon(Icons.open_in_new),
            label: Text(context.l10n.openVideoOnYoutube),
          ),
        ),
      ],
    );
  }
}
