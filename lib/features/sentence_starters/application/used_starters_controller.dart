import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../level/data/level_repository.dart';
import '../../settings/application/locale_controller.dart';
import '../domain/sentence_starter.dart';

/// The ✓ marks of the guide: starters the learner has already used in their
/// speaking or writing. Stored on the device.
class UsedStartersController extends Notifier<Set<String>> {
  static const _key = 'sentence_starters_used';

  @override
  Set<String> build() =>
      (ref.watch(sharedPreferencesProvider).getStringList(_key) ?? const [])
          .toSet();

  Future<void> toggle(String key) async {
    final next = {...state};
    if (!next.remove(key)) next.add(key);
    state = next;
    await ref.read(sharedPreferencesProvider).setStringList(_key, [...next]);
  }

  Future<void> markUsed(String key) async {
    if (state.contains(key)) return;
    await toggle(key);
  }
}

final usedStartersProvider =
    NotifierProvider<UsedStartersController, Set<String>>(
      UsedStartersController.new,
    );

/// Guide section matching the learner's current level.
final currentStarterLevelProvider = Provider<StarterLevel>(
  (ref) => StarterLevel.forLevel(ref.watch(currentLevelProvider)),
);
