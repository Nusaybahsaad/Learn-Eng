import '../../../core/enums/level.dart';
import '../domain/grammar_rule.dart';

/// Level C1 – 12 rules: emphasis, clause structure and academic style.
const grammarRulesC1 = <GrammarRule>[
  GrammarRule(
    id: 'grammar_c1_01',
    level: Level.c1,
    number: 1,
    title: 'القلب',
    titleEn: 'Inversion',
    whatIsIt:
        'تقديم الفعل المساعد على الفاعل بعد كلمة نفي أو تحديد، للتأكيد وللأسلوب '
        'الرسمي.',
    when: [
      'بعد Never, Rarely, Seldom, Hardly, No sooner, Little, Not only.',
      'في الكتابة الرسمية والخطابة.',
      'بعد Only + ظرف.',
    ],
    how: [
      'Never have I seen ... (not: Never I have seen)',
      'No sooner had I ... than ...',
      'Hardly had I ... when ...',
      'Not only does she ..., but she also ...',
      'Only then did I understand.',
    ],
    notes: ['إذا لم يوجد فعل مساعد نستعمل do / does / did.'],
    examples: [
      (en: 'Never have I seen such a view.', ar: 'لم أر منظرا كهذا قط.'),
      (
        en: 'No sooner had he left than it rained.',
        ar: 'ما إن غادر حتى أمطرت.',
      ),
      (
        en: 'Not only does she sing, but she also writes.',
        ar: 'إنها لا تغني فحسب بل تؤلف أيضا.',
      ),
      (
        en: 'Only then did I understand the problem.',
        ar: 'عندها فقط فهمت المشكلة.',
      ),
    ],
    warning:
        'بعد أداة القلب نستخدم ترتيب السؤال لا ترتيب الخبر، ولا نكرر النفي.',
    practice:
        'حوّل 6 جمل عادية إلى جمل بالقلب باستخدام Never وRarely وNot only '
        'وOnly then.',
  ),
  GrammarRule(
    id: 'grammar_c1_02',
    level: Level.c1,
    number: 2,
    title: 'التقديم',
    titleEn: 'Fronting',
    whatIsIt: 'نقل عنصر من آخر الجملة إلى أولها لإبرازه أو لربطه بما قبله.',
    when: [
      'لتأكيد عنصر معين.',
      'لربط الجملة بالفكرة السابقة.',
      'في الوصف الأدبي.',
    ],
    how: [
      'object fronting: That book I have read twice.',
      'adverbial fronting: On the table lay a letter.',
      'complement fronting: Brilliant was her answer.',
    ],
    notes: ['بعض أنواع التقديم تتبعها إعادة ترتيب الفعل والفاعل.'],
    examples: [
      (en: 'That book I have read twice.', ar: 'ذلك الكتاب قرأته مرتين.'),
      (
        en: 'On the table lay an old letter.',
        ar: 'على الطاولة كانت رسالة قديمة.',
      ),
      (en: 'His courage I will never forget.', ar: 'شجاعته لن أنساها أبدا.'),
      (en: 'Into the room came a stranger.', ar: 'إلى الغرفة دخل غريب.'),
    ],
    warning:
        'لا تكثر منه في نص واحد، فهو أسلوب تأكيد وليس ترتيبا عاديا للجملة.',
    practice: 'أعد كتابة 5 جمل بتقديم المفعول أو شبه الجملة.',
  ),
  GrammarRule(
    id: 'grammar_c1_03',
    level: Level.c1,
    number: 3,
    title: 'الحذف',
    titleEn: 'Ellipsis',
    whatIsIt:
        'حذف كلمات مفهومة من السياق لتفادي التكرار، وهو شائع في الحديث '
        'والكتابة المتقدمة.',
    when: [
      'بعد and, but, or عند تكرار الفاعل أو الفعل.',
      'في الإجابات القصيرة.',
      'بعد to المفردة.',
    ],
    how: [
      'She can sing and (she can) dance.',
      "I wanted to go but I couldn't (go).",
      'Would you like to come? I would love to.',
    ],
    notes: ['لا نحذف إلا ما يستطيع القارئ استرجاعه بوضوح.'],
    examples: [
      (en: 'She can sing and dance.', ar: 'تستطيع الغناء والرقص.'),
      (
        en: "I wanted to help but couldn't.",
        ar: 'أردت المساعدة لكني لم أستطع.',
      ),
      (en: 'I would love to.', ar: 'يسعدني ذلك.'),
      (
        en: 'Some arrived early, others late.',
        ar: 'بعضهم وصل مبكرا وآخرون متأخرين.',
      ),
    ],
    warning: 'الحذف المبالغ فيه يجعل الجملة غامضة، فاحذف ما يفهم بلا لبس فقط.',
    practice: 'اختصر 6 جمل مكررة بالحذف، واكتب 3 إجابات قصيرة.',
  ),
  GrammarRule(
    id: 'grammar_c1_04',
    level: Level.c1,
    number: 4,
    title: 'الاستبدال',
    titleEn: 'Substitution',
    whatIsIt:
        'استبدال كلمة أو جملة بكلمة قصيرة مثل one, ones, do, so, not, such.',
    when: [
      'one / ones بدل اسم معدود.',
      'do / does / did بدل فعل.',
      'so / not بدل جملة كاملة.',
    ],
    how: [
      'I need a pen. Do you have one?',
      'He works harder than I do.',
      'Will it rain? I think so. / I hope not.',
    ],
    notes: ['so تحل محل جملة مثبتة، وnot محل جملة منفية.'],
    examples: [
      (en: 'I need a pen. Do you have one?', ar: 'أحتاج قلما، هل لديك واحد؟'),
      (en: 'She speaks faster than I do.', ar: 'تتحدث أسرع مني.'),
      (en: 'Is he coming? I think so.', ar: 'هل سيأتي؟ أظن ذلك.'),
      (en: 'I hope not.', ar: 'أرجو ألا يحدث ذلك.'),
    ],
    warning: 'لا نستخدم one مع الأسماء غير المعدودة: water, advice, money.',
    practice: 'اكتب 6 جمل تستبدل فيها الاسم أو الفعل أو الجملة.',
  ),
  GrammarRule(
    id: 'grammar_c1_05',
    level: Level.c1,
    number: 5,
    title: 'جمل الوصل المعقدة',
    titleEn: 'Complex Relative Clauses',
    whatIsIt:
        'جمل وصل تستخدم حرف جر قبل ضمير الوصل، أو whose، أو تعبيرات الكمية، '
        'وهي علامة الأسلوب الرسمي.',
    when: [
      'في التقارير والكتابة الأكاديمية.',
      'عند ذكر الملكية بـ whose.',
      'مع both of whom, all of which, some of whom.',
    ],
    how: [
      'preposition + which / whom: the issue to which I referred',
      'whose + noun: the author whose book won',
      'quantifier + of + which / whom: many of which, two of whom',
      'which referring to a whole clause',
    ],
    notes: ['وضع حرف الجر في البداية أكثر رسمية من وضعه في النهاية.'],
    examples: [
      (
        en: 'The issue to which I referred is complex.',
        ar: 'القضية التي أشرت إليها معقدة.',
      ),
      (
        en: 'The author whose book won is here.',
        ar: 'المؤلف الذي فاز كتابه موجود هنا.',
      ),
      (
        en: 'He has three sisters, two of whom are doctors.',
        ar: 'لديه ثلاث شقيقات، اثنتان منهن طبيبتان.',
      ),
      (
        en: 'She arrived late, which annoyed everyone.',
        ar: 'وصلت متأخرة، وهو ما أزعج الجميع.',
      ),
    ],
    warning: 'لا نستخدم that بعد حرف جر: نقول in which لا in that.',
    practice: 'اكتب 6 جمل وصل رسمية بحروف جر وwhose وتعبيرات كمية.',
  ),
  GrammarRule(
    id: 'grammar_c1_06',
    level: Level.c1,
    number: 6,
    title: 'الجمل الاسمية',
    titleEn: 'Noun Clauses',
    whatIsIt: 'جملة كاملة تؤدي دور الاسم، فتكون فاعلا أو مفعولا أو خبرا.',
    when: [
      'بعد أفعال مثل know, think, believe, say.',
      'كفاعل في بداية الجملة.',
      'بعد حروف الجر مع what / whether.',
    ],
    how: [
      'that + clause: I know that he is right.',
      'wh- + clause: What he said surprised me.',
      'whether / if + clause: I wonder whether it is true.',
    ],
    notes: ['نستخدم whether لا if بعد حروف الجر وقبل to.'],
    examples: [
      (en: 'What he said surprised everyone.', ar: 'ما قاله فاجأ الجميع.'),
      (en: 'I know that she is honest.', ar: 'أعرف أنها صادقة.'),
      (
        en: 'Whether we go depends on the weather.',
        ar: 'ذهابنا يعتمد على الطقس.',
      ),
      (en: 'The question is who will lead.', ar: 'السؤال هو من سيقود.'),
    ],
    warning:
        'داخل الجملة الاسمية نستخدم ترتيب الخبر لا السؤال: I know where he '
        'lives.',
    practice: 'اكتب 6 جمل تستخدم فيها جملة اسمية فاعلا ومفعولا وخبرا.',
  ),
  GrammarRule(
    id: 'grammar_c1_07',
    level: Level.c1,
    number: 7,
    title: 'الجمل الوصفية',
    titleEn: 'Adjective Clauses',
    whatIsIt: 'جمل تصف اسما، وتكون محددة بلا فواصل أو غير محددة بين فاصلتين.',
    when: [
      'المحددة: معلومة ضرورية لتحديد الاسم.',
      'غير المحددة: معلومة إضافية بين فاصلتين.',
    ],
    how: [
      'defining: The man who called is my boss.',
      'non-defining: My boss, who is kind, called.',
      'ضمائر: who, whom, which, that, whose, where, when',
    ],
    notes: ['لا نستخدم that في الجمل غير المحددة.'],
    examples: [
      (en: 'The book that I bought is great.', ar: 'الكتاب الذي اشتريته رائع.'),
      (
        en: 'My sister, who lives in Cairo, called me.',
        ar: 'أختي التي تسكن في القاهرة اتصلت بي.',
      ),
      (
        en: 'The city where I was born is small.',
        ar: 'المدينة التي ولدت فيها صغيرة.',
      ),
      (
        en: 'Students who study hard succeed.',
        ar: 'الطلاب الذين يجتهدون ينجحون.',
      ),
    ],
    warning:
        'الفواصل تغير المعنى: بلا فواصل تحدد الاسم، ومعها تضيف معلومة فقط.',
    practice: 'اكتب 4 جمل محددة و4 غير محددة، ولاحظ الفرق في المعنى.',
  ),
  GrammarRule(
    id: 'grammar_c1_08',
    level: Level.c1,
    number: 8,
    title: 'الجمل الظرفية',
    titleEn: 'Adverb Clauses',
    whatIsIt:
        'جمل تبين الزمن أو السبب أو الشرط أو التنازل أو الغرض أو النتيجة.',
    when: [
      'الزمن: when, while, before, after, as soon as.',
      'السبب: because, since, as.',
      'التنازل: although, though, even though, whereas.',
      'الغرض والنتيجة: so that, in order that, so ... that.',
    ],
    how: [
      'Although it rained, we went out.',
      'We left early so that we could arrive on time.',
      'As soon as he arrives, call me.',
      'It was so cold that the lake froze.',
    ],
    notes: ['إذا بدأت الجملة بالظرفية نضع فاصلة بعدها، وإذا تأخرت فلا فاصلة.'],
    examples: [
      (en: 'Although it rained, we went out.', ar: 'رغم أنها أمطرت خرجنا.'),
      (
        en: 'We left early so that we could avoid traffic.',
        ar: 'غادرنا مبكرا لكي نتفادى الزحام.',
      ),
      (en: 'Since you are here, let us start.', ar: 'بما أنك هنا، فلنبدأ.'),
      (
        en: 'It was so hot that we stayed inside.',
        ar: 'كان الجو حارا لدرجة أننا بقينا بالداخل.',
      ),
    ],
    warning:
        'بعد ظروف الزمن نستخدم المضارع للمستقبل: when he arrives لا when he '
        'will arrive.',
    practice: 'اكتب جملتين لكل نوع: زمن وسبب وتنازل وغرض ونتيجة.',
  ),
  GrammarRule(
    id: 'grammar_c1_09',
    level: Level.c1,
    number: 9,
    title: 'الاسمية',
    titleEn: 'Nominalisation',
    whatIsIt:
        'تحويل الأفعال والصفات إلى أسماء، وهي سمة الكتابة الأكاديمية '
        'والتقارير.',
    when: [
      'في المقالات والتقارير الرسمية.',
      'لتكثيف المعلومة في جملة أقصر.',
      'لتجنب الضمائر الشخصية.',
    ],
    how: [
      'decide → decision | fail → failure | analyse → analysis',
      'grow → growth | able → ability | important → importance',
      'They decided quickly → Their quick decision ...',
    ],
    notes: ['الإفراط في الاسمية يجعل النص ثقيلا، فوازن بينه وبين الأفعال.'],
    examples: [
      (en: 'The decision was made quickly.', ar: 'اتخذ القرار بسرعة.'),
      (en: 'The failure of the plan surprised us.', ar: 'فشل الخطة فاجأنا.'),
      (
        en: 'A careful analysis of the data is needed.',
        ar: 'المطلوب تحليل دقيق للبيانات.',
      ),
      (
        en: 'Economic growth slowed last year.',
        ar: 'تباطأ النمو الاقتصادي العام الماضي.',
      ),
    ],
    warning: 'في الحديث اليومي الأفعال أوضح من الأسماء المشتقة.',
    practice: 'حوّل 8 جمل فعلية إلى جمل اسمية أكاديمية.',
  ),
  GrammarRule(
    id: 'grammar_c1_10',
    level: Level.c1,
    number: 10,
    title: 'التلطيف والتحفظ',
    titleEn: 'Hedging',
    whatIsIt:
        'لغة الحذر التي تخفف من قوة الادعاء، وهي أساسية في الكتابة العلمية.',
    when: [
      'عند عرض نتيجة غير قاطعة.',
      'لتلطيف رأي أو نقد.',
      'في المقالات والأبحاث.',
    ],
    how: [
      'modals: may, might, could',
      'verbs: seem, appear, suggest, tend to',
      'adverbs: possibly, probably, apparently, relatively',
      'phrases: it is likely that, to some extent, in general',
    ],
    notes: ['استعمل تعبيرا واحدا للتلطيف ولا تكدس عدة تعبيرات معا.'],
    examples: [
      (
        en: 'The results suggest that sleep affects memory.',
        ar: 'تشير النتائج إلى أن النوم يؤثر على الذاكرة.',
      ),
      (
        en: 'This may indicate a wider problem.',
        ar: 'قد يشير هذا إلى مشكلة أوسع.',
      ),
      (
        en: 'Students tend to prefer short videos.',
        ar: 'يميل الطلاب إلى تفضيل المقاطع القصيرة.',
      ),
      (
        en: 'It is likely that prices will rise.',
        ar: 'من المرجح أن ترتفع الأسعار.',
      ),
    ],
    warning:
        'لا تجمع أكثر من لطف في جملة واحدة مثل it may possibly perhaps be.',
    practice: 'خفف 6 جمل قاطعة بتعبيرات تلطيف مختلفة.',
  ),
  GrammarRule(
    id: 'grammar_c1_11',
    level: Level.c1,
    number: 11,
    title: 'أدوات الربط المتقدمة',
    titleEn: 'Advanced Linking Devices',
    whatIsIt:
        'روابط تنظم الأفكار وتبين العلاقة بين الجمل والفقرات في النص الرسمي.',
    when: [
      'الإضافة: moreover, furthermore, in addition.',
      'التضاد: however, nevertheless, on the contrary, whereas.',
      'النتيجة: therefore, consequently, as a result, hence.',
      'التمثيل والخلاصة: for instance, in other words, in conclusion.',
    ],
    how: [
      'However, the plan failed. (فاصلة بعد الرابط)',
      'The cost rose; therefore, we stopped.',
      'Although the cost rose, we continued.',
      'despite / in spite of + اسم أو ing',
    ],
    notes: ['however رابط بين جملتين، وalthough أداة ربط داخل الجملة.'],
    examples: [
      (
        en: 'The plan was costly; however, it worked.',
        ar: 'كانت الخطة مكلفة، لكنها نجحت.',
      ),
      (
        en: 'Moreover, the results were consistent.',
        ar: 'علاوة على ذلك كانت النتائج متسقة.',
      ),
      (
        en: 'Consequently, sales increased.',
        ar: 'ونتيجة لذلك ارتفعت المبيعات.',
      ),
      (
        en: 'Despite the rain, the match continued.',
        ar: 'رغم المطر استمرت المباراة.',
      ),
    ],
    warning:
        'بعد despite وin spite of يأتي اسم أو ing، وبعد although تأتي جملة '
        'كاملة.',
    practice:
        'اكتب فقرة من 8 جمل تستعمل فيها روابط الإضافة والتضاد والنتيجة '
        'والخلاصة.',
  ),
  GrammarRule(
    id: 'grammar_c1_12',
    level: Level.c1,
    number: 12,
    title: 'الجمل المشقوقة',
    titleEn: 'Cleft Sentences',
    whatIsIt:
        'تقسيم الجملة إلى جزأين لإبراز عنصر محدد، إما بـ It is ... that أو '
        'What ... is.',
    when: [
      'لتصحيح معلومة أو تأكيدها.',
      'لإبراز الفاعل أو المفعول أو الزمان.',
      'في الكتابة المقنعة والخطابة.',
    ],
    how: [
      'It-cleft: It was Ali who called.',
      'Wh-cleft: What I need is time.',
      'All-cleft: All I want is a break.',
      'The thing / reason / person + that ...',
    ],
    notes: ['العنصر المبرز يوضع مباشرة بعد It is أو قبل is في صيغة What.'],
    examples: [
      (en: 'It was Ali who called, not Omar.', ar: 'علي هو من اتصل، لا عمر.'),
      (en: 'What I need is time.', ar: 'ما أحتاجه هو الوقت.'),
      (en: 'All I want is a quiet room.', ar: 'كل ما أريده غرفة هادئة.'),
      (en: 'It is in June that we travel.', ar: 'في يونيو تحديدا نسافر.'),
    ],
    warning:
        'الفعل بعد What يكون مفردا عادة: What I need is ... لا What I need '
        'are ...',
    practice:
        'حوّل 6 جمل عادية إلى جمل مشقوقة بالصيغتين It وWhat لإبراز عناصر '
        'مختلفة.',
  ),
];
