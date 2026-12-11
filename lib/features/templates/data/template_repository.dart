import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../../core/enums/content_enums.dart';
import '../../../core/enums/level.dart';
import '../../level/data/level_repository.dart';
import '../domain/template_models.dart';

/// TemplateBank component: topics, sentence starters & general templates.
class TemplateRepository {
  TemplateRepository(this._data);

  final DataRepository _data;

  Stream<List<Topic>> watchTopics(TopicKind kind, Level level) =>
      _data.watchCollection(
        FirestorePaths.topics,
        Topic.fromMap,
        query: (q) => q
            .where('kind', isEqualTo: kind.name)
            .where('levelId', isEqualTo: level.id),
      );

  Stream<Topic?> watchTopic(String id) =>
      _data.watchDoc('${FirestorePaths.topics}/$id', Topic.fromMap);

  /// FR-7.5: topic starters first, then general templates of the same
  /// question type (plus "general" ones) for the topic's kind & level.
  Stream<List<TemplateItem>> watchSuggestions(Topic topic) => _data
      .watchCollection(
        FirestorePaths.templates,
        TemplateItem.fromMap,
        query: (q) => q
            .where('kind', isEqualTo: topic.kind.name)
            .where('levelId', isEqualTo: topic.level.id),
      )
      .map((all) {
        final general =
            all
                .where(
                  (t) =>
                      t.topicId == null &&
                      (t.questionType == topic.questionType ||
                          t.questionType == QuestionType.general),
                )
                .toList()
              ..sort((a, b) {
                // exact question type first
                final ax = a.questionType == topic.questionType ? 0 : 1;
                final bx = b.questionType == topic.questionType ? 0 : 1;
                return ax.compareTo(bx);
              });
        final forTopic = all.where((t) => t.topicId == topic.id);
        return [...TemplateItem.fromTopic(topic), ...forTopic, ...general];
      });
}

final templateRepositoryProvider = Provider<TemplateRepository>(
  (ref) => TemplateRepository(ref.watch(dataRepositoryProvider)),
);

final topicsProvider = StreamProvider.family<List<Topic>, TopicKind>((
  ref,
  kind,
) {
  final level = ref.watch(currentLevelProvider);
  return ref.watch(templateRepositoryProvider).watchTopics(kind, level);
});

final topicProvider = StreamProvider.family<Topic?, String>(
  (ref, id) => ref.watch(templateRepositoryProvider).watchTopic(id),
);

/// Suggestions for a topic id (starters + general templates).
final templateSuggestionsProvider =
    StreamProvider.family<List<TemplateItem>, String>((ref, topicId) async* {
      final topic = await ref.watch(topicProvider(topicId).future);
      if (topic == null) {
        yield const [];
        return;
      }
      yield* ref.watch(templateRepositoryProvider).watchSuggestions(topic);
    });
