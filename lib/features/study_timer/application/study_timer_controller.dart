import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/enums/category.dart';
import '../../../core/services/notification_service.dart';
import '../../level/data/level_repository.dart';
import '../../progress/data/progress_repository.dart';
import '../domain/study_session.dart';

typedef NotificationTexts = ({String title, String body, String channel});

class StudyTimerState {
  const StudyTimerState({
    this.category,
    this.planned = Duration.zero,
    this.accumulated = Duration.zero,
    this.runStartedAt,
    this.finished = false,
  });

  final LearningCategory? category;
  final Duration planned;

  /// Time collected before the current running segment.
  final Duration accumulated;

  /// Non-null while the timer is running.
  final DateTime? runStartedAt;

  /// The planned duration was reached (FR-3.6.3).
  final bool finished;

  bool get isActive => category != null;
  bool get isRunning => runStartedAt != null;

  Duration get elapsed {
    final run = runStartedAt == null
        ? Duration.zero
        : DateTime.now().difference(runStartedAt!);
    final total = accumulated + run;
    return total > planned ? planned : total;
  }

  Duration get remaining => planned - elapsed;

  StudyTimerState copyWith({
    Duration? planned,
    Duration? accumulated,
    DateTime? Function()? runStartedAt,
    bool? finished,
  }) => StudyTimerState(
    category: category,
    planned: planned ?? this.planned,
    accumulated: accumulated ?? this.accumulated,
    runStartedAt: runStartedAt != null ? runStartedAt() : this.runStartedAt,
    finished: finished ?? this.finished,
  );
}

/// StudyTimer component (FR-3.2, FR-3.6).
///
/// Elapsed time is measured from wall-clock timestamps, so it stays correct
/// while the app is in the background; the session-end notification is
/// scheduled with the OS whenever the timer (re)starts.
class StudyTimerController extends Notifier<StudyTimerState> {
  Timer? _ticker;
  NotificationTexts? _texts;

  @override
  StudyTimerState build() {
    ref.onDispose(() => _ticker?.cancel());
    return const StudyTimerState();
  }

  NotificationService get _notifications =>
      ref.read(notificationServiceProvider);

  /// Starts a new session of [minutes] for [category].
  void start(
    LearningCategory category,
    int minutes, {
    required NotificationTexts texts,
    bool running = true,
  }) {
    _texts = texts;
    state = StudyTimerState(
      category: category,
      planned: Duration(minutes: minutes),
      runStartedAt: running ? DateTime.now() : null,
    );
    if (running) _onRun();
  }

  void pause() {
    if (!state.isRunning || state.finished) return;
    state = state.copyWith(
      accumulated: state.elapsed,
      runStartedAt: () => null,
    );
    _ticker?.cancel();
    unawaited(_notifications.cancelSessionEnd());
  }

  void resume() {
    if (!state.isActive || state.isRunning || state.finished) return;
    state = state.copyWith(runStartedAt: () => DateTime.now());
    _onRun();
  }

  void _onRun() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    final texts = _texts;
    if (texts != null) {
      unawaited(
        _notifications.scheduleSessionEnd(
          after: state.remaining,
          title: texts.title,
          body: texts.body,
          channelName: texts.channel,
        ),
      );
    }
  }

  void _tick() {
    if (!state.isActive) return;
    if (state.remaining <= Duration.zero) {
      _ticker?.cancel();
      state = state.copyWith(
        accumulated: state.planned,
        runStartedAt: () => null,
        finished: true,
      );
    } else {
      // Emit a new instance so listeners rebuild every second.
      state = state.copyWith();
    }
  }

  /// Ends the session, saves it and returns the studied seconds.
  int finish() {
    if (!state.isActive) return 0;
    _ticker?.cancel();
    unawaited(_notifications.cancelSessionEnd());
    final s = state;
    final seconds = s.elapsed.inSeconds;
    state = const StudyTimerState();
    if (seconds >= 5) {
      _save(s.category!, s.planned.inMinutes, seconds, SessionSource.timer);
    }
    return seconds;
  }

  /// FR-6.6: manual duration (external video).
  void recordManual(LearningCategory category, int minutes) =>
      _save(category, minutes, minutes * 60, SessionSource.manual);

  void _save(
    LearningCategory category,
    int plannedMinutes,
    int seconds,
    SessionSource source,
  ) {
    ref
        .read(progressRepositoryProvider)
        .recordSession(
          StudySession(
            category: category,
            levelId: ref.read(currentLevelProvider).id,
            plannedMinutes: plannedMinutes,
            actualSeconds: seconds,
            source: source,
          ),
          targetHours: ref.read(dailyGoalHoursProvider),
        );
  }
}

final studyTimerProvider =
    NotifierProvider<StudyTimerController, StudyTimerState>(
      StudyTimerController.new,
    );
