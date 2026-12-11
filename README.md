# Learn English – تطبيق تعلّم الإنجليزية

تطبيق Flutter واحد للمتعلم والـ Admin، مبني على وثيقة المتطلبات
[`learn_e/وثيقة متطلبات النظام (SRS).md`](learn_e/) ومخطط المكونات
[`learn_e/diagram/component.drawio`](learn_e/diagram/component.drawio).

## التقنيات

| الجزء | المكتبة |
| --- | --- |
| واجهة Material | `material_ui` (الحزمة المستقلة الجديدة بدل `flutter/material`) |
| إدارة الحالة | `flutter_riverpod` 3 |
| التنقل | `go_router` 18 (`StatefulShellRoute` لشريط التنقل السفلي) |
| Firebase | `firebase_core` / `firebase_auth` / `cloud_firestore` / `firebase_storage` / `cloud_functions` |
| تسجيل الدخول | `google_sign_in` 7 |
| الإشعارات | `flutter_local_notifications` + `timezone` + `flutter_timezone` |
| الصوت | `record` (تسجيل) + `just_audio` (تشغيل) |
| الفيديو | `youtube_player_iframe` |
| أخرى | `url_launcher`، `http`، `connectivity_plus`، `shared_preferences`، `file_picker` |

## هيكلة المشروع (Feature-first)

كل feature يحتوي على `domain` (النماذج) و`data` (المستودعات/المزوّدات)
و`presentation` (الشاشات والودجت)، و`application` عند الحاجة لمنطق تحكم.

```
lib/
├── main.dart / app.dart / firebase_options.dart
├── l10n/                    # ARB عربي/إنجليزي (NFR-3)
├── core/
│   ├── constants/ enums/ theme/ utils/ widgets/ l10n/
│   ├── data/                # DataRepository (Firestore/Storage + offline)
│   ├── router/              # go_router + حارس الدور/الإعداد الأولي
│   └── services/            # NotificationService, AudioService, Connectivity
└── features/
    ├── auth/                # AuthManager: Google، الجلسة، الدور، حذف الحساب
    ├── level/               # LevelManager: EF SET / يدوي + السجل
    ├── onboarding/          # الهدف اليومي
    ├── study_timer/         # StudyTimer: مدة الجلسة، المؤقت، إشعار الانتهاء
    ├── progress/            # ProgressStatistics: المنجز/المتبقي، الأسبوع
    ├── home/                # UserPage: الرئيسية + شريط التنقل
    ├── reading/ listening/ writing/ speaking/ grammar/ vocabulary/
    ├── lessons/             # الدروس والتمارين (مشتركة)
    ├── beginner/            # المستوى المبتدئ (حروف ← أرقام ← كلمات)
    ├── templates/           # TemplateBank: المواضيع والقوالب
    ├── writing_correction/  # WritingCorrection: LanguageTool
    ├── guide_articles/      # GuideArticlesViewer
    ├── settings/
    └── admin/               # Admin Module / ContentManager (CRUD عام)
functions/                   # Cloud Function: checkText (وكيل LanguageTool)
firestore.rules / storage.rules / firestore.indexes.json / firebase.json
```

## خطوات التشغيل

1. **إنشاء مشروع Firebase** وتفعيل: Authentication (مزود Google) و Cloud Firestore — يكفيان للعمل على خطة Spark المجانية.
   Storage و Functions اختياريتان (تتطلبان خطة Blaze): تسجيلات التحدث تُحفظ محلياً على الجهاز، ويمكن تجاوز Functions بجعل
   `AppConstants.useCorrectionCloudFunction = false`. بدون Storage يتعطل فقط رفع ملفات الصوت من لوحة الأدمن،
   وانشر حينها `firebase deploy --only firestore` فقط.
2. **ربط التطبيق** (يولّد `lib/firebase_options.dart` الحقيقي ويستبدل الملف المؤقت):
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
3. **Android – Google Sign-In:** أضف بصمة SHA-1 و SHA-256 لمفتاح التوقيع في إعدادات Firebase، ثم نزّل `google-services.json` من جديد.
4. **iOS – Google Sign-In:** أضف إلى `ios/Runner/Info.plist` المفتاح `GIDClientID` (قيمة `CLIENT_ID`) ونوع URL بقيمة `REVERSED_CLIENT_ID`، والقيمتان من `GoogleService-Info.plist`.
5. **نشر القواعد والدالة:**
   ```bash
   cd functions && npm install && cd ..
   firebase deploy --only firestore,storage,functions
   ```
   اختياري: لاستخدام LanguageTool Premium أو خادم خاص أنشئ `functions/.env`:
   ```
   LANGUAGETOOL_USERNAME=...
   LANGUAGETOOL_API_KEY=...
   # LANGUAGETOOL_URL=https://my-server/v2/check
   ```
   لتجاوز Cloud Functions والاتصال بـ LanguageTool مباشرة غيّر
   `AppConstants.useCorrectionCloudFunction` إلى `false`.
6. **تعيين Admin:** بعد أول تسجيل دخول للحساب، غيّر الحقل `role` في
   `users/{uid}` إلى `admin` من Firebase Console (قواعد الأمان تمنع المستخدم من ترقية نفسه).
7. شغّل التطبيق: `flutter run`

## نموذج البيانات في Firestore

| المسار | المحتوى |
| --- | --- |
| `users/{uid}` | الاسم، البريد، `role`، `currentLevel`، `dailyGoalHours` |
| `users/{uid}/placementResults` | سجل نتائج تحديد المستوى |
| `users/{uid}/studySessions` | جلسات المذاكرة (مؤقت / يدوي) |
| `users/{uid}/dailyProgress/{yyyy-MM-dd}` | ثواني اليوم والهدف وتوزيع الفئات |
| `users/{uid}/readingLogs` · `listeningLogs` · `vocab` | السجلات والكلمات الجديدة |
| `users/{uid}/writingAnswers` · `templateUsage` · `speakingRecordings` · `lessonProgress` | الإجابات والتسجيلات والتقدم |
| `readingTexts` · `listeningVideos` · `topics` · `templates` · `lessons` · `exercises` · `guideTips` · `articles` | محتوى يديره الـ Admin |

## ملاحظات على المتطلبات

- **المؤقت** يحسب الوقت من الطوابع الزمنية، فيبقى دقيقًا والتطبيق في الخلفية، ويُجدول إشعار الانتهاء في النظام عند بدء الجلسة أو استئنافها. في فيديو الاستماع لا يعمل المؤقت إلا أثناء التشغيل (FR-6.5).
- **درجة الكتابة** مؤقتة: `100 − (عدد الأخطاء ÷ عدد الكلمات × 100)` إلى أن يعتمد العميل طريقة الحساب (SRS §8.2).
- **العمل دون اتصال:** التخزين المؤقت في Firestore مفعّل. الإجابات التي لم تُصحح تبقى بحالة `pending`، ويُعاد تصحيحها تلقائيًا عند عودة الاتصال.
- **FR-3.9** (الإيقاف التلقائي عند عدم التفاعل) لم يُنفَّذ، لأنه يتعارض مع وصول الإشعار في الخلفية (FR-3.6.2).
