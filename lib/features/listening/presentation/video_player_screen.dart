import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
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

const _category = LearningCategory.listening;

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
              body: EmptyState(message: context.l10n.invalidYoutube),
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
  late final YoutubePlayerController _controller;
  StreamSubscription<YoutubePlayerValue>? _sub;

  @override
  void initState() {
    super.initState();
    // FR-6.4: play/pause, seek, speed (YouTube settings menu), fullscreen.
    _controller = YoutubePlayerController.fromVideoId(
      videoId: widget.video.videoId!,
      params: const YoutubePlayerParams(
        showFullscreenButton: true,
        strictRelatedVideos: true,
        enableCaption: true,
      ),
    );
    _sub = _controller.stream.listen((value) {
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
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    // When the session time is up, stop the video too.
    ref.listen(studyTimerProvider.select((s) => s.finished), (_, finished) {
      if (finished) _controller.pauseVideo();
    });

    return Scaffold(
      appBar: CategoryAppBar(category: _category, title: widget.video.title),
      body: StudySessionScope(
        category: _category,
        minutes: widget.minutes,
        startRunning: false,
        onSessionSaved: (s) => _repo.addDuration(_logId, s),
        child: ListView(
          children: [
            // The player package still uses flutter/material: bridge the
            // theme & localizations from material_ui.
            // ignore: deprecated_member_use
            MaterialUiCompatibilityBridge(
              child: YoutubePlayer(controller: _controller),
            ),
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
                  Text(l10n.listenTimeHint, style: theme.textTheme.bodySmall),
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
    );
  }
}
