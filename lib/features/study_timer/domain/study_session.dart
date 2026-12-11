import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/enums/category.dart';
import '../../../core/utils/formatters.dart';

enum SessionSource { timer, manual }

/// `StudySession` entity (SRS §5).
class StudySession {
  const StudySession({
    this.id = '',
    required this.category,
    required this.levelId,
    required this.plannedMinutes,
    required this.actualSeconds,
    required this.source,
    this.date,
  });

  final String id;
  final LearningCategory category;
  final String levelId;
  final int plannedMinutes;
  final int actualSeconds;
  final SessionSource source;
  final DateTime? date;

  factory StudySession.fromMap(String id, Json m) => StudySession(
    id: id,
    category:
        LearningCategory.fromId(m['category'] as String?) ??
        LearningCategory.reading,
    levelId: m['levelId'] as String? ?? '',
    plannedMinutes: (m['plannedMinutes'] as num?)?.toInt() ?? 0,
    actualSeconds: (m['actualSeconds'] as num?)?.toInt() ?? 0,
    source: m['source'] == 'manual'
        ? SessionSource.manual
        : SessionSource.timer,
    date: toDateTime(m['date']),
  );

  Json toMap(DateTime now) => {
    'category': category.id,
    'levelId': levelId,
    'plannedMinutes': plannedMinutes,
    'actualSeconds': actualSeconds,
    'source': source.name,
    'day': dateKey(now),
    'date': FieldValue.serverTimestamp(),
  };
}
