import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/enums/level.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/youtube.dart';

/// Accent of a built-in playlist (American / British channel).
enum ListeningAccent { american, british }

/// `ListeningVideo` entity – YouTube video added by the Admin (FR-11.5).
class ListeningVideo {
  const ListeningVideo({
    required this.id,
    required this.title,
    required this.description,
    required this.youtubeUrl,
    required this.level,
    this.accent,
    this.duration = '',
  });

  final String id;
  final String title;
  final String description;
  final String youtubeUrl;
  final Level level;

  /// Set for the videos of the built-in playlists, null for Admin videos.
  final ListeningAccent? accent;

  /// e.g. `5:27`; empty when unknown.
  final String duration;

  String? get videoId => extractYoutubeId(youtubeUrl);
  String? get thumbnail => videoId == null
      ? null
      : 'https://img.youtube.com/vi/$videoId/mqdefault.jpg';

  factory ListeningVideo.fromMap(String id, Json m) => ListeningVideo(
    id: id,
    title: m['title'] as String? ?? '',
    description: m['description'] as String? ?? '',
    youtubeUrl: m['youtubeUrl'] as String? ?? '',
    level: Level.fromId(m['levelId'] as String?) ?? Level.a1,
  );
}

enum ListeningType { inApp, external }

/// `ListeningLog` entity (FR-6.8) – option (a) in-app or (b) external.
class ListeningLog {
  const ListeningLog({
    required this.id,
    required this.type,
    this.videoId,
    required this.title,
    this.info = '',
    this.url = '',
    required this.seconds,
    this.date,
  });

  final String id;
  final ListeningType type;
  final String? videoId;
  final String title;

  /// Channel / source.
  final String info;
  final String url;
  final int seconds;
  final DateTime? date;

  factory ListeningLog.fromMap(String id, Json m) => ListeningLog(
    id: id,
    type: m['type'] == 'external'
        ? ListeningType.external
        : ListeningType.inApp,
    videoId: m['videoId'] as String?,
    title: m['title'] as String? ?? '',
    info: m['info'] as String? ?? '',
    url: m['url'] as String? ?? '',
    seconds: (m['seconds'] as num?)?.toInt() ?? 0,
    date: toDateTime(m['date']),
  );

  static Json inApp(ListeningVideo v) => {
    'type': ListeningType.inApp.name,
    'videoId': v.id,
    'title': v.title,
    'info': v.description,
    'url': v.youtubeUrl,
    'seconds': 0,
    'date': FieldValue.serverTimestamp(),
  };

  static Json external({
    required String title,
    required String info,
    required String url,
    required int minutes,
    bool isNew = true,
  }) => {
    'type': ListeningType.external.name,
    'title': title,
    'info': info,
    'url': url,
    'seconds': minutes * 60,
    if (isNew) 'date': FieldValue.serverTimestamp(),
  };
}
