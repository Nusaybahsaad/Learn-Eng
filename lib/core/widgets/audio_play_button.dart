import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../services/audio_service.dart';

/// Plays a remote URL or local file through the shared [AudioService].
class AudioPlayButton extends ConsumerWidget {
  const AudioPlayButton({
    super.key,
    required this.source,
    this.color,
    this.size = 32,
  });

  final String source;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audio = ref.watch(audioServiceProvider);
    return StreamBuilder<PlayerState>(
      stream: audio.playerState,
      builder: (context, snap) {
        final state = snap.data;
        final isThis = audio.currentSource == source;
        final playing =
            isThis &&
            (state?.playing ?? false) &&
            state?.processingState != ProcessingState.completed;
        final loading =
            isThis &&
            (state?.processingState == ProcessingState.loading ||
                state?.processingState == ProcessingState.buffering);
        return IconButton(
          tooltip: context.l10n.playAudio,
          iconSize: size,
          color: color,
          onPressed: () => playing ? audio.stop() : audio.play(source),
          icon: loading
              ? SizedBox.square(
                  dimension: size * 0.7,
                  child: const CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(
                  playing ? Icons.stop_circle_rounded : Icons.volume_up_rounded,
                ),
        );
      },
    );
  }
}
