import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../services/tts_service.dart';

/// Reads [text] aloud through the shared [TtsService]; shows a stop icon
/// while that text is being spoken. When [asset] (a bundled audio file) is
/// given it is played instead of the device text-to-speech engine.
class SpeakButton extends ConsumerWidget {
  const SpeakButton({
    super.key,
    required this.text,
    this.asset,
    this.color,
    this.size = 24,
  });

  final String text;
  final String? asset;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tts = ref.watch(ttsServiceProvider);
    return ValueListenableBuilder<String?>(
      valueListenable: tts.speaking,
      builder: (context, speaking, _) {
        final active = speaking == text.trim();
        return IconButton(
          tooltip: context.l10n.playAudio,
          iconSize: size,
          color: color,
          onPressed: () => tts.toggle(text, asset: asset),
          icon: Icon(
            active ? Icons.stop_circle_rounded : Icons.volume_up_rounded,
          ),
        );
      },
    );
  }
}
