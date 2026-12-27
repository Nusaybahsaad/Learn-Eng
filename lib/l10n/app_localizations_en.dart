// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Learn English';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get confirm => 'Confirm';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get search => 'Search...';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get done => 'Done';

  @override
  String get submit => 'Submit';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get emptyList => 'Nothing here yet';

  @override
  String get deleteConfirm => 'Are you sure you want to delete this?';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get loginSubtitle => 'Learn English step by step, at your own level.';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get signInWithApple => 'Sign in with Apple';

  @override
  String get signInFailed => 'Sign-in failed. Please try again.';

  @override
  String get levelSetupTitle => 'Determine your level';

  @override
  String get levelSetupSubtitle =>
      'Choose how you want to set your English level.';

  @override
  String get takePlacementTest => 'Take the placement test (EF SET)';

  @override
  String get takePlacementTestDesc =>
      'A free CEFR test for reading and listening. The result appears instantly.';

  @override
  String get chooseManually => 'Choose my level manually';

  @override
  String get chooseManuallyDesc =>
      'Pick the level that suits you from A1 to C1.';

  @override
  String get placementTestTitle => 'Placement test';

  @override
  String get placementTestInstructions =>
      'Tap \"Start the test\" to open efset.org in your browser. When you finish, come back here and select the CEFR level you got.';

  @override
  String get startTest => 'Start the test';

  @override
  String get testResultQuestion => 'Which level did you get?';

  @override
  String get belowA1 => 'Below A1';

  @override
  String get suggestedLevel => 'Suggested level';

  @override
  String suggestedLevelMsg(String level) {
    return 'Based on your result we suggest: $level. You can confirm it or change it.';
  }

  @override
  String get confirmLevel => 'Confirm level';

  @override
  String get changeLevel => 'Change level';

  @override
  String get manualLevelTitle => 'Choose your level';

  @override
  String get levelA1Desc => 'Basic everyday phrases';

  @override
  String get levelA2Desc => 'Simple routine conversations';

  @override
  String get levelB1Desc => 'Handle most daily situations';

  @override
  String get levelB2Desc => 'Speak and write with confidence';

  @override
  String get levelC1Desc => 'Fluent, flexible and accurate English';

  @override
  String get currentLevel => 'Current level';

  @override
  String get placementHistory => 'Placement history';

  @override
  String get retakeTest => 'Retake the placement test';

  @override
  String get retakeHint =>
      'Does your level feel easy? Retake the test to move up.';

  @override
  String resultLevel(String result, String approved) {
    return 'Result: $result → Approved: $approved';
  }

  @override
  String get levelUpdated => 'Your level was updated';

  @override
  String get dailyGoalTitle => 'Daily study goal';

  @override
  String get dailyGoalSubtitle =>
      'How many hours do you want to study every day?';

  @override
  String hoursPerDay(String value) {
    return '$value h / day';
  }

  @override
  String homeGreeting(String name) {
    return 'Hello, $name 👋';
  }

  @override
  String get todayGoal => 'Today\'s goal';

  @override
  String doneToday(String value) {
    return 'Done: $value';
  }

  @override
  String remaining(String value) {
    return 'Left: $value';
  }

  @override
  String get goalReached => 'Daily goal reached 🎉';

  @override
  String get categoriesTitle => 'What do you want to practice?';

  @override
  String get navHome => 'Home';

  @override
  String get navGuide => 'Guide';

  @override
  String get navArticles => 'Articles';

  @override
  String get navStats => 'Statistics';

  @override
  String get navSettings => 'Settings';

  @override
  String get catReading => 'Reading';

  @override
  String get catWriting => 'Writing';

  @override
  String get catListening => 'Listening';

  @override
  String get catSpeaking => 'Speaking';

  @override
  String get catGrammar => 'Grammar';

  @override
  String get catVocabulary => 'Vocabulary';

  @override
  String get sessionDurationTitle => 'Session duration';

  @override
  String get sessionDurationSubtitle => 'How long do you want to practice?';

  @override
  String get customMinutes => 'Custom (minutes)';

  @override
  String get startSession => 'Start';

  @override
  String timeRemaining(String time) {
    return 'Remaining $time';
  }

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get endSession => 'End session';

  @override
  String get sessionEndedTitle => 'Session finished ⏰';

  @override
  String get sessionEndedBody =>
      'You completed your session. Do you want to end it or extend with a new one?';

  @override
  String get extendSession => 'Extend';

  @override
  String get notifTitle => 'Session finished ⏰';

  @override
  String get notifBody => 'Great job! Your study session is over.';

  @override
  String get notifChannelName => 'Study sessions';

  @override
  String sessionSaved(int minutes) {
    return 'Session saved: $minutes min';
  }

  @override
  String get leaveSessionTitle => 'Leave the session?';

  @override
  String get leaveSessionBody => 'The time you studied so far will be saved.';

  @override
  String get leave => 'Leave';

  @override
  String get readingTexts => 'Reading texts';

  @override
  String get readingHistory => 'Reading history';

  @override
  String get newWords => 'New words';

  @override
  String get addWord => 'Add word';

  @override
  String get editWord => 'Edit word';

  @override
  String get word => 'Word';

  @override
  String get meaning => 'Meaning';

  @override
  String get shortDescription => 'Short description (example or note)';

  @override
  String get noWordsYet => 'No words recorded yet';

  @override
  String get tapWordHint => 'Tip: long-press a word in the text to add it.';

  @override
  String get readingKindStory => 'Story';

  @override
  String get readingKindArticle => 'Article';

  @override
  String wordsCount(int count) {
    return '$count words';
  }

  @override
  String get listeningOptionA => 'Watch an in-app video';

  @override
  String get listeningOptionADesc => 'Videos chosen for your level';

  @override
  String get listeningOptionB => 'Log an external video';

  @override
  String get listeningOptionBDesc =>
      'Record a video you watched outside the app';

  @override
  String get listeningHistory => 'Listening history';

  @override
  String get videoTitle => 'Video title';

  @override
  String get channelOrSource => 'Channel / source';

  @override
  String get linkOptional => 'Link (optional)';

  @override
  String get watchDurationMinutes => 'Watched duration (minutes)';

  @override
  String get inAppVideo => 'In-app video';

  @override
  String get externalVideo => 'External video';

  @override
  String get listenTimeHint =>
      'Listening time is counted only while the video is playing.';

  @override
  String noVideosForLevel(String level) {
    return 'No videos for your level ($level) yet.';
  }

  @override
  String get openVideoOnYoutube => 'Open video on YouTube';

  @override
  String get listeningAll => 'All';

  @override
  String get accentAmerican => 'American channel';

  @override
  String get accentBritish => 'British channel';

  @override
  String get openPlaylistOnYoutube => 'Open the full playlist on YouTube';

  @override
  String playlistVideosCount(int count) {
    return '$count videos';
  }

  @override
  String get externalPlayerHint =>
      'The in-app player is not supported on this device. The video opens in YouTube and the timer starts — pause it when you stop watching.';

  @override
  String get writingTopics => 'Writing topics';

  @override
  String get writingHistory => 'Writing history';

  @override
  String get writeYourAnswer => 'Write your answer here...';

  @override
  String get templates => 'Templates';

  @override
  String get hideTemplates => 'Hide templates';

  @override
  String get showTemplates => 'Show templates';

  @override
  String get challengeTitle => '\"Use the template\" challenge';

  @override
  String challengeBody(int count) {
    return 'Try to use $count templates in your answer today!';
  }

  @override
  String get acceptChallenge => 'Accept';

  @override
  String get submitAnswer => 'Submit for correction';

  @override
  String get correcting => 'Correcting...';

  @override
  String get correctionResult => 'Correction result';

  @override
  String errorsCount(int count) {
    return '$count errors';
  }

  @override
  String get spelling => 'Spelling';

  @override
  String get grammar => 'Grammar';

  @override
  String get style => 'Style';

  @override
  String get score => 'Score';

  @override
  String templatesUsed(int used, int target) {
    return 'Templates used: $used / $target';
  }

  @override
  String get pendingCorrection =>
      'No connection. Your answer was saved and will be corrected automatically when you are back online.';

  @override
  String get noErrors => 'No errors found 👏';

  @override
  String get suggestion => 'Suggestion';

  @override
  String get statusDraft => 'Draft';

  @override
  String get statusPending => 'Waiting for correction';

  @override
  String get statusCorrected => 'Corrected';

  @override
  String get writeSomethingFirst => 'Write your answer first';

  @override
  String get speakingTopics => 'Speaking topics';

  @override
  String get startRecording => 'Start recording';

  @override
  String get stopRecording => 'Stop';

  @override
  String get helpPhrases => 'Helpful phrases to respond';

  @override
  String get myRecordings => 'My recordings';

  @override
  String get micPermissionDenied =>
      'Microphone permission is required to record.';

  @override
  String get recordingSaved => 'Recording saved';

  @override
  String get selfAssessHint =>
      'Listen to your recording and evaluate yourself.';

  @override
  String get recording => 'Recording...';

  @override
  String get lessons => 'Lessons';

  @override
  String get startExercises => 'Start exercises';

  @override
  String get check => 'Check';

  @override
  String get correctAnswer => 'Correct! ✅';

  @override
  String wrongAnswer(String answer) {
    return 'Correct answer: $answer';
  }

  @override
  String get resultTitle => 'Result';

  @override
  String resultScore(int correct, int total) {
    return '$correct of $total correct';
  }

  @override
  String get noExercises => 'This lesson has no exercises yet';

  @override
  String get flashcards => 'Flashcards';

  @override
  String get myWords => 'My words';

  @override
  String get levelWordList => 'Word list';

  @override
  String levelWordsHeader(String level, int count) {
    return 'Oxford $level words · $count';
  }

  @override
  String get wordDefinition => 'Definition';

  @override
  String get wordCollocations => 'Collocations';

  @override
  String get wordExample => 'Example';

  @override
  String get addToMyWords => 'Add to My words';

  @override
  String get addedToMyWords => 'Added to My words';

  @override
  String get alreadyInMyWords => 'Already in My words';

  @override
  String get tapToFlip => 'Tap to flip';

  @override
  String get iKnewIt => 'I knew it';

  @override
  String get reviewAgain => 'Again';

  @override
  String get typeAnswer => 'Type your answer';

  @override
  String get tapWordsToBuild => 'Tap the words in the right order';

  @override
  String get playAudio => 'Play pronunciation';

  @override
  String get stageLocked => 'Finish the previous stage first';

  @override
  String get markComplete => 'Mark as completed';

  @override
  String get completed => 'Completed';

  @override
  String get moveToA1 => 'Move to A1';

  @override
  String get guideTitle => 'Learning guide';

  @override
  String get allFilter => 'All';

  @override
  String get guideTips => 'Tips';

  @override
  String get guideMethods => 'Learning methods';

  @override
  String get articlesTitle => 'Articles';

  @override
  String get myLevelOnly => 'My level only';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get thisWeek => 'This week';

  @override
  String totalThisWeek(String value) {
    return 'Total this week: $value';
  }

  @override
  String get byCategory => 'By category (this week)';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System default';

  @override
  String get editDailyGoal => 'Daily goal';

  @override
  String get logout => 'Log out';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountConfirm =>
      'All your data (logs, answers, recordings) will be permanently deleted. Continue?';

  @override
  String get adminTitle => 'Content management';

  @override
  String get adminStats => 'Usage statistics';

  @override
  String get seedDataTitle => 'Test data';

  @override
  String get seedDataSubtitle =>
      'Adds sample content for every level (texts, videos, topics, templates, lessons & exercises, tips and articles) to the database for testing the app.';

  @override
  String get seedDataAdd => 'Add data';

  @override
  String get seedDataDelete => 'Delete data';

  @override
  String seedDataAdded(int count) {
    return 'Added $count test items';
  }

  @override
  String get seedDataDeleted => 'Test data deleted';

  @override
  String get seedDataDeleteConfirm =>
      'Only the test content will be deleted; content you added yourself is not affected. Continue?';

  @override
  String get totalUsers => 'Total users';

  @override
  String get sessionsByCategory => 'Study sessions by category';

  @override
  String get adminReadingTexts => 'Reading texts';

  @override
  String get adminVideos => 'Listening videos';

  @override
  String get adminTopics => 'Writing & speaking topics';

  @override
  String get adminTemplates => 'General templates';

  @override
  String get adminLessons => 'Lessons (Grammar, Vocabulary…)';

  @override
  String get adminExercises => 'Exercises';

  @override
  String get adminGuideTips => 'Guide tips';

  @override
  String get adminArticles => 'Articles';

  @override
  String get fieldRequired => 'Required';

  @override
  String get uploadAudio => 'Upload audio file';

  @override
  String get audioUploaded => 'Audio uploaded';

  @override
  String get invalidYoutube => 'Invalid YouTube link';

  @override
  String get published => 'Published';

  @override
  String get draft => 'Draft';

  @override
  String get newItem => 'New item';

  @override
  String get filterByLevel => 'Level';

  @override
  String get any => 'Any';

  @override
  String get fieldTitle => 'Title';

  @override
  String get fieldBody => 'Text';

  @override
  String get fieldLevel => 'Level';

  @override
  String get fieldCategory => 'Category';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldYoutubeUrl => 'YouTube link';

  @override
  String get fieldQuestionType => 'Question type';

  @override
  String get fieldTopicText => 'Topic / question';

  @override
  String get fieldTemplateText => 'Template text';

  @override
  String get fieldStarters =>
      'Sentence starters / helper phrases (one per line)';

  @override
  String get fieldContent => 'Content';

  @override
  String get fieldAudio => 'Pronunciation audio';

  @override
  String get fieldType => 'Type';

  @override
  String get fieldQuestion => 'Question';

  @override
  String get fieldOptions => 'Options / words / collocations (one per line)';

  @override
  String get fieldAnswer => 'Answer';

  @override
  String get fieldPartOfSpeech => 'Part of speech (flashcard)';

  @override
  String get fieldDefinition => 'English definition (flashcard)';

  @override
  String get fieldExample => 'Example sentence (flashcard)';

  @override
  String get tapToReveal => 'Tap to show the meaning';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldOrder => 'Order';

  @override
  String get fieldTipCategory => 'Classification';

  @override
  String get fieldLesson => 'Lesson';

  @override
  String get kindWriting => 'Writing';

  @override
  String get kindSpeaking => 'Speaking';

  @override
  String get qtOpinion => 'Opinion';

  @override
  String get qtDescription => 'Description';

  @override
  String get qtComparison => 'Comparison';

  @override
  String get qtChoice => 'Choice';

  @override
  String get qtNarrative => 'Narrative';

  @override
  String get qtGeneral => 'General';

  @override
  String get exMultipleChoice => 'Multiple choice';

  @override
  String get exFillBlank => 'Fill in the blank';

  @override
  String get exReorder => 'Reorder the sentence';

  @override
  String get exFlashcard => 'Flashcard';

  @override
  String get howToLearnButton => 'How do I learn?';

  @override
  String get howToLearnTitle => 'How to learn';

  @override
  String get howToLearnGotIt => 'Got it, let\'s start';

  @override
  String get howToLearnFullGuide => 'View the full guide';

  @override
  String get htlListeningTitle => 'Listening';

  @override
  String get htlListeningIntro =>
      'The most important skill and the first one: through it we get to know sounds, letters, pronunciation, words and how sentences are built. We repeat the difficult words we hear, and even the familiar ones, because this improves speaking. Effective listening has four steps:';

  @override
  String get htlListeningStep1 =>
      'Listen without subtitles to get the general idea.';

  @override
  String get htlListeningStep2 =>
      'Listen with English subtitles, pick out the words you don\'t understand and write each new word down with its meaning and a sentence.';

  @override
  String get htlListeningStep3 => 'If needed, listen with Arabic subtitles.';

  @override
  String get htlListeningStep4 =>
      'Listen one last time without subtitles, just like the first time.';

  @override
  String get htlListeningOutro1 =>
      'With repetition, understanding grows no matter how fast the speaker is.';

  @override
  String get htlListeningOutro2 =>
      'Move up gradually: start with content made for learners with a transcript, then do intensive listening to a very short clip repeated several times (3 to 4 times a week), and extensive listening to long content just for enjoyment. You can lower the speed to 0.75 at first, and learn connected speech such as \"Whaddya do\".';

  @override
  String get htlReadingTitle => 'Reading';

  @override
  String get htlReadingStep1 =>
      'Read the text without translating and without stopping, to get the general idea.';

  @override
  String get htlReadingStep2 =>
      'Read again, pick out the words you don\'t understand and write each new word down with a sentence.';

  @override
  String get htlReadingStep3 => 'If needed, translate the text into Arabic.';

  @override
  String get htlReadingStep4 =>
      'Read one last time like the first, and you will understand more because you now know what the words mean.';

  @override
  String get htlReadingOutro =>
      'Start with texts that suit your level, then move gradually to harder ones. Don\'t translate every word: guess the meaning from the context first, and only look up words that repeat or are essential.';

  @override
  String get htlSpeakingTitle => 'Speaking';

  @override
  String get htlSpeakingBody =>
      'Learners need to listen more, vary their speaking topics every day and try to imitate what they hear; this builds up sentences and expressions and makes replies come naturally. Thinking in English, daily repetition and trying to talk to people every day improve communication and response speed. Use the words you learn when you speak.';

  @override
  String get htlWritingTitle => 'Writing';

  @override
  String get htlWritingBody =>
      'Use the words you learn in your writing. Write every day, even short sentences. Start simple, then write about your day or a topic you like, and review your mistakes and correct them.';

  @override
  String get htlVocabGrammarTitle => 'Vocabulary & grammar';

  @override
  String get htlVocabGrammarBody =>
      'Learn a word inside a sentence, not on its own: write down its meaning and a sentence of your own, then review it with spaced repetition. As for grammar, learn one rule at a time, then apply it in sentences from your own life instead of memorising it in theory. What matters is that the rule serves your speaking and writing.';

  @override
  String get grammarRules => 'Rules for your level';

  @override
  String get grammarWhatIsIt => 'What is the rule?';

  @override
  String get grammarWhen => 'When do we use it?';

  @override
  String get grammarHow => 'How do we form it?';

  @override
  String get grammarNotes => 'Notes';

  @override
  String get grammarExamples => 'Examples';

  @override
  String get grammarWarning => 'Watch out';

  @override
  String get grammarPractice => 'Practice';

  @override
  String get grammarWritingSpace => 'Writing space';

  @override
  String get grammarWritingHint => 'Write your sentences here using this rule…';

  @override
  String get grammarWritingSaved =>
      'Your writing is saved automatically on this device';

  @override
  String get grammarExtraLessons => 'Extra lessons';

  @override
  String grammarRuleOf(int number, int total) {
    return 'Rule $number of $total';
  }

  @override
  String get loadingTooLong => 'This is taking longer than usual.';

  @override
  String get checkConnection => 'Check your internet connection and try again.';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get contactSupport => 'Contact support';

  @override
  String get openInYoutube => 'Open on YouTube';

  @override
  String get sentenceStarters => 'Sentence starters';

  @override
  String get startersTab => 'Starters';

  @override
  String get starterTemplates => 'Templates';

  @override
  String get startersModels => 'Model answers';

  @override
  String get startersHowToUse => 'How to use';

  @override
  String get startersSearch => 'Search a starter or topic';

  @override
  String startersLevelSummary(int topics, int count) {
    return '$topics topics · $count starters';
  }

  @override
  String startersUsedCount(int used, int total) {
    return 'Used $used of $total ✓';
  }

  @override
  String get starterTemplatesIntro =>
      '10 ready templates that chain starters into one structure for speaking and writing. Each step suggests starters by level. Speaking templates work for writing too, and vice versa.';

  @override
  String get startersModelsIntro =>
      'Read the model aloud, then write one like it with your own ideas. Coloured words are sentence starters; try to use at least 5 in a text on another topic.';

  @override
  String get startersHowSpeaking =>
      'Using them when speaking (10–15 minutes a day)';

  @override
  String get startersHowWriting => 'Using them when writing';

  @override
  String get startersAnswerMap => 'Short answer map';

  @override
  String get startersParagraphMap => 'Paragraph map';

  @override
  String get startersTips => 'Practice tips';

  @override
  String get startersChecklist => 'Quick checklist';

  @override
  String get startersRememberTitle => 'Remember';

  @override
  String get startersWhenToUse => 'When to use it?';

  @override
  String get startersHowToApply => 'How to apply it?';

  @override
  String get startersMeaning => 'Meaning';

  @override
  String get startersAllForLevel => 'All sentence starters';

  @override
  String get startersChooseTitle => 'Choose your helper sentences';

  @override
  String get startersChooseHint =>
      'Pick the categories that fit your topic, then two sentences from each.';

  @override
  String get startersChosen => 'My helper sentences';

  @override
  String get startersChoose => 'Choose sentences';

  @override
  String get startersEdit => 'Edit';

  @override
  String startersDone(int count) {
    return 'Done ($count)';
  }

  @override
  String get startersTapToInsert =>
      'Tap a sentence to insert it into your text.';

  @override
  String get startersMarkUsedHint =>
      'After listening, tap the sentences you used to mark them ✓.';

  @override
  String get practiceSteps => 'How to practise';

  @override
  String get flashcardsEmpty =>
      'No flashcards yet. Add words to \"My words\" from the word list, reading or listening and they will show up here.';

  @override
  String flashcardsDone(int count) {
    return 'Well done! You know all $count words.';
  }

  @override
  String get flashcardsRestart => 'Start again';

  @override
  String flashcardsCount(int count) {
    return '$count words in your cards';
  }

  @override
  String get flashcardsIntro =>
      'Choose how long to study, then flip each card to check the meaning, definition and example.';
}
