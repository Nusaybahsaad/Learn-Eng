import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn English'**
  String get appTitle;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get search;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @emptyList.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get emptyList;

  /// No description provided for @deleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this?'**
  String get deleteConfirm;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String minutesShort(int count);

  /// No description provided for @hoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String hoursMinutes(int hours, int minutes);

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Learn English step by step, at your own level.'**
  String get loginSubtitle;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @signInWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get signInWithApple;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get signInFailed;

  /// No description provided for @levelSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Determine your level'**
  String get levelSetupTitle;

  /// No description provided for @levelSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to set your English level.'**
  String get levelSetupSubtitle;

  /// No description provided for @takePlacementTest.
  ///
  /// In en, this message translates to:
  /// **'Take the placement test (EF SET)'**
  String get takePlacementTest;

  /// No description provided for @takePlacementTestDesc.
  ///
  /// In en, this message translates to:
  /// **'A free CEFR test for reading and listening. The result appears instantly.'**
  String get takePlacementTestDesc;

  /// No description provided for @chooseManually.
  ///
  /// In en, this message translates to:
  /// **'Choose my level manually'**
  String get chooseManually;

  /// No description provided for @chooseManuallyDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick the level that suits you from A1 to C1.'**
  String get chooseManuallyDesc;

  /// No description provided for @placementTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Placement test'**
  String get placementTestTitle;

  /// No description provided for @placementTestInstructions.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Start the test\" to open efset.org in your browser. When you finish, come back here and select the CEFR level you got.'**
  String get placementTestInstructions;

  /// No description provided for @startTest.
  ///
  /// In en, this message translates to:
  /// **'Start the test'**
  String get startTest;

  /// No description provided for @testResultQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which level did you get?'**
  String get testResultQuestion;

  /// No description provided for @belowA1.
  ///
  /// In en, this message translates to:
  /// **'Below A1'**
  String get belowA1;

  /// No description provided for @suggestedLevel.
  ///
  /// In en, this message translates to:
  /// **'Suggested level'**
  String get suggestedLevel;

  /// No description provided for @suggestedLevelMsg.
  ///
  /// In en, this message translates to:
  /// **'Based on your result we suggest: {level}. You can confirm it or change it.'**
  String suggestedLevelMsg(String level);

  /// No description provided for @confirmLevel.
  ///
  /// In en, this message translates to:
  /// **'Confirm level'**
  String get confirmLevel;

  /// No description provided for @changeLevel.
  ///
  /// In en, this message translates to:
  /// **'Change level'**
  String get changeLevel;

  /// No description provided for @manualLevelTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your level'**
  String get manualLevelTitle;

  /// No description provided for @levelA1Desc.
  ///
  /// In en, this message translates to:
  /// **'Basic everyday phrases'**
  String get levelA1Desc;

  /// No description provided for @levelA2Desc.
  ///
  /// In en, this message translates to:
  /// **'Simple routine conversations'**
  String get levelA2Desc;

  /// No description provided for @levelB1Desc.
  ///
  /// In en, this message translates to:
  /// **'Handle most daily situations'**
  String get levelB1Desc;

  /// No description provided for @levelB2Desc.
  ///
  /// In en, this message translates to:
  /// **'Speak and write with confidence'**
  String get levelB2Desc;

  /// No description provided for @levelC1Desc.
  ///
  /// In en, this message translates to:
  /// **'Fluent, flexible and accurate English'**
  String get levelC1Desc;

  /// No description provided for @currentLevel.
  ///
  /// In en, this message translates to:
  /// **'Current level'**
  String get currentLevel;

  /// No description provided for @placementHistory.
  ///
  /// In en, this message translates to:
  /// **'Placement history'**
  String get placementHistory;

  /// No description provided for @retakeTest.
  ///
  /// In en, this message translates to:
  /// **'Retake the placement test'**
  String get retakeTest;

  /// No description provided for @retakeHint.
  ///
  /// In en, this message translates to:
  /// **'Does your level feel easy? Retake the test to move up.'**
  String get retakeHint;

  /// No description provided for @resultLevel.
  ///
  /// In en, this message translates to:
  /// **'Result: {result} → Approved: {approved}'**
  String resultLevel(String result, String approved);

  /// No description provided for @levelUpdated.
  ///
  /// In en, this message translates to:
  /// **'Your level was updated'**
  String get levelUpdated;

  /// No description provided for @dailyGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily study goal'**
  String get dailyGoalTitle;

  /// No description provided for @dailyGoalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How many hours do you want to study every day?'**
  String get dailyGoalSubtitle;

  /// No description provided for @hoursPerDay.
  ///
  /// In en, this message translates to:
  /// **'{value} h / day'**
  String hoursPerDay(String value);

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name} 👋'**
  String homeGreeting(String name);

  /// No description provided for @todayGoal.
  ///
  /// In en, this message translates to:
  /// **'Today\'s goal'**
  String get todayGoal;

  /// No description provided for @doneToday.
  ///
  /// In en, this message translates to:
  /// **'Done: {value}'**
  String doneToday(String value);

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Left: {value}'**
  String remaining(String value);

  /// No description provided for @goalReached.
  ///
  /// In en, this message translates to:
  /// **'Daily goal reached 🎉'**
  String get goalReached;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you want to practice?'**
  String get categoriesTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navGuide.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get navGuide;

  /// No description provided for @navArticles.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get navArticles;

  /// No description provided for @navStats.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get navStats;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @catReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get catReading;

  /// No description provided for @catWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get catWriting;

  /// No description provided for @catListening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get catListening;

  /// No description provided for @catSpeaking.
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get catSpeaking;

  /// No description provided for @catGrammar.
  ///
  /// In en, this message translates to:
  /// **'Grammar'**
  String get catGrammar;

  /// No description provided for @catVocabulary.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary'**
  String get catVocabulary;

  /// No description provided for @sessionDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Session duration'**
  String get sessionDurationTitle;

  /// No description provided for @sessionDurationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How long do you want to practice?'**
  String get sessionDurationSubtitle;

  /// No description provided for @customMinutes.
  ///
  /// In en, this message translates to:
  /// **'Custom (minutes)'**
  String get customMinutes;

  /// No description provided for @startSession.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startSession;

  /// No description provided for @timeRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining {time}'**
  String timeRemaining(String time);

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @endSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get endSession;

  /// No description provided for @sessionEndedTitle.
  ///
  /// In en, this message translates to:
  /// **'Session finished ⏰'**
  String get sessionEndedTitle;

  /// No description provided for @sessionEndedBody.
  ///
  /// In en, this message translates to:
  /// **'You completed your session. Do you want to end it or extend with a new one?'**
  String get sessionEndedBody;

  /// No description provided for @extendSession.
  ///
  /// In en, this message translates to:
  /// **'Extend'**
  String get extendSession;

  /// No description provided for @notifTitle.
  ///
  /// In en, this message translates to:
  /// **'Session finished ⏰'**
  String get notifTitle;

  /// No description provided for @notifBody.
  ///
  /// In en, this message translates to:
  /// **'Great job! Your study session is over.'**
  String get notifBody;

  /// No description provided for @notifChannelName.
  ///
  /// In en, this message translates to:
  /// **'Study sessions'**
  String get notifChannelName;

  /// No description provided for @sessionSaved.
  ///
  /// In en, this message translates to:
  /// **'Session saved: {minutes} min'**
  String sessionSaved(int minutes);

  /// No description provided for @leaveSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave the session?'**
  String get leaveSessionTitle;

  /// No description provided for @leaveSessionBody.
  ///
  /// In en, this message translates to:
  /// **'The time you studied so far will be saved.'**
  String get leaveSessionBody;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// No description provided for @readingTexts.
  ///
  /// In en, this message translates to:
  /// **'Reading texts'**
  String get readingTexts;

  /// No description provided for @readingHistory.
  ///
  /// In en, this message translates to:
  /// **'Reading history'**
  String get readingHistory;

  /// No description provided for @newWords.
  ///
  /// In en, this message translates to:
  /// **'New words'**
  String get newWords;

  /// No description provided for @addWord.
  ///
  /// In en, this message translates to:
  /// **'Add word'**
  String get addWord;

  /// No description provided for @editWord.
  ///
  /// In en, this message translates to:
  /// **'Edit word'**
  String get editWord;

  /// No description provided for @word.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get word;

  /// No description provided for @meaning.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get meaning;

  /// No description provided for @shortDescription.
  ///
  /// In en, this message translates to:
  /// **'Short description (example or note)'**
  String get shortDescription;

  /// No description provided for @noWordsYet.
  ///
  /// In en, this message translates to:
  /// **'No words recorded yet'**
  String get noWordsYet;

  /// No description provided for @tapWordHint.
  ///
  /// In en, this message translates to:
  /// **'Tip: long-press a word in the text to add it.'**
  String get tapWordHint;

  /// No description provided for @readingKindStory.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get readingKindStory;

  /// No description provided for @readingKindArticle.
  ///
  /// In en, this message translates to:
  /// **'Article'**
  String get readingKindArticle;

  /// No description provided for @wordsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} words'**
  String wordsCount(int count);

  /// No description provided for @listeningOptionA.
  ///
  /// In en, this message translates to:
  /// **'Watch an in-app video'**
  String get listeningOptionA;

  /// No description provided for @listeningOptionADesc.
  ///
  /// In en, this message translates to:
  /// **'Videos chosen for your level'**
  String get listeningOptionADesc;

  /// No description provided for @listeningOptionB.
  ///
  /// In en, this message translates to:
  /// **'Log an external video'**
  String get listeningOptionB;

  /// No description provided for @listeningOptionBDesc.
  ///
  /// In en, this message translates to:
  /// **'Record a video you watched outside the app'**
  String get listeningOptionBDesc;

  /// No description provided for @listeningHistory.
  ///
  /// In en, this message translates to:
  /// **'Listening history'**
  String get listeningHistory;

  /// No description provided for @videoTitle.
  ///
  /// In en, this message translates to:
  /// **'Video title'**
  String get videoTitle;

  /// No description provided for @channelOrSource.
  ///
  /// In en, this message translates to:
  /// **'Channel / source'**
  String get channelOrSource;

  /// No description provided for @linkOptional.
  ///
  /// In en, this message translates to:
  /// **'Link (optional)'**
  String get linkOptional;

  /// No description provided for @watchDurationMinutes.
  ///
  /// In en, this message translates to:
  /// **'Watched duration (minutes)'**
  String get watchDurationMinutes;

  /// No description provided for @inAppVideo.
  ///
  /// In en, this message translates to:
  /// **'In-app video'**
  String get inAppVideo;

  /// No description provided for @externalVideo.
  ///
  /// In en, this message translates to:
  /// **'External video'**
  String get externalVideo;

  /// No description provided for @listenTimeHint.
  ///
  /// In en, this message translates to:
  /// **'Listening time is counted only while the video is playing.'**
  String get listenTimeHint;

  /// No description provided for @noVideosForLevel.
  ///
  /// In en, this message translates to:
  /// **'No videos for your level ({level}) yet.'**
  String noVideosForLevel(String level);

  /// No description provided for @openVideoOnYoutube.
  ///
  /// In en, this message translates to:
  /// **'Open video on YouTube'**
  String get openVideoOnYoutube;

  /// No description provided for @listeningAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get listeningAll;

  /// No description provided for @accentAmerican.
  ///
  /// In en, this message translates to:
  /// **'American channel'**
  String get accentAmerican;

  /// No description provided for @accentBritish.
  ///
  /// In en, this message translates to:
  /// **'British channel'**
  String get accentBritish;

  /// No description provided for @openPlaylistOnYoutube.
  ///
  /// In en, this message translates to:
  /// **'Open the full playlist on YouTube'**
  String get openPlaylistOnYoutube;

  /// No description provided for @playlistVideosCount.
  ///
  /// In en, this message translates to:
  /// **'{count} videos'**
  String playlistVideosCount(int count);

  /// No description provided for @externalPlayerHint.
  ///
  /// In en, this message translates to:
  /// **'The in-app player is not supported on this device. The video opens in YouTube and the timer starts — pause it when you stop watching.'**
  String get externalPlayerHint;

  /// No description provided for @writingTopics.
  ///
  /// In en, this message translates to:
  /// **'Writing topics'**
  String get writingTopics;

  /// No description provided for @writingHistory.
  ///
  /// In en, this message translates to:
  /// **'Writing history'**
  String get writingHistory;

  /// No description provided for @writeYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Write your answer here...'**
  String get writeYourAnswer;

  /// No description provided for @templates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get templates;

  /// No description provided for @hideTemplates.
  ///
  /// In en, this message translates to:
  /// **'Hide templates'**
  String get hideTemplates;

  /// No description provided for @showTemplates.
  ///
  /// In en, this message translates to:
  /// **'Show templates'**
  String get showTemplates;

  /// No description provided for @challengeTitle.
  ///
  /// In en, this message translates to:
  /// **'\"Use the template\" challenge'**
  String get challengeTitle;

  /// No description provided for @challengeBody.
  ///
  /// In en, this message translates to:
  /// **'Try to use {count} templates in your answer today!'**
  String challengeBody(int count);

  /// No description provided for @acceptChallenge.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptChallenge;

  /// No description provided for @submitAnswer.
  ///
  /// In en, this message translates to:
  /// **'Submit for correction'**
  String get submitAnswer;

  /// No description provided for @correcting.
  ///
  /// In en, this message translates to:
  /// **'Correcting...'**
  String get correcting;

  /// No description provided for @correctionResult.
  ///
  /// In en, this message translates to:
  /// **'Correction result'**
  String get correctionResult;

  /// No description provided for @errorsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} errors'**
  String errorsCount(int count);

  /// No description provided for @spelling.
  ///
  /// In en, this message translates to:
  /// **'Spelling'**
  String get spelling;

  /// No description provided for @grammar.
  ///
  /// In en, this message translates to:
  /// **'Grammar'**
  String get grammar;

  /// No description provided for @style.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get style;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @templatesUsed.
  ///
  /// In en, this message translates to:
  /// **'Templates used: {used} / {target}'**
  String templatesUsed(int used, int target);

  /// No description provided for @pendingCorrection.
  ///
  /// In en, this message translates to:
  /// **'No connection. Your answer was saved and will be corrected automatically when you are back online.'**
  String get pendingCorrection;

  /// No description provided for @noErrors.
  ///
  /// In en, this message translates to:
  /// **'No errors found 👏'**
  String get noErrors;

  /// No description provided for @suggestion.
  ///
  /// In en, this message translates to:
  /// **'Suggestion'**
  String get suggestion;

  /// No description provided for @statusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get statusDraft;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for correction'**
  String get statusPending;

  /// No description provided for @statusCorrected.
  ///
  /// In en, this message translates to:
  /// **'Corrected'**
  String get statusCorrected;

  /// No description provided for @writeSomethingFirst.
  ///
  /// In en, this message translates to:
  /// **'Write your answer first'**
  String get writeSomethingFirst;

  /// No description provided for @speakingTopics.
  ///
  /// In en, this message translates to:
  /// **'Speaking topics'**
  String get speakingTopics;

  /// No description provided for @startRecording.
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get startRecording;

  /// No description provided for @stopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopRecording;

  /// No description provided for @helpPhrases.
  ///
  /// In en, this message translates to:
  /// **'Helpful phrases to respond'**
  String get helpPhrases;

  /// No description provided for @myRecordings.
  ///
  /// In en, this message translates to:
  /// **'My recordings'**
  String get myRecordings;

  /// No description provided for @micPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is required to record.'**
  String get micPermissionDenied;

  /// No description provided for @recordingSaved.
  ///
  /// In en, this message translates to:
  /// **'Recording saved'**
  String get recordingSaved;

  /// No description provided for @selfAssessHint.
  ///
  /// In en, this message translates to:
  /// **'Listen to your recording and evaluate yourself.'**
  String get selfAssessHint;

  /// No description provided for @recording.
  ///
  /// In en, this message translates to:
  /// **'Recording...'**
  String get recording;

  /// No description provided for @lessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get lessons;

  /// No description provided for @startExercises.
  ///
  /// In en, this message translates to:
  /// **'Start exercises'**
  String get startExercises;

  /// No description provided for @check.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get check;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct! ✅'**
  String get correctAnswer;

  /// No description provided for @wrongAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer: {answer}'**
  String wrongAnswer(String answer);

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get resultTitle;

  /// No description provided for @resultScore.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total} correct'**
  String resultScore(int correct, int total);

  /// No description provided for @noExercises.
  ///
  /// In en, this message translates to:
  /// **'This lesson has no exercises yet'**
  String get noExercises;

  /// No description provided for @flashcards.
  ///
  /// In en, this message translates to:
  /// **'Flashcards'**
  String get flashcards;

  /// No description provided for @myWords.
  ///
  /// In en, this message translates to:
  /// **'My words'**
  String get myWords;

  /// No description provided for @levelWordList.
  ///
  /// In en, this message translates to:
  /// **'Word list'**
  String get levelWordList;

  /// No description provided for @levelWordsHeader.
  ///
  /// In en, this message translates to:
  /// **'Oxford {level} words · {count}'**
  String levelWordsHeader(String level, int count);

  /// No description provided for @wordDefinition.
  ///
  /// In en, this message translates to:
  /// **'Definition'**
  String get wordDefinition;

  /// No description provided for @wordCollocations.
  ///
  /// In en, this message translates to:
  /// **'Collocations'**
  String get wordCollocations;

  /// No description provided for @wordExample.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get wordExample;

  /// No description provided for @addToMyWords.
  ///
  /// In en, this message translates to:
  /// **'Add to My words'**
  String get addToMyWords;

  /// No description provided for @addedToMyWords.
  ///
  /// In en, this message translates to:
  /// **'Added to My words'**
  String get addedToMyWords;

  /// No description provided for @alreadyInMyWords.
  ///
  /// In en, this message translates to:
  /// **'Already in My words'**
  String get alreadyInMyWords;

  /// No description provided for @tapToFlip.
  ///
  /// In en, this message translates to:
  /// **'Tap to flip'**
  String get tapToFlip;

  /// No description provided for @iKnewIt.
  ///
  /// In en, this message translates to:
  /// **'I knew it'**
  String get iKnewIt;

  /// No description provided for @reviewAgain.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get reviewAgain;

  /// No description provided for @typeAnswer.
  ///
  /// In en, this message translates to:
  /// **'Type your answer'**
  String get typeAnswer;

  /// No description provided for @tapWordsToBuild.
  ///
  /// In en, this message translates to:
  /// **'Tap the words in the right order'**
  String get tapWordsToBuild;

  /// No description provided for @playAudio.
  ///
  /// In en, this message translates to:
  /// **'Play pronunciation'**
  String get playAudio;

  /// No description provided for @stageLocked.
  ///
  /// In en, this message translates to:
  /// **'Finish the previous stage first'**
  String get stageLocked;

  /// No description provided for @markComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get markComplete;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @moveToA1.
  ///
  /// In en, this message translates to:
  /// **'Move to A1'**
  String get moveToA1;

  /// No description provided for @guideTitle.
  ///
  /// In en, this message translates to:
  /// **'Learning guide'**
  String get guideTitle;

  /// No description provided for @allFilter.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allFilter;

  /// No description provided for @guideTips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get guideTips;

  /// No description provided for @guideMethods.
  ///
  /// In en, this message translates to:
  /// **'Learning methods'**
  String get guideMethods;

  /// No description provided for @articlesTitle.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get articlesTitle;

  /// No description provided for @myLevelOnly.
  ///
  /// In en, this message translates to:
  /// **'My level only'**
  String get myLevelOnly;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @totalThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Total this week: {value}'**
  String totalThisWeek(String value);

  /// No description provided for @byCategory.
  ///
  /// In en, this message translates to:
  /// **'By category (this week)'**
  String get byCategory;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get themeSystem;

  /// No description provided for @editDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get editDailyGoal;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'All your data (logs, answers, recordings) will be permanently deleted. Continue?'**
  String get deleteAccountConfirm;

  /// No description provided for @adminTitle.
  ///
  /// In en, this message translates to:
  /// **'Content management'**
  String get adminTitle;

  /// No description provided for @adminStats.
  ///
  /// In en, this message translates to:
  /// **'Usage statistics'**
  String get adminStats;

  /// No description provided for @seedDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Test data'**
  String get seedDataTitle;

  /// No description provided for @seedDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds sample content for every level (texts, videos, topics, templates, lessons & exercises, tips and articles) to the database for testing the app.'**
  String get seedDataSubtitle;

  /// No description provided for @seedDataAdd.
  ///
  /// In en, this message translates to:
  /// **'Add data'**
  String get seedDataAdd;

  /// No description provided for @seedDataDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete data'**
  String get seedDataDelete;

  /// No description provided for @seedDataAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {count} test items'**
  String seedDataAdded(int count);

  /// No description provided for @seedDataDeleted.
  ///
  /// In en, this message translates to:
  /// **'Test data deleted'**
  String get seedDataDeleted;

  /// No description provided for @seedDataDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Only the test content will be deleted; content you added yourself is not affected. Continue?'**
  String get seedDataDeleteConfirm;

  /// No description provided for @totalUsers.
  ///
  /// In en, this message translates to:
  /// **'Total users'**
  String get totalUsers;

  /// No description provided for @sessionsByCategory.
  ///
  /// In en, this message translates to:
  /// **'Study sessions by category'**
  String get sessionsByCategory;

  /// No description provided for @adminReadingTexts.
  ///
  /// In en, this message translates to:
  /// **'Reading texts'**
  String get adminReadingTexts;

  /// No description provided for @adminVideos.
  ///
  /// In en, this message translates to:
  /// **'Listening videos'**
  String get adminVideos;

  /// No description provided for @adminTopics.
  ///
  /// In en, this message translates to:
  /// **'Writing & speaking topics'**
  String get adminTopics;

  /// No description provided for @adminTemplates.
  ///
  /// In en, this message translates to:
  /// **'General templates'**
  String get adminTemplates;

  /// No description provided for @adminLessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons (Grammar, Vocabulary…)'**
  String get adminLessons;

  /// No description provided for @adminExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get adminExercises;

  /// No description provided for @adminGuideTips.
  ///
  /// In en, this message translates to:
  /// **'Guide tips'**
  String get adminGuideTips;

  /// No description provided for @adminArticles.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get adminArticles;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get fieldRequired;

  /// No description provided for @uploadAudio.
  ///
  /// In en, this message translates to:
  /// **'Upload audio file'**
  String get uploadAudio;

  /// No description provided for @audioUploaded.
  ///
  /// In en, this message translates to:
  /// **'Audio uploaded'**
  String get audioUploaded;

  /// No description provided for @invalidYoutube.
  ///
  /// In en, this message translates to:
  /// **'Invalid YouTube link'**
  String get invalidYoutube;

  /// No description provided for @published.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get published;

  /// No description provided for @draft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get draft;

  /// No description provided for @newItem.
  ///
  /// In en, this message translates to:
  /// **'New item'**
  String get newItem;

  /// No description provided for @filterByLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get filterByLevel;

  /// No description provided for @any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get fieldTitle;

  /// No description provided for @fieldBody.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get fieldBody;

  /// No description provided for @fieldLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get fieldLevel;

  /// No description provided for @fieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get fieldCategory;

  /// No description provided for @fieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get fieldDescription;

  /// No description provided for @fieldYoutubeUrl.
  ///
  /// In en, this message translates to:
  /// **'YouTube link'**
  String get fieldYoutubeUrl;

  /// No description provided for @fieldQuestionType.
  ///
  /// In en, this message translates to:
  /// **'Question type'**
  String get fieldQuestionType;

  /// No description provided for @fieldTopicText.
  ///
  /// In en, this message translates to:
  /// **'Topic / question'**
  String get fieldTopicText;

  /// No description provided for @fieldTemplateText.
  ///
  /// In en, this message translates to:
  /// **'Template text'**
  String get fieldTemplateText;

  /// No description provided for @fieldStarters.
  ///
  /// In en, this message translates to:
  /// **'Sentence starters / helper phrases (one per line)'**
  String get fieldStarters;

  /// No description provided for @fieldContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get fieldContent;

  /// No description provided for @fieldAudio.
  ///
  /// In en, this message translates to:
  /// **'Pronunciation audio'**
  String get fieldAudio;

  /// No description provided for @fieldType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get fieldType;

  /// No description provided for @fieldQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get fieldQuestion;

  /// No description provided for @fieldOptions.
  ///
  /// In en, this message translates to:
  /// **'Options / words / collocations (one per line)'**
  String get fieldOptions;

  /// No description provided for @fieldAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get fieldAnswer;

  /// No description provided for @fieldPartOfSpeech.
  ///
  /// In en, this message translates to:
  /// **'Part of speech (flashcard)'**
  String get fieldPartOfSpeech;

  /// No description provided for @fieldDefinition.
  ///
  /// In en, this message translates to:
  /// **'English definition (flashcard)'**
  String get fieldDefinition;

  /// No description provided for @fieldExample.
  ///
  /// In en, this message translates to:
  /// **'Example sentence (flashcard)'**
  String get fieldExample;

  /// No description provided for @tapToReveal.
  ///
  /// In en, this message translates to:
  /// **'Tap to show the meaning'**
  String get tapToReveal;

  /// No description provided for @fieldStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get fieldStatus;

  /// No description provided for @fieldOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get fieldOrder;

  /// No description provided for @fieldTipCategory.
  ///
  /// In en, this message translates to:
  /// **'Classification'**
  String get fieldTipCategory;

  /// No description provided for @fieldLesson.
  ///
  /// In en, this message translates to:
  /// **'Lesson'**
  String get fieldLesson;

  /// No description provided for @kindWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get kindWriting;

  /// No description provided for @kindSpeaking.
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get kindSpeaking;

  /// No description provided for @qtOpinion.
  ///
  /// In en, this message translates to:
  /// **'Opinion'**
  String get qtOpinion;

  /// No description provided for @qtDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get qtDescription;

  /// No description provided for @qtComparison.
  ///
  /// In en, this message translates to:
  /// **'Comparison'**
  String get qtComparison;

  /// No description provided for @qtChoice.
  ///
  /// In en, this message translates to:
  /// **'Choice'**
  String get qtChoice;

  /// No description provided for @qtNarrative.
  ///
  /// In en, this message translates to:
  /// **'Narrative'**
  String get qtNarrative;

  /// No description provided for @qtGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get qtGeneral;

  /// No description provided for @exMultipleChoice.
  ///
  /// In en, this message translates to:
  /// **'Multiple choice'**
  String get exMultipleChoice;

  /// No description provided for @exFillBlank.
  ///
  /// In en, this message translates to:
  /// **'Fill in the blank'**
  String get exFillBlank;

  /// No description provided for @exReorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder the sentence'**
  String get exReorder;

  /// No description provided for @exFlashcard.
  ///
  /// In en, this message translates to:
  /// **'Flashcard'**
  String get exFlashcard;

  /// No description provided for @howToLearnButton.
  ///
  /// In en, this message translates to:
  /// **'How do I learn?'**
  String get howToLearnButton;

  /// No description provided for @howToLearnTitle.
  ///
  /// In en, this message translates to:
  /// **'How to learn'**
  String get howToLearnTitle;

  /// No description provided for @howToLearnGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it, let\'s start'**
  String get howToLearnGotIt;

  /// No description provided for @howToLearnFullGuide.
  ///
  /// In en, this message translates to:
  /// **'View the full guide'**
  String get howToLearnFullGuide;

  /// No description provided for @htlListeningTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get htlListeningTitle;

  /// No description provided for @htlListeningIntro.
  ///
  /// In en, this message translates to:
  /// **'The most important skill and the first one: through it we get to know sounds, letters, pronunciation, words and how sentences are built. We repeat the difficult words we hear, and even the familiar ones, because this improves speaking. Effective listening has four steps:'**
  String get htlListeningIntro;

  /// No description provided for @htlListeningStep1.
  ///
  /// In en, this message translates to:
  /// **'Listen without subtitles to get the general idea.'**
  String get htlListeningStep1;

  /// No description provided for @htlListeningStep2.
  ///
  /// In en, this message translates to:
  /// **'Listen with English subtitles, pick out the words you don\'t understand and write each new word down with its meaning and a sentence.'**
  String get htlListeningStep2;

  /// No description provided for @htlListeningStep3.
  ///
  /// In en, this message translates to:
  /// **'If needed, listen with Arabic subtitles.'**
  String get htlListeningStep3;

  /// No description provided for @htlListeningStep4.
  ///
  /// In en, this message translates to:
  /// **'Listen one last time without subtitles, just like the first time.'**
  String get htlListeningStep4;

  /// No description provided for @htlListeningOutro1.
  ///
  /// In en, this message translates to:
  /// **'With repetition, understanding grows no matter how fast the speaker is.'**
  String get htlListeningOutro1;

  /// No description provided for @htlListeningOutro2.
  ///
  /// In en, this message translates to:
  /// **'Move up gradually: start with content made for learners with a transcript, then do intensive listening to a very short clip repeated several times (3 to 4 times a week), and extensive listening to long content just for enjoyment. You can lower the speed to 0.75 at first, and learn connected speech such as \"Whaddya do\".'**
  String get htlListeningOutro2;

  /// No description provided for @htlReadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get htlReadingTitle;

  /// No description provided for @htlReadingStep1.
  ///
  /// In en, this message translates to:
  /// **'Read the text without translating and without stopping, to get the general idea.'**
  String get htlReadingStep1;

  /// No description provided for @htlReadingStep2.
  ///
  /// In en, this message translates to:
  /// **'Read again, pick out the words you don\'t understand and write each new word down with a sentence.'**
  String get htlReadingStep2;

  /// No description provided for @htlReadingStep3.
  ///
  /// In en, this message translates to:
  /// **'If needed, translate the text into Arabic.'**
  String get htlReadingStep3;

  /// No description provided for @htlReadingStep4.
  ///
  /// In en, this message translates to:
  /// **'Read one last time like the first, and you will understand more because you now know what the words mean.'**
  String get htlReadingStep4;

  /// No description provided for @htlReadingOutro.
  ///
  /// In en, this message translates to:
  /// **'Start with texts that suit your level, then move gradually to harder ones. Don\'t translate every word: guess the meaning from the context first, and only look up words that repeat or are essential.'**
  String get htlReadingOutro;

  /// No description provided for @htlSpeakingTitle.
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get htlSpeakingTitle;

  /// No description provided for @htlSpeakingBody.
  ///
  /// In en, this message translates to:
  /// **'Learners need to listen more, vary their speaking topics every day and try to imitate what they hear; this builds up sentences and expressions and makes replies come naturally. Thinking in English, daily repetition and trying to talk to people every day improve communication and response speed. Use the words you learn when you speak.'**
  String get htlSpeakingBody;

  /// No description provided for @htlWritingTitle.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get htlWritingTitle;

  /// No description provided for @htlWritingBody.
  ///
  /// In en, this message translates to:
  /// **'Use the words you learn in your writing. Write every day, even short sentences. Start simple, then write about your day or a topic you like, and review your mistakes and correct them.'**
  String get htlWritingBody;

  /// No description provided for @htlVocabGrammarTitle.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary & grammar'**
  String get htlVocabGrammarTitle;

  /// No description provided for @htlVocabGrammarBody.
  ///
  /// In en, this message translates to:
  /// **'Learn a word inside a sentence, not on its own: write down its meaning and a sentence of your own, then review it with spaced repetition. As for grammar, learn one rule at a time, then apply it in sentences from your own life instead of memorising it in theory. What matters is that the rule serves your speaking and writing.'**
  String get htlVocabGrammarBody;

  /// No description provided for @grammarRules.
  ///
  /// In en, this message translates to:
  /// **'Rules for your level'**
  String get grammarRules;

  /// No description provided for @grammarWhatIsIt.
  ///
  /// In en, this message translates to:
  /// **'What is the rule?'**
  String get grammarWhatIsIt;

  /// No description provided for @grammarWhen.
  ///
  /// In en, this message translates to:
  /// **'When do we use it?'**
  String get grammarWhen;

  /// No description provided for @grammarHow.
  ///
  /// In en, this message translates to:
  /// **'How do we form it?'**
  String get grammarHow;

  /// No description provided for @grammarNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get grammarNotes;

  /// No description provided for @grammarExamples.
  ///
  /// In en, this message translates to:
  /// **'Examples'**
  String get grammarExamples;

  /// No description provided for @grammarWarning.
  ///
  /// In en, this message translates to:
  /// **'Watch out'**
  String get grammarWarning;

  /// No description provided for @grammarPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get grammarPractice;

  /// No description provided for @grammarWritingSpace.
  ///
  /// In en, this message translates to:
  /// **'Writing space'**
  String get grammarWritingSpace;

  /// No description provided for @grammarWritingHint.
  ///
  /// In en, this message translates to:
  /// **'Write your sentences here using this rule…'**
  String get grammarWritingHint;

  /// No description provided for @grammarWritingSaved.
  ///
  /// In en, this message translates to:
  /// **'Your writing is saved automatically on this device'**
  String get grammarWritingSaved;

  /// No description provided for @grammarExtraLessons.
  ///
  /// In en, this message translates to:
  /// **'Extra lessons'**
  String get grammarExtraLessons;

  /// No description provided for @grammarRuleOf.
  ///
  /// In en, this message translates to:
  /// **'Rule {number} of {total}'**
  String grammarRuleOf(int number, int total);

  /// No description provided for @loadingTooLong.
  ///
  /// In en, this message translates to:
  /// **'This is taking longer than usual.'**
  String get loadingTooLong;

  /// No description provided for @checkConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get checkConnection;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get contactSupport;

  /// No description provided for @openInYoutube.
  ///
  /// In en, this message translates to:
  /// **'Open on YouTube'**
  String get openInYoutube;

  /// No description provided for @sentenceStarters.
  ///
  /// In en, this message translates to:
  /// **'Sentence starters'**
  String get sentenceStarters;

  /// No description provided for @startersTab.
  ///
  /// In en, this message translates to:
  /// **'Starters'**
  String get startersTab;

  /// No description provided for @starterTemplates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get starterTemplates;

  /// No description provided for @startersModels.
  ///
  /// In en, this message translates to:
  /// **'Model answers'**
  String get startersModels;

  /// No description provided for @startersHowToUse.
  ///
  /// In en, this message translates to:
  /// **'How to use'**
  String get startersHowToUse;

  /// No description provided for @startersSearch.
  ///
  /// In en, this message translates to:
  /// **'Search a starter or topic'**
  String get startersSearch;

  /// No description provided for @startersLevelSummary.
  ///
  /// In en, this message translates to:
  /// **'{topics} topics · {count} starters'**
  String startersLevelSummary(int topics, int count);

  /// No description provided for @startersUsedCount.
  ///
  /// In en, this message translates to:
  /// **'Used {used} of {total} ✓'**
  String startersUsedCount(int used, int total);

  /// No description provided for @starterTemplatesIntro.
  ///
  /// In en, this message translates to:
  /// **'10 ready templates that chain starters into one structure for speaking and writing. Each step suggests starters by level. Speaking templates work for writing too, and vice versa.'**
  String get starterTemplatesIntro;

  /// No description provided for @startersModelsIntro.
  ///
  /// In en, this message translates to:
  /// **'Read the model aloud, then write one like it with your own ideas. Coloured words are sentence starters; try to use at least 5 in a text on another topic.'**
  String get startersModelsIntro;

  /// No description provided for @startersHowSpeaking.
  ///
  /// In en, this message translates to:
  /// **'Using them when speaking (10–15 minutes a day)'**
  String get startersHowSpeaking;

  /// No description provided for @startersHowWriting.
  ///
  /// In en, this message translates to:
  /// **'Using them when writing'**
  String get startersHowWriting;

  /// No description provided for @startersAnswerMap.
  ///
  /// In en, this message translates to:
  /// **'Short answer map'**
  String get startersAnswerMap;

  /// No description provided for @startersParagraphMap.
  ///
  /// In en, this message translates to:
  /// **'Paragraph map'**
  String get startersParagraphMap;

  /// No description provided for @startersTips.
  ///
  /// In en, this message translates to:
  /// **'Practice tips'**
  String get startersTips;

  /// No description provided for @startersChecklist.
  ///
  /// In en, this message translates to:
  /// **'Quick checklist'**
  String get startersChecklist;

  /// No description provided for @startersRememberTitle.
  ///
  /// In en, this message translates to:
  /// **'Remember'**
  String get startersRememberTitle;

  /// No description provided for @startersWhenToUse.
  ///
  /// In en, this message translates to:
  /// **'When to use it?'**
  String get startersWhenToUse;

  /// No description provided for @startersHowToApply.
  ///
  /// In en, this message translates to:
  /// **'How to apply it?'**
  String get startersHowToApply;

  /// No description provided for @startersMeaning.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get startersMeaning;

  /// No description provided for @startersAllForLevel.
  ///
  /// In en, this message translates to:
  /// **'All sentence starters'**
  String get startersAllForLevel;

  /// No description provided for @startersChooseTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your helper sentences'**
  String get startersChooseTitle;

  /// No description provided for @startersChooseHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the categories that fit your topic, then two sentences from each.'**
  String get startersChooseHint;

  /// No description provided for @startersChosen.
  ///
  /// In en, this message translates to:
  /// **'My helper sentences'**
  String get startersChosen;

  /// No description provided for @startersChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose sentences'**
  String get startersChoose;

  /// No description provided for @startersEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get startersEdit;

  /// No description provided for @startersDone.
  ///
  /// In en, this message translates to:
  /// **'Done ({count})'**
  String startersDone(int count);

  /// No description provided for @startersTapToInsert.
  ///
  /// In en, this message translates to:
  /// **'Tap a sentence to insert it into your text.'**
  String get startersTapToInsert;

  /// No description provided for @startersMarkUsedHint.
  ///
  /// In en, this message translates to:
  /// **'After listening, tap the sentences you used to mark them ✓.'**
  String get startersMarkUsedHint;

  /// No description provided for @practiceSteps.
  ///
  /// In en, this message translates to:
  /// **'How to practise'**
  String get practiceSteps;

  /// No description provided for @flashcardsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No flashcards yet. Add words to \"My words\" from the word list, reading or listening and they will show up here.'**
  String get flashcardsEmpty;

  /// No description provided for @flashcardsDone.
  ///
  /// In en, this message translates to:
  /// **'Well done! You know all {count} words.'**
  String flashcardsDone(int count);

  /// No description provided for @flashcardsRestart.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get flashcardsRestart;

  /// No description provided for @flashcardsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} words in your cards'**
  String flashcardsCount(int count);

  /// No description provided for @flashcardsIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose how long to study, then flip each card to check the meaning, definition and example.'**
  String get flashcardsIntro;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
