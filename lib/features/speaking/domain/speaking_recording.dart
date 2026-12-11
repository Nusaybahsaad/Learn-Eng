import '../../../core/data/data_repository.dart';
import '../../../core/utils/formatters.dart';

/// `SpeakingRecording` entity (FR-8.5).
///
/// The audio file lives on the device (app documents folder); Firestore only
/// keeps the metadata. [fileName] is relative to the recordings folder because
/// the absolute app-container path can change between launches (iOS).
///
/// [storagePath]/[url] are kept for older recordings that were uploaded to
/// Firebase Storage before local storage was introduced.
class SpeakingRecording {
  const SpeakingRecording({
    required this.id,
    required this.topicId,
    required this.topicText,
    required this.fileName,
    required this.storagePath,
    required this.url,
    required this.seconds,
    this.date,
    this.source = '',
  });

  final String id;
  final String topicId;
  final String topicText;
  final String fileName;
  final String storagePath;
  final String url;
  final int seconds;
  final DateTime? date;

  /// Playable source resolved at runtime: a local file path or a remote URL.
  final String source;

  bool get isLocal => fileName.isNotEmpty;

  SpeakingRecording withSource(String source) => SpeakingRecording(
    id: id,
    topicId: topicId,
    topicText: topicText,
    fileName: fileName,
    storagePath: storagePath,
    url: url,
    seconds: seconds,
    date: date,
    source: source,
  );

  factory SpeakingRecording.fromMap(String id, Json m) => SpeakingRecording(
    id: id,
    topicId: m['topicId'] as String? ?? '',
    topicText: m['topicText'] as String? ?? '',
    fileName: m['fileName'] as String? ?? '',
    storagePath: m['storagePath'] as String? ?? '',
    url: m['url'] as String? ?? '',
    seconds: (m['seconds'] as num?)?.toInt() ?? 0,
    date: toDateTime(m['date']),
  );
}
