import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/connectivity_service.dart';
import '../../auth/data/auth_repository.dart';
import '../../writing_correction/data/correction_service.dart';
import '../data/writing_repository.dart';

/// Corrects an answer (FR-7.8) and retries pending ones automatically when
/// the connection comes back (FR-7.8.4).
class WritingCorrectionController {
  WritingCorrectionController(this._repo, this._service);

  final WritingRepository _repo;
  final CorrectionService _service;
  bool _syncing = false;

  /// Returns true when corrected, false when left pending.
  Future<bool> correct(String answerId, String text) async {
    try {
      final result = await _service.check(text);
      await _repo.saveCorrection(answerId, result);
      return true;
    } on CorrectionUnavailable {
      return false;
    }
  }

  Future<void> retryPending() async {
    if (_syncing) return;
    _syncing = true;
    try {
      for (final a in await _repo.pendingAnswers()) {
        final ok = await correct(a.id, a.text);
        if (!ok) break; // still offline / service down
      }
    } catch (_) {
      // ignore – will retry on next connectivity change
    } finally {
      _syncing = false;
    }
  }
}

final writingCorrectionControllerProvider =
    Provider<WritingCorrectionController>(
      (ref) => WritingCorrectionController(
        ref.watch(writingRepositoryProvider),
        ref.watch(correctionServiceProvider),
      ),
    );

/// Kept alive at the app root: watches connectivity and corrects pending
/// answers when the device is back online.
final pendingCorrectionSyncProvider = Provider<void>((ref) {
  if (ref.watch(uidProvider) == null) return;
  ref.listen<AsyncValue<bool>>(connectivityProvider, (prev, next) {
    if (next.value == true) {
      ref.read(writingCorrectionControllerProvider).retryPending();
    }
  }, fireImmediately: true);
});
