import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../auth/data/auth_repository.dart';
import '../../templates/domain/template_models.dart';
import '../../writing_correction/domain/correction.dart';
import '../domain/writing_answer.dart';

class WritingRepository {
  WritingRepository(this._data, this._uid);

  final DataRepository _data;
  final String _uid;

  String get _col => FirestorePaths.writingAnswers(_uid);
  String _draftId(String topicId) => 'draft_$topicId';

  Stream<List<WritingAnswer>> watchSubmitted() => _data
      .watchCollection(
        _col,
        WritingAnswer.fromMap,
        query: (q) => q.where(
          'status',
          whereIn: [AnswerStatus.pending.name, AnswerStatus.corrected.name],
        ),
      )
      .map(
        (l) => l
          ..sort(
            (a, b) =>
                (b.date ?? DateTime.now()).compareTo(a.date ?? DateTime.now()),
          ),
      );

  Stream<WritingAnswer?> watchAnswer(String id) =>
      _data.watchDoc('$_col/$id', WritingAnswer.fromMap);

  Future<List<WritingAnswer>> pendingAnswers() => _data.getCollection(
    _col,
    WritingAnswer.fromMap,
    query: (q) => q.where('status', isEqualTo: AnswerStatus.pending.name),
  );

  // ---- Drafts (FR-7.7 / NFR-7) ----

  Future<String?> loadDraft(String topicId) async {
    final d = await _data.getDoc(
      '$_col/${_draftId(topicId)}',
      WritingAnswer.fromMap,
    );
    return d?.text;
  }

  Future<void> saveDraft(String topicId, String topicText, String text) =>
      _data.set('$_col/${_draftId(topicId)}', {
        'topicId': topicId,
        'topicText': topicText,
        'text': text,
        'status': AnswerStatus.draft.name,
        'date': FieldValue.serverTimestamp(),
      });

  // ---- Submit / correction ----

  /// Creates the submitted answer (status pending) and removes the draft.
  String submit({
    required String topicId,
    required String topicText,
    required String text,
    required List<TemplateItem> usedTemplates,
    required int? challengeTarget,
  }) {
    final id = _data.add(_col, {
      'topicId': topicId,
      'topicText': topicText,
      'text': text,
      'status': AnswerStatus.pending.name,
      'templateIds': [for (final t in usedTemplates) t.id],
      'templateKeys': [for (final t in usedTemplates) t.detectKey],
      'challengeTarget': challengeTarget,
      'date': FieldValue.serverTimestamp(),
    });
    for (final t in usedTemplates) {
      _data.add(FirestorePaths.templateUsage(_uid), {
        'templateId': t.id,
        'writingAnswerId': id,
        'date': FieldValue.serverTimestamp(),
      });
    }
    _data.delete('$_col/${_draftId(topicId)}');
    return id;
  }

  Future<void> saveCorrection(String id, CorrectionResult result) =>
      _data.update('$_col/$id', {
        'status': AnswerStatus.corrected.name,
        'errors': [for (final e in result.errors) e.toMap()],
        'score': result.score,
        'correctedAt': FieldValue.serverTimestamp(),
      });

  Future<void> delete(String id) => _data.delete('$_col/$id');
}

final writingRepositoryProvider = Provider<WritingRepository>(
  (ref) => WritingRepository(
    ref.watch(dataRepositoryProvider),
    ref.watch(requireUidProvider),
  ),
);

final writingHistoryProvider = StreamProvider<List<WritingAnswer>>(
  (ref) => ref.watch(writingRepositoryProvider).watchSubmitted(),
);

final writingAnswerProvider = StreamProvider.family<WritingAnswer?, String>(
  (ref, id) => ref.watch(writingRepositoryProvider).watchAnswer(id),
);
