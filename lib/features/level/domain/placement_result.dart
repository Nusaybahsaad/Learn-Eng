import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/enums/level.dart';
import '../../../core/utils/formatters.dart';

enum PlacementMethod { test, manual }

/// `PlacementResult` entity (FR-2.10).
class PlacementResult {
  const PlacementResult({
    required this.id,
    required this.method,
    this.outcome,
    required this.approvedLevel,
    required this.date,
  });

  final String id;
  final PlacementMethod method;

  /// The EF SET result entered by the user (null for manual selection).
  final PlacementOutcome? outcome;
  final Level approvedLevel;
  final DateTime date;

  factory PlacementResult.fromMap(String id, Json m) => PlacementResult(
    id: id,
    method: m['method'] == 'test'
        ? PlacementMethod.test
        : PlacementMethod.manual,
    outcome: PlacementOutcome.fromName(m['resultLevel'] as String?),
    approvedLevel: Level.fromId(m['approvedLevel'] as String?) ?? Level.a1,
    date: toDateTime(m['date']) ?? DateTime.now(),
  );

  Json toMap() => {
    'method': method.name,
    'resultLevel': outcome?.name,
    'approvedLevel': approvedLevel.id,
    'date': FieldValue.serverTimestamp(),
  };
}
