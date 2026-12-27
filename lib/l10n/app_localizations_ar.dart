// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'تعلّم الإنجليزية';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get add => 'إضافة';

  @override
  String get confirm => 'تأكيد';

  @override
  String get close => 'إغلاق';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get search => 'بحث...';

  @override
  String get next => 'التالي';

  @override
  String get skip => 'تخطي';

  @override
  String get done => 'تم';

  @override
  String get submit => 'إرسال';

  @override
  String get errorGeneric => 'حدث خطأ ما، حاول مرة أخرى.';

  @override
  String get emptyList => 'لا يوجد محتوى بعد';

  @override
  String get deleteConfirm => 'هل أنت متأكد من الحذف؟';

  @override
  String minutesShort(int count) {
    return '$count د';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hoursس $minutesد';
  }

  @override
  String get loginSubtitle => 'تعلّم الإنجليزية خطوة بخطوة، وبحسب مستواك.';

  @override
  String get signInWithGoogle => 'تسجيل الدخول بحساب Google';

  @override
  String get signInWithApple => 'تسجيل الدخول باستخدام Apple';

  @override
  String get signInFailed => 'تعذر تسجيل الدخول، حاول مرة أخرى.';

  @override
  String get levelSetupTitle => 'حدد مستواك';

  @override
  String get levelSetupSubtitle =>
      'اختر الطريقة التي تناسبك لتحديد مستواك في الإنجليزية.';

  @override
  String get takePlacementTest => 'إجراء اختبار تحديد المستوى (EF SET)';

  @override
  String get takePlacementTestDesc =>
      'اختبار مجاني وفق إطار CEFR يقيس القراءة والاستماع، وتظهر نتيجته فورًا.';

  @override
  String get chooseManually => 'اختيار مستواي يدويًا';

  @override
  String get chooseManuallyDesc => 'اختر المستوى المناسب لك من A1 إلى C1.';

  @override
  String get placementTestTitle => 'اختبار تحديد المستوى';

  @override
  String get placementTestInstructions =>
      'اضغط \"ابدأ الاختبار\" لفتح موقع efset.org في المتصفح. وبعد الانتهاء ارجع إلى التطبيق واختر المستوى (CEFR) الذي حصلت عليه.';

  @override
  String get startTest => 'ابدأ الاختبار';

  @override
  String get testResultQuestion => 'ما المستوى الذي حصلت عليه؟';

  @override
  String get belowA1 => 'دون A1';

  @override
  String get suggestedLevel => 'المستوى المقترح';

  @override
  String suggestedLevelMsg(String level) {
    return 'بناءً على نتيجتك نقترح لك: $level. يمكنك تأكيده أو تعديله.';
  }

  @override
  String get confirmLevel => 'تأكيد المستوى';

  @override
  String get changeLevel => 'تغيير المستوى';

  @override
  String get manualLevelTitle => 'اختر مستواك';

  @override
  String get levelA1Desc => 'عبارات يومية أساسية';

  @override
  String get levelA2Desc => 'محادثات بسيطة ومألوفة';

  @override
  String get levelB1Desc => 'التعامل مع أغلب المواقف اليومية';

  @override
  String get levelB2Desc => 'التحدث والكتابة بثقة';

  @override
  String get levelC1Desc => 'إنجليزية طليقة ودقيقة';

  @override
  String get currentLevel => 'المستوى الحالي';

  @override
  String get placementHistory => 'سجل الاختبارات';

  @override
  String get retakeTest => 'إعادة اختبار تحديد المستوى';

  @override
  String get retakeHint =>
      'صار مستواك سهلًا؟ أعد الاختبار لتنتقل إلى مستوى أعلى.';

  @override
  String resultLevel(String result, String approved) {
    return 'النتيجة: $result ← المعتمد: $approved';
  }

  @override
  String get levelUpdated => 'تم تحديث مستواك';

  @override
  String get dailyGoalTitle => 'هدف التعلّم اليومي';

  @override
  String get dailyGoalSubtitle => 'كم ساعة تريد أن تتعلّم يوميًا؟';

  @override
  String hoursPerDay(String value) {
    return '$value ساعة / يوميًا';
  }

  @override
  String homeGreeting(String name) {
    return 'مرحبًا $name 👋';
  }

  @override
  String get todayGoal => 'هدف اليوم';

  @override
  String doneToday(String value) {
    return 'المنجز: $value';
  }

  @override
  String remaining(String value) {
    return 'المتبقي: $value';
  }

  @override
  String get goalReached => 'حققت هدف اليوم 🎉';

  @override
  String get categoriesTitle => 'ماذا تريد أن تتدرب عليه؟';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navGuide => 'الدليل';

  @override
  String get navArticles => 'المقالات';

  @override
  String get navStats => 'الإحصائيات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get catReading => 'القراءة';

  @override
  String get catWriting => 'الكتابة';

  @override
  String get catListening => 'الاستماع';

  @override
  String get catSpeaking => 'التحدث';

  @override
  String get catGrammar => 'القواعد';

  @override
  String get catVocabulary => 'المفردات';

  @override
  String get sessionDurationTitle => 'مدة الجلسة';

  @override
  String get sessionDurationSubtitle => 'كم دقيقة تريد أن تتدرب؟';

  @override
  String get customMinutes => 'مدة مخصصة (بالدقائق)';

  @override
  String get startSession => 'ابدأ';

  @override
  String timeRemaining(String time) {
    return 'المتبقي $time';
  }

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get resume => 'استئناف';

  @override
  String get endSession => 'إنهاء الجلسة';

  @override
  String get sessionEndedTitle => 'انتهت الجلسة ⏰';

  @override
  String get sessionEndedBody =>
      'أكملت مدة جلستك. هل تريد إنهاءها أم تمديدها بجلسة جديدة؟';

  @override
  String get extendSession => 'تمديد';

  @override
  String get notifTitle => 'انتهت الجلسة ⏰';

  @override
  String get notifBody => 'أحسنت! انتهت مدة جلسة التعلّم.';

  @override
  String get notifChannelName => 'جلسات التعلّم';

  @override
  String sessionSaved(int minutes) {
    return 'تم حفظ الجلسة: $minutes دقيقة';
  }

  @override
  String get leaveSessionTitle => 'الخروج من الجلسة؟';

  @override
  String get leaveSessionBody => 'سيُحفظ الوقت الذي تعلّمته حتى الآن.';

  @override
  String get leave => 'خروج';

  @override
  String get readingTexts => 'نصوص القراءة';

  @override
  String get readingHistory => 'سجل القراءة';

  @override
  String get newWords => 'الكلمات الجديدة';

  @override
  String get addWord => 'إضافة كلمة';

  @override
  String get editWord => 'تعديل الكلمة';

  @override
  String get word => 'الكلمة';

  @override
  String get meaning => 'المعنى';

  @override
  String get shortDescription => 'وصف قصير (جملة مثال أو ملاحظة)';

  @override
  String get noWordsYet => 'لم تسجل كلمات بعد';

  @override
  String get tapWordHint => 'تلميح: اضغط مطولًا على كلمة في النص لإضافتها.';

  @override
  String get readingKindStory => 'قصة';

  @override
  String get readingKindArticle => 'مقال';

  @override
  String wordsCount(int count) {
    return '$count كلمة';
  }

  @override
  String get listeningOptionA => 'مشاهدة فيديو من التطبيق';

  @override
  String get listeningOptionADesc => 'فيديوهات مختارة لمستواك';

  @override
  String get listeningOptionB => 'تسجيل فيديو خارجي';

  @override
  String get listeningOptionBDesc => 'سجّل فيديو شاهدته خارج التطبيق';

  @override
  String get listeningHistory => 'سجل الاستماع';

  @override
  String get videoTitle => 'عنوان الفيديو';

  @override
  String get channelOrSource => 'القناة / المصدر';

  @override
  String get linkOptional => 'الرابط (اختياري)';

  @override
  String get watchDurationMinutes => 'مدة المشاهدة (بالدقائق)';

  @override
  String get inAppVideo => 'فيديو التطبيق';

  @override
  String get externalVideo => 'فيديو خارجي';

  @override
  String get listenTimeHint => 'يُحتسب وقت الاستماع أثناء تشغيل الفيديو فقط.';

  @override
  String noVideosForLevel(String level) {
    return 'لا توجد فيديوهات لمستواك ($level) بعد.';
  }

  @override
  String get openVideoOnYoutube => 'فتح الفيديو في يوتيوب';

  @override
  String get listeningAll => 'الكل';

  @override
  String get accentAmerican => 'القناة الأمريكية';

  @override
  String get accentBritish => 'القناة البريطانية';

  @override
  String get openPlaylistOnYoutube => 'فتح قائمة التشغيل كاملة في يوتيوب';

  @override
  String playlistVideosCount(int count) {
    return '$count فيديو';
  }

  @override
  String get externalPlayerHint =>
      'المشغّل داخل التطبيق غير مدعوم على هذا الجهاز. سيُفتح الفيديو في يوتيوب ويبدأ المؤقت — أوقفه مؤقتًا عند توقفك عن المشاهدة.';

  @override
  String get writingTopics => 'مواضيع الكتابة';

  @override
  String get writingHistory => 'سجل الكتابة';

  @override
  String get writeYourAnswer => 'اكتب إجابتك هنا...';

  @override
  String get templates => 'القوالب';

  @override
  String get hideTemplates => 'إخفاء القوالب';

  @override
  String get showTemplates => 'إظهار القوالب';

  @override
  String get challengeTitle => 'تحدي «استخدم القالب»';

  @override
  String challengeBody(int count) {
    return 'حاول تستخدم $count قوالب في إجابتك اليوم!';
  }

  @override
  String get acceptChallenge => 'قبول';

  @override
  String get submitAnswer => 'إرسال للتصحيح';

  @override
  String get correcting => 'جارٍ التصحيح...';

  @override
  String get correctionResult => 'نتيجة التصحيح';

  @override
  String errorsCount(int count) {
    return '$count أخطاء';
  }

  @override
  String get spelling => 'إملائي';

  @override
  String get grammar => 'نحوي';

  @override
  String get style => 'أسلوبي';

  @override
  String get score => 'الدرجة';

  @override
  String templatesUsed(int used, int target) {
    return 'القوالب المستخدمة: $used من $target';
  }

  @override
  String get pendingCorrection =>
      'لا يوجد اتصال. حُفظت إجابتك وسيُعاد تصحيحها تلقائيًا عند عودة الاتصال.';

  @override
  String get noErrors => 'لا توجد أخطاء 👏';

  @override
  String get suggestion => 'الاقتراح';

  @override
  String get statusDraft => 'مسودة';

  @override
  String get statusPending => 'بانتظار التصحيح';

  @override
  String get statusCorrected => 'مصححة';

  @override
  String get writeSomethingFirst => 'اكتب إجابتك أولًا';

  @override
  String get speakingTopics => 'مواضيع التحدث';

  @override
  String get startRecording => 'ابدأ التسجيل';

  @override
  String get stopRecording => 'إيقاف';

  @override
  String get helpPhrases => 'عبارات مساعدة للرد';

  @override
  String get myRecordings => 'تسجيلاتي';

  @override
  String get micPermissionDenied => 'يلزم إذن الميكروفون للتسجيل.';

  @override
  String get recordingSaved => 'تم حفظ التسجيل';

  @override
  String get selfAssessHint => 'استمع إلى تسجيلك وقيّم نفسك.';

  @override
  String get recording => 'جارٍ التسجيل...';

  @override
  String get lessons => 'الدروس';

  @override
  String get startExercises => 'ابدأ التمارين';

  @override
  String get check => 'تحقق';

  @override
  String get correctAnswer => 'إجابة صحيحة ✅';

  @override
  String wrongAnswer(String answer) {
    return 'الإجابة الصحيحة: $answer';
  }

  @override
  String get resultTitle => 'النتيجة';

  @override
  String resultScore(int correct, int total) {
    return '$correct من $total صحيحة';
  }

  @override
  String get noExercises => 'لا توجد تمارين لهذا الدرس بعد';

  @override
  String get flashcards => 'البطاقات';

  @override
  String get myWords => 'كلماتي';

  @override
  String get levelWordList => 'قائمة الكلمات';

  @override
  String levelWordsHeader(String level, int count) {
    return 'كلمات أكسفورد لمستوى $level · $count';
  }

  @override
  String get wordDefinition => 'التعريف';

  @override
  String get wordCollocations => 'المتلازمات اللفظية';

  @override
  String get wordExample => 'مثال';

  @override
  String get addToMyWords => 'أضف إلى كلماتي';

  @override
  String get addedToMyWords => 'تمت الإضافة إلى كلماتي';

  @override
  String get alreadyInMyWords => 'موجودة في كلماتي';

  @override
  String get tapToFlip => 'اضغط للقلب';

  @override
  String get iKnewIt => 'عرفتها';

  @override
  String get reviewAgain => 'مرة أخرى';

  @override
  String get typeAnswer => 'اكتب إجابتك';

  @override
  String get tapWordsToBuild => 'اضغط على الكلمات بالترتيب الصحيح';

  @override
  String get playAudio => 'تشغيل النطق';

  @override
  String get stageLocked => 'أنهِ المرحلة السابقة أولًا';

  @override
  String get markComplete => 'تحديد كمكتمل';

  @override
  String get completed => 'مكتمل';

  @override
  String get moveToA1 => 'الانتقال إلى A1';

  @override
  String get guideTitle => 'الدليل التعليمي';

  @override
  String get allFilter => 'الكل';

  @override
  String get guideTips => 'نصائح';

  @override
  String get guideMethods => 'طرق التعلم';

  @override
  String get articlesTitle => 'المقالات';

  @override
  String get myLevelOnly => 'مستواي فقط';

  @override
  String get statsTitle => 'الإحصائيات';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String totalThisWeek(String value) {
    return 'مجموع الأسبوع: $value';
  }

  @override
  String get byCategory => 'حسب الفئة (هذا الأسبوع)';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get appearance => 'المظهر';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'حسب الجهاز';

  @override
  String get editDailyGoal => 'الهدف اليومي';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountConfirm =>
      'ستُحذف كل بياناتك (السجلات والإجابات والتسجيلات) نهائيًا. هل تريد المتابعة؟';

  @override
  String get adminTitle => 'إدارة المحتوى';

  @override
  String get adminStats => 'إحصائيات الاستخدام';

  @override
  String get seedDataTitle => 'بيانات تجريبية';

  @override
  String get seedDataSubtitle =>
      'يضيف محتوى تجريبيًا لكل المستويات (نصوص، فيديوهات، مواضيع، قوالب، دروس وتمارين، نصائح ومقالات) إلى قاعدة البيانات لاختبار التطبيق.';

  @override
  String get seedDataAdd => 'إضافة البيانات';

  @override
  String get seedDataDelete => 'حذف البيانات';

  @override
  String seedDataAdded(int count) {
    return 'تمت إضافة $count عنصرًا تجريبيًا';
  }

  @override
  String get seedDataDeleted => 'تم حذف البيانات التجريبية';

  @override
  String get seedDataDeleteConfirm =>
      'سيتم حذف المحتوى التجريبي فقط، ولن يتأثر المحتوى الذي أضفته بنفسك. هل تريد المتابعة؟';

  @override
  String get totalUsers => 'عدد المستخدمين';

  @override
  String get sessionsByCategory => 'جلسات التعلّم حسب الفئة';

  @override
  String get adminReadingTexts => 'نصوص القراءة';

  @override
  String get adminVideos => 'فيديوهات الاستماع';

  @override
  String get adminTopics => 'مواضيع الكتابة والتحدث';

  @override
  String get adminTemplates => 'القوالب العامة';

  @override
  String get adminLessons => 'الدروس (القواعد، المفردات…)';

  @override
  String get adminExercises => 'التمارين';

  @override
  String get adminGuideTips => 'نصائح الدليل';

  @override
  String get adminArticles => 'المقالات';

  @override
  String get fieldRequired => 'مطلوب';

  @override
  String get uploadAudio => 'رفع ملف صوتي';

  @override
  String get audioUploaded => 'تم رفع الملف الصوتي';

  @override
  String get invalidYoutube => 'رابط يوتيوب غير صالح';

  @override
  String get published => 'منشور';

  @override
  String get draft => 'مسودة';

  @override
  String get newItem => 'عنصر جديد';

  @override
  String get filterByLevel => 'المستوى';

  @override
  String get any => 'الكل';

  @override
  String get fieldTitle => 'العنوان';

  @override
  String get fieldBody => 'النص';

  @override
  String get fieldLevel => 'المستوى';

  @override
  String get fieldCategory => 'الفئة';

  @override
  String get fieldDescription => 'الوصف';

  @override
  String get fieldYoutubeUrl => 'رابط يوتيوب';

  @override
  String get fieldQuestionType => 'نوع السؤال';

  @override
  String get fieldTopicText => 'الموضوع / السؤال';

  @override
  String get fieldTemplateText => 'نص القالب';

  @override
  String get fieldStarters =>
      'بادئات الجمل / العبارات المساعدة (كل عبارة في سطر)';

  @override
  String get fieldContent => 'المحتوى';

  @override
  String get fieldAudio => 'ملف النطق';

  @override
  String get fieldType => 'النوع';

  @override
  String get fieldQuestion => 'السؤال';

  @override
  String get fieldOptions => 'الخيارات / الكلمات / التعبيرات (كل عنصر في سطر)';

  @override
  String get fieldAnswer => 'الإجابة';

  @override
  String get fieldPartOfSpeech => 'نوع الكلمة (للبطاقة)';

  @override
  String get fieldDefinition => 'التعريف بالإنجليزي (للبطاقة)';

  @override
  String get fieldExample => 'جملة مثال (للبطاقة)';

  @override
  String get tapToReveal => 'اضغط لعرض المعنى';

  @override
  String get fieldStatus => 'الحالة';

  @override
  String get fieldOrder => 'الترتيب';

  @override
  String get fieldTipCategory => 'التصنيف';

  @override
  String get fieldLesson => 'الدرس';

  @override
  String get kindWriting => 'كتابة';

  @override
  String get kindSpeaking => 'تحدث';

  @override
  String get qtOpinion => 'رأي';

  @override
  String get qtDescription => 'وصف';

  @override
  String get qtComparison => 'مقارنة';

  @override
  String get qtChoice => 'اختيار';

  @override
  String get qtNarrative => 'سرد';

  @override
  String get qtGeneral => 'عام';

  @override
  String get exMultipleChoice => 'اختيار من متعدد';

  @override
  String get exFillBlank => 'ملء الفراغ';

  @override
  String get exReorder => 'ترتيب الجملة';

  @override
  String get exFlashcard => 'بطاقة';

  @override
  String get howToLearnButton => 'كيف أتعلم؟';

  @override
  String get howToLearnTitle => 'كيف أتعلم؟';

  @override
  String get howToLearnGotIt => 'فهمت، لنبدأ';

  @override
  String get howToLearnFullGuide => 'عرض الدليل كاملًا';

  @override
  String get htlListeningTitle => 'الاستماع';

  @override
  String get htlListeningIntro =>
      'أهم مهارة وأولها، فمنها نتعرف على الأصوات والحروف والنطق والكلمات وتكوين الجمل. نكرر الكلمات الصعبة التي نسمعها، وحتى المعروفة، فهذا يطوّر التحدث. وللاستماع الفعّال أربع خطوات:';

  @override
  String get htlListeningStep1 => 'الاستماع بدون ترجمة لمحاولة الفهم العام.';

  @override
  String get htlListeningStep2 =>
      'الاستماع مع ترجمة إنجليزية، وتحديد الكلمات غير المفهومة وكتابتها مع معناها وجملة لكل كلمة جديدة.';

  @override
  String get htlListeningStep3 => 'عند الحاجة، الاستماع مع ترجمة عربية.';

  @override
  String get htlListeningStep4 =>
      'الاستماع مرة أخيرة كالمرة الأولى بدون ترجمة.';

  @override
  String get htlListeningOutro1 =>
      'مع التكرار يزيد الفهم مهما كان الشخص سريعا.';

  @override
  String get htlListeningOutro2 =>
      'ونتدرج في المستوى: نبدأ بمحتوى موجه للمتعلمين مع النص المكتوب، ثم الاستماع المكثف لمقطع قصير جدا يُكرر عدة مرات (3 إلى 4 مرات أسبوعيا)، والموسّع لمحتوى طويل بقصد الاستمتاع. ويمكن خفض السرعة إلى 0.75 في البداية، وتعلّم الكلام المتصل مثل Whaddya do.';

  @override
  String get htlReadingTitle => 'القراءة';

  @override
  String get htlReadingStep1 =>
      'قراءة النص بدون ترجمة ودون توقف لمحاولة الفهم العام.';

  @override
  String get htlReadingStep2 =>
      'القراءة مع تحديد الكلمات غير المفهومة وكتابتها مع جملة لكل كلمة جديدة.';

  @override
  String get htlReadingStep3 => 'عند الحاجة، ترجمة النص إلى العربية.';

  @override
  String get htlReadingStep4 =>
      'القراءة مرة أخيرة كالأولى، فيكون الفهم أعلى لأننا عرفنا معاني الكلمات.';

  @override
  String get htlReadingOutro =>
      'ونبدأ بنصوص تناسب المستوى ثم ننتقل تدريجيا إلى الأصعب. ولا نترجم كل كلمة: نخمّن المعنى من السياق أولا، ونبحث فقط عن الكلمة المتكررة أو الأساسية.';

  @override
  String get htlSpeakingTitle => 'التحدث';

  @override
  String get htlSpeakingBody =>
      'يحتاج المتعلم إلى سماع أكثر والتنويع اليومي في مواضيع الحديث، ومحاولة تقليد ما يسمعه، فهذا يزيد الجمل والمصطلحات ويطوّر الرد بشكل طبيعي. والتفكير بالإنجليزية والتكرار اليومي ومحاولة التحدث مع الناس كل يوم تحسّن التواصل وسرعة الاستجابة. ونستخدم في الحديث الكلمات التي نتعلمها.';

  @override
  String get htlWritingTitle => 'الكتابة';

  @override
  String get htlWritingBody =>
      'نستخدم في الكتابة الكلمات التي نتعلمها. نكتب يوميا ولو جملا قصيرة، ونبدأ ببساطة ثم نكتب عن اليوم أو موضوع نحبه، ونراجع أخطاءنا ونصححها.';

  @override
  String get htlVocabGrammarTitle => 'المفردات والقواعد';

  @override
  String get htlVocabGrammarBody =>
      'نتعلم الكلمة داخل جملة وليس وحدها، ونكتب معناها وجملة من عندنا، ثم نراجعها بالتكرار المتباعد. أما القواعد فنتعلم قاعدة واحدة في كل مرة، ثم نطبقها في جمل من حياتنا بدل حفظها نظريا، والمهم أن تخدم القاعدة التحدث والكتابة.';

  @override
  String get grammarRules => 'قواعد المستوى';

  @override
  String get grammarWhatIsIt => 'ما هي القاعدة؟';

  @override
  String get grammarWhen => 'متى نستخدمها؟';

  @override
  String get grammarHow => 'كيف نكوّنها؟';

  @override
  String get grammarNotes => 'ملاحظات';

  @override
  String get grammarExamples => 'أمثلة';

  @override
  String get grammarWarning => 'تنبيه';

  @override
  String get grammarPractice => 'للتدريب';

  @override
  String get grammarWritingSpace => 'مساحة الكتابة';

  @override
  String get grammarWritingHint => 'اكتب جملك هنا باستخدام القاعدة…';

  @override
  String get grammarWritingSaved => 'تُحفظ كتابتك تلقائيًا على جهازك';

  @override
  String get grammarExtraLessons => 'دروس إضافية';

  @override
  String grammarRuleOf(int number, int total) {
    return 'القاعدة $number من $total';
  }

  @override
  String get loadingTooLong => 'التحميل يستغرق وقتًا أطول من المعتاد.';

  @override
  String get checkConnection => 'تحقّق من اتصالك بالإنترنت ثم أعد المحاولة.';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get contactSupport => 'تواصل مع الدعم';

  @override
  String get openInYoutube => 'فتح في يوتيوب';

  @override
  String get sentenceStarters => 'جمل البداية';

  @override
  String get startersTab => 'الجمل';

  @override
  String get starterTemplates => 'القوالب';

  @override
  String get startersModels => 'نماذج جاهزة';

  @override
  String get startersHowToUse => 'طريقة الاستخدام';

  @override
  String get startersSearch => 'ابحث عن جملة أو موضوع';

  @override
  String startersLevelSummary(int topics, int count) {
    return '$topics موضوعا · $count جملة';
  }

  @override
  String startersUsedCount(int used, int total) {
    return 'استخدمت $used من $total ✓';
  }

  @override
  String get starterTemplatesIntro =>
      '10 قوالب جاهزة تجمع جمل البداية في هيكل واحد للتحدث والكتابة. بجانب كل خطوة جمل مقترحة بحسب المستوى. قوالب التحدث تصلح للكتابة أيضا، وبالعكس.';

  @override
  String get startersModelsIntro =>
      'اقرأ النموذج بصوت عالٍ، ثم أعد كتابة مثله بأفكارك أنت. الكلمات الملونة هي جمل البداية؛ حاول أن تستخدم 5 جمل على الأقل في نص عن موضوع آخر.';

  @override
  String get startersHowSpeaking =>
      'كيف تستخدمها أثناء التحدث (10 إلى 15 دقيقة يوميا)';

  @override
  String get startersHowWriting => 'كيف تستخدمها أثناء الكتابة';

  @override
  String get startersAnswerMap => 'خريطة الإجابة القصيرة';

  @override
  String get startersParagraphMap => 'خريطة الفقرة';

  @override
  String get startersTips => 'نصائح أثناء التدريب';

  @override
  String get startersChecklist => 'قائمة مراجعة سريعة';

  @override
  String get startersRememberTitle => 'تذكر';

  @override
  String get startersWhenToUse => 'متى تستخدمه؟';

  @override
  String get startersHowToApply => 'كيف تطبقه؟';

  @override
  String get startersMeaning => 'المعنى';

  @override
  String get startersAllForLevel => 'كل جمل البداية';

  @override
  String get startersChooseTitle => 'اختر جملك المساعدة';

  @override
  String get startersChooseHint =>
      'اختر التصنيفات المناسبة لموضوعك، ثم جملتين من كل تصنيف.';

  @override
  String get startersChosen => 'جملي المساعدة';

  @override
  String get startersChoose => 'اختر الجمل';

  @override
  String get startersEdit => 'تعديل';

  @override
  String startersDone(int count) {
    return 'تم ($count)';
  }

  @override
  String get startersTapToInsert => 'اضغط على الجملة لإدراجها في نصك.';

  @override
  String get startersMarkUsedHint =>
      'بعد الاستماع، اضغط على الجمل التي استخدمتها لتضع عليها ✓.';

  @override
  String get practiceSteps => 'كيف تتدرب؟';

  @override
  String get flashcardsEmpty =>
      'لا توجد بطاقات بعد. أضف كلمات إلى \"كلماتي\" من قائمة الكلمات أو القراءة أو الاستماع وستظهر هنا.';

  @override
  String flashcardsDone(int count) {
    return 'أحسنت! عرفت كل الكلمات ($count).';
  }

  @override
  String get flashcardsRestart => 'ابدأ من جديد';

  @override
  String flashcardsCount(int count) {
    return '$count كلمة في بطاقاتك';
  }

  @override
  String get flashcardsIntro =>
      'اختر مدة المذاكرة، ثم اقلب كل بطاقة لترى المعنى والتعريف والمثال.';
}
