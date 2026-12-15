import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/enums/category.dart';
import '../../settings/application/locale_controller.dart';

/// Remembers (per category) whether the "How to learn" card was already shown,
/// so it only appears the first time a category is opened.
class HowToLearnSeenController {
  HowToLearnSeenController(this._ref);

  final Ref _ref;

  static String _key(LearningCategory c) => 'how_to_learn_seen_${c.id}';

  bool isSeen(LearningCategory c) =>
      _ref.read(sharedPreferencesProvider).getBool(_key(c)) ?? false;

  Future<void> markSeen(LearningCategory c) =>
      _ref.read(sharedPreferencesProvider).setBool(_key(c), true);
}

final howToLearnSeenProvider = Provider<HowToLearnSeenController>(
  HowToLearnSeenController.new,
);
