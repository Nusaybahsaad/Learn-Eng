/// Central definition of Firestore collection / Storage paths.
abstract final class FirestorePaths {
  // ---- Users & private data ----
  static const users = 'users';
  static String user(String uid) => '$users/$uid';
  static String placementResults(String uid) => '${user(uid)}/placementResults';
  static String studySessions(String uid) => '${user(uid)}/studySessions';
  static String dailyProgress(String uid) => '${user(uid)}/dailyProgress';
  static String readingLogs(String uid) => '${user(uid)}/readingLogs';
  static String listeningLogs(String uid) => '${user(uid)}/listeningLogs';
  static String vocab(String uid) => '${user(uid)}/vocab';
  static String writingAnswers(String uid) => '${user(uid)}/writingAnswers';
  static String templateUsage(String uid) => '${user(uid)}/templateUsage';
  static String speakingRecordings(String uid) =>
      '${user(uid)}/speakingRecordings';
  static String lessonProgress(String uid) => '${user(uid)}/lessonProgress';

  /// All per-user sub-collections (used when deleting an account – FR-1.6).
  static List<String> userSubCollections(String uid) => [
    placementResults(uid),
    studySessions(uid),
    dailyProgress(uid),
    readingLogs(uid),
    listeningLogs(uid),
    vocab(uid),
    writingAnswers(uid),
    templateUsage(uid),
    speakingRecordings(uid),
    lessonProgress(uid),
  ];

  // ---- Content managed by the Admin ----
  static const readingTexts = 'readingTexts';
  static const listeningVideos = 'listeningVideos';
  static const topics = 'topics';
  static const templates = 'templates';
  static const lessons = 'lessons';
  static const exercises = 'exercises';
  static const guideTips = 'guideTips';
  static const articles = 'articles';

  // ---- Storage ----
  static String userRecordingsFolder(String uid) => 'users/$uid/recordings';
  static const contentAudioFolder = 'content/audio';
}
