import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/common_widgets.dart';
import '../application/study_timer_controller.dart';
import 'session_duration_sheet.dart';

/// Wraps a practice screen with the study timer (FR-3.2 / FR-3.6):
/// starts the session on open, shows the remaining time, asks End/Extend
/// when the time is up, and saves the session when leaving.
class StudySessionScope extends ConsumerStatefulWidget {
  const StudySessionScope({
    super.key,
    required this.category,
    required this.minutes,
    required this.child,
    this.startRunning = true,
    this.onSessionSaved,
  });

  final LearningCategory category;
  final int minutes;
  final Widget child;

  /// Listening videos start paused and run only while playing (FR-6.5).
  final bool startRunning;

  /// Called with the studied seconds each time a session is saved.
  final void Function(int seconds)? onSessionSaved;

  @override
  ConsumerState<StudySessionScope> createState() => _StudySessionScopeState();
}

class _StudySessionScopeState extends ConsumerState<StudySessionScope> {
  late final StudyTimerController _controller;
  bool _dialogOpen = false;
  bool _closed = false;

  @override
  void initState() {
    super.initState();
    _controller = ref.read(studyTimerProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) => _start(widget.minutes));
  }

  void _start(int minutes) {
    if (!mounted) return;
    final l10n = context.l10n;
    _controller.start(
      widget.category,
      minutes,
      running: widget.startRunning,
      texts: (
        title: l10n.notifTitle,
        body: l10n.notifBody,
        channel: l10n.notifChannelName,
      ),
    );
  }

  void _finish() {
    final seconds = _controller.finish();
    if (seconds > 0) widget.onSessionSaved?.call(seconds);
  }

  @override
  void dispose() {
    if (!_closed) _finish();
    super.dispose();
  }

  Future<void> _onTimeUp() async {
    if (_dialogOpen) return;
    _dialogOpen = true;
    final l10n = context.l10n;
    final extend = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.sessionEndedTitle),
        content: Text(l10n.sessionEndedBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.endSession),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.extendSession),
          ),
        ],
      ),
    );
    _dialogOpen = false;
    if (!mounted) return;
    final seconds = ref.read(studyTimerProvider).elapsed.inSeconds;
    _finish();
    if (extend == true) {
      final minutes = await showSessionDurationSheet(context, widget.category);
      if (minutes != null) {
        _start(minutes);
        return;
      }
    }
    if (mounted) {
      showSnack(context, l10n.sessionSaved(seconds ~/ 60));
      _closed = true;
      Navigator.of(context).pop();
    }
  }

  Future<void> _confirmLeave() async {
    final l10n = context.l10n;
    final leave = await showConfirmDialog(
      context,
      title: l10n.leaveSessionTitle,
      message: l10n.leaveSessionBody,
      confirmLabel: l10n.leave,
    );
    if (!leave || !mounted) return;
    final seconds = ref.read(studyTimerProvider).elapsed.inSeconds;
    _finish();
    _closed = true;
    showSnack(context, l10n.sessionSaved(seconds ~/ 60));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(studyTimerProvider.select((s) => s.finished), (prev, finished) {
      if (finished && prev == false) _onTimeUp();
    });

    return PopScope(
      canPop: _closed,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmLeave();
      },
      child: Column(
        children: [
          SessionTimerBar(category: widget.category, onEnd: _confirmLeave),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}

/// Shows remaining time, progress, pause/resume and end buttons (FR-3.6.1).
class SessionTimerBar extends ConsumerWidget {
  const SessionTimerBar({super.key, required this.category, this.onEnd});

  final LearningCategory category;
  final VoidCallback? onEnd;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(studyTimerProvider);
    final controller = ref.read(studyTimerProvider.notifier);
    final l10n = context.l10n;
    final progress = state.planned.inSeconds == 0
        ? 0.0
        : state.elapsed.inSeconds / state.planned.inSeconds;

    return Material(
      color: category.color.withValues(alpha: 0.12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.timer_outlined, color: category.color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.timeRemaining(formatClock(state.remaining)),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                IconButton(
                  tooltip: state.isRunning ? l10n.pause : l10n.resume,
                  onPressed: state.finished
                      ? null
                      : (state.isRunning
                            ? controller.pause
                            : controller.resume),
                  icon: Icon(
                    state.isRunning
                        ? Icons.pause_circle_filled_rounded
                        : Icons.play_circle_fill_rounded,
                    color: category.color,
                  ),
                ),
                IconButton(
                  tooltip: l10n.endSession,
                  onPressed: onEnd,
                  icon: const Icon(Icons.stop_circle_outlined),
                ),
              ],
            ),
            LinearProgressIndicator(
              value: progress,
              color: category.color,
              backgroundColor: category.color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      ),
    );
  }
}
