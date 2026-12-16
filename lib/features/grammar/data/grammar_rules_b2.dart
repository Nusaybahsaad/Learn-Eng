import '../../../core/enums/level.dart';
import '../domain/grammar_rule.dart';

/// Level B2 – 11 rules: perfect tenses, advanced conditionals and reduction.
const grammarRulesB2 = <GrammarRule>[
  GrammarRule(
    id: 'grammar_b2_01',
    level: Level.b2,
    number: 1,
    title: 'الماضي التام',
    titleEn: 'Past Perfect',
    whatIsIt: 'يصف حدثا وقع قبل حدث آخر في الماضي، فنوضح أي الحدثين أقدم.',
    when: [
      'عند سرد قصة والرجوع إلى ما سبق.',
      'مع before, after, by the time, already, just, never.',
      'لتفسير سبب موقف في الماضي.',
    ],
    how: [
      'had + past participle',
      "(-) hadn't + past participle",
      '(?) Had + subject + past participle?',
      'older event: past perfect | newer event: past simple',
    ],
    notes: ['ترتيب الزمن: had done ← then did.'],
    examples: [
      (
        en: 'When I arrived, the film had started.',
        ar: 'عندما وصلت كان الفيلم قد بدأ.',
      ),
      (
        en: 'She had already left when I called.',
        ar: 'كانت قد غادرت عندما اتصلت.',
      ),
      (
        en: "I hadn't eaten, so I was hungry.",
        ar: 'لم أكن قد أكلت، لذلك كنت جائعا/ة.',
      ),
      (en: 'Had you met him before?', ar: 'هل كنت قد قابلته من قبل؟'),
    ],
    warning: 'الحدث الأحدث يبقى بالماضي البسيط، والأقدم هو الذي يأخذ had + pp.',
    practice: 'اكتب 5 جمل تذكر فيها حدثين في الماضي، وجملتين منفيتين، وسؤالين.',
  ),
  GrammarRule(
    id: 'grammar_b2_02',
    level: Level.b2,
    number: 2,
    title: 'الماضي التام المستمر',
    titleEn: 'Past Perfect Continuous',
    whatIsIt:
        'يصف نشاطا استمر مدة قبل حدث آخر في الماضي، ونركز على مدة النشاط أو '
        'سببه.',
    when: [
      'لشرح سبب حالة في الماضي.',
      'لإبراز مدة النشاط قبل نقطة في الماضي.',
      'مع for وsince.',
    ],
    how: [
      'had + been + verb-ing',
      "(-) hadn't been + verb-ing",
      '(?) Had + subject + been + verb-ing?',
    ],
    notes: ['الأفعال الحالية (know, like) لا تأخذ هذه الصيغة.'],
    examples: [
      (
        en: 'She had been working for three hours when he arrived.',
        ar: 'كانت تعمل منذ ثلاث ساعات عندما وصل.',
      ),
      (
        en: 'I was tired because I had been studying all night.',
        ar: 'كنت متعبا/ة لأني كنت أذاكر طوال الليل.',
      ),
      (en: 'They had been waiting since noon.', ar: 'كانوا ينتظرون منذ الظهر.'),
      (en: 'How long had you been waiting?', ar: 'منذ متى كنتم تنتظرون؟'),
    ],
    warning:
        'الفرق: had waited (انتهى الانتظار) / had been waiting (استمر '
        'الانتظار وهو المهم).',
    practice:
        'اكتب 4 جمل عن سبب تعب أو حماس كنت فيه بسبب نشاط سابق، وسؤالين بـ '
        'How long.',
  ),
  GrammarRule(
    id: 'grammar_b2_03',
    level: Level.b2,
    number: 3,
    title: 'المستقبل التام',
    titleEn: 'Future Perfect',
    whatIsIt: 'يصف حدثا سيكتمل قبل وقت محدد في المستقبل.',
    when: [
      'لقول ما سنكون أنجزناه بحلول وقت ما.',
      'مع by + وقت أو by the time.',
    ],
    how: [
      'will + have + past participle',
      "(-) won't have + past participle",
      '(?) Will + subject + have + past participle?',
      'by 2028 | by Friday | by the time ...',
    ],
    notes: ['by تعني قبل أو عند ذلك الوقت، وuntil تعني حتى استمرارا.'],
    examples: [
      (en: 'By 2028, I will have graduated.', ar: 'بحلول 2028 سأكون قد تخرجت.'),
      (
        en: 'She will have finished before noon.',
        ar: 'ستكون قد انتهت قبل الظهر.',
      ),
      (
        en: "We won't have arrived by six.",
        ar: 'لن نكون قد وصلنا بحلول السادسة.',
      ),
      (
        en: 'Will you have completed it by Friday?',
        ar: 'هل ستكونون قد أنجزتموه بحلول الجمعة؟',
      ),
    ],
    warning:
        'بعد by the time نستخدم المضارع البسيط: by the time you arrive, '
        'I will have left.',
    practice: 'اكتب 5 أهداف ستكون قد أنجزتها بعد سنة وبعد 5 سنوات، وسؤالين.',
  ),
  GrammarRule(
    id: 'grammar_b2_04',
    level: Level.b2,
    number: 4,
    title: 'المستقبل التام المستمر',
    titleEn: 'Future Perfect Continuous',
    whatIsIt: 'يصف نشاطا مستمرا سيكون قد استمر مدة معينة حتى نقطة في المستقبل.',
    when: ['لإبراز مدة نشاط حتى وقت مستقبلي.', 'مع for وby.'],
    how: [
      'will + have + been + verb-ing',
      "(-) won't have been + verb-ing",
      '(?) Will + subject + have been + verb-ing?',
      'by next June | for two years',
    ],
    notes: ['نادرة الاستعمال، وتناسب الكتابة والمحادثات الطويلة.'],
    examples: [
      (
        en: 'By next June, I will have been learning English for two years.',
        ar: 'بحلول يونيو القادم أكون أتعلم الإنجليزية منذ سنتين.',
      ),
      (
        en: 'In May, she will have been working here for a decade.',
        ar: 'في مايو تكون قد عملت هنا عشر سنوات.',
      ),
      (
        en: "We won't have been living here long.",
        ar: 'لن نكون قد سكنا هنا طويلا.',
      ),
      (
        en: 'How long will you have been studying by then?',
        ar: 'كم ستكونون قد درستم حينها؟',
      ),
    ],
    warning:
        'عند ذكر نتيجة أو إنجاز يناسب Future Perfect، وعند التركيز على المدة '
        'يناسب المستمر.',
    practice: 'اكتب 4 جمل عن مدة نشاط ستكون قد قمت به في تواريخ محددة، وسؤالا.',
  ),
  GrammarRule(
    id: 'grammar_b2_05',
    level: Level.b2,
    number: 5,
    title: 'الشرط الثالث',
    titleEn: 'Third Conditional',
    whatIsIt:
        'يتحدث عن شرط مستحيل في الماضي لأنه لم يحدث، ويعبر غالبا عن الندم أو '
        'الخيال.',
    when: [
      'للندم: If I had studied, I would have passed.',
      'لتخيل ما كان سيحدث.',
      'لانتقاد موقف سابق.',
    ],
    how: [
      'If + past perfect, would have + past participle',
      'would have + pp + if + past perfect',
      'could have / might have + pp',
    ],
    notes: ["الاختصار: I would have = I'd have."],
    examples: [
      (en: 'If I had studied, I would have passed.', ar: 'لو ذاكرت لنجحت.'),
      (en: 'She would have come if she had known.', ar: 'كانت ستأتي لو علمت.'),
      (
        en: "If we hadn't missed the bus, we wouldn't have been late.",
        ar: 'لو لم تفتنا الحافلة لما تأخرنا.',
      ),
      (en: 'What would you have done?', ar: 'ماذا كنتم ستفعلون؟'),
    ],
    warning: 'خطأ: If I would have known. والصحيح: If I had known.',
    practice: 'اكتب 6 جمل عن أشياء تتمنى لو فعلتها بشكل مختلف في الماضي.',
  ),
  GrammarRule(
    id: 'grammar_b2_06',
    level: Level.b2,
    number: 6,
    title: 'الشرط المختلط',
    titleEn: 'Mixed Conditionals',
    whatIsIt:
        'يجمع بين زمنين: سبب في الماضي ونتيجة في الحاضر، أو حالة حاضرة '
        'ونتيجة في الماضي.',
    when: [
      'لسبب ماض ونتيجة حاضرة.',
      'لحالة دائمة ونتيجة سابقة.',
      'لتحليل أثر قرارات ماضية على اليوم.',
    ],
    how: [
      'past → present: If + past perfect, would + base verb',
      'present → past: If + past simple, would have + past participle',
    ],
    notes: [
      'يحدد الزمن لكل جزء: السبب يحدد الشرط، والنتيجة تحدد الجزء الثاني.',
    ],
    examples: [
      (
        en: 'If I had saved money, I would be rich now.',
        ar: 'لو ادخرت المال لكنت غنيا/ة الآن.',
      ),
      (
        en: "If she were more careful, she wouldn't have lost it.",
        ar: 'لو كانت أكثر حرصا لما فقدته.',
      ),
      (
        en: 'If I had taken that job, I would live in Dubai.',
        ar: 'لو قبلت تلك الوظيفة لسكنت في دبي.',
      ),
      (
        en: "If I weren't shy, I would have spoken.",
        ar: 'لو لم أكن خجولا/ة لتحدثت.',
      ),
    ],
    warning:
        'انتبه لزمن كل جزء: الشرط يتبع زمن السبب، والجواب يتبع زمن النتيجة.',
    practice:
        'اكتب 4 جمل عن قرارات ماضية وأثرها اليوم، و3 جمل عن صفاتك الحالية '
        'وأثرها على الماضي.',
  ),
  GrammarRule(
    id: 'grammar_b2_07',
    level: Level.b2,
    number: 7,
    title: 'السببية',
    titleEn: 'Causative (Have/Get Something Done)',
    whatIsIt:
        'نستخدمها عندما نجعل شخصا آخر ينفذ عملا لنا، ولا نقوم به بأنفسنا.',
    when: [
      'للخدمات: cut hair, repair a car, paint a house.',
      'للتأكيد على الحدث لا الفاعل.',
      'get أقل رسمية من have.',
    ],
    how: [
      'have / get + object + past participle',
      'have + person + base verb',
      'get + person + to + verb',
    ],
    notes: ['التصريف يتغير على have/get حسب الزمن.'],
    examples: [
      (en: 'I had my car repaired.', ar: 'أصلحت سيارتي عند الميكانيكي.'),
      (en: 'She is getting her hair cut.', ar: 'تقص شعرها عند الحلاقة.'),
      (en: 'We had the house painted.', ar: 'دهنا البيت عند من دهنه.'),
      (en: "I'll get him to help us.", ar: 'سأجعله يساعدنا.'),
    ],
    warning:
        'I repaired my car تعني أنك أصلحتها بنفسك، وI had my car repaired '
        'تعني أن غيرك أصلحها.',
    practice:
        'اكتب 6 جمل عن خدمات تقوم بها عند آخرين مثل الخياطة والتصليح '
        'والتصوير.',
  ),
  GrammarRule(
    id: 'grammar_b2_08',
    level: Level.b2,
    number: 8,
    title: 'التمني',
    titleEn: 'Wish',
    whatIsIt:
        'نستخدم wish للتعبير عن تمني شيء مختلف عن الواقع، أو الندم على '
        'الماضي، أو التذمر من تصرف.',
    when: [
      'wish + past simple: تمني شيء في الحاضر.',
      'wish + past perfect: ندم على الماضي.',
      'wish + would: تمني تغيير تصرف شخص أو شيء مزعج.',
    ],
    how: [
      'I wish + past simple → I wish I had more time.',
      'I wish + past perfect → I wish I had studied harder.',
      'I wish + would → I wish it would stop raining.',
    ],
    notes: ['نستخدم were مع كل الضمائر: I wish I were taller.'],
    examples: [
      (en: 'I wish I had more time.', ar: 'أتمنى لو كان عندي وقت أكثر.'),
      (en: 'I wish I had studied harder.', ar: 'أتمنى لو ذاكرت أكثر.'),
      (en: 'I wish it would stop raining.', ar: 'أتمنى أن يتوقف المطر.'),
      (en: 'I wish I were taller.', ar: 'أتمنى لو كنت أطول.'),
    ],
    warning:
        'wish + will خطأ. للتمني في الحاضر يستخدم الماضي، وللتذمر يستخدم would.',
    practice:
        'اكتب 3 أمنيات حاضرة، و3 ندمات ماضية، وجملتين عن أشياء مزعجة تتمنى '
        'أن تتغير.',
  ),
  GrammarRule(
    id: 'grammar_b2_09',
    level: Level.b2,
    number: 9,
    title: 'الأفعال الناقصة التامة',
    titleEn: 'Modal Perfects',
    whatIsIt:
        'modal + have + past participle: لتخمين ما حدث في الماضي أو للندم أو '
        'النقد.',
    when: [
      'must have: متأكد تقريبا.',
      'might / could / may have: احتمال.',
      "can't have: مستحيل.",
      'should have: كان ينبغي (ندم).',
    ],
    how: [
      'must have + pp (almost certain)',
      'might / could / may have + pp (possible)',
      "can't / couldn't have + pp (impossible)",
      "should have + pp | needn't have + pp",
    ],
    notes: ['have لا تتغير، وpp هو التصريف الثالث.'],
    examples: [
      (en: 'She must have forgotten.', ar: 'لا بد أنها نسيت.'),
      (en: 'He might have missed the train.', ar: 'ربما فاته القطار.'),
      (en: 'You should have called me.', ar: 'كان ينبغي أن تتصلوا بي.'),
      (en: "They can't have left already.", ar: 'لا يمكن أنهم غادروا بعد.'),
    ],
    warning: "خطأ: should of. والصحيح: should have (أو should've).",
    practice: 'اكتب 6 جمل تخمين عن موقف حدث لك، وجملتين ندم بـ should have.',
  ),
  GrammarRule(
    id: 'grammar_b2_10',
    level: Level.b2,
    number: 10,
    title: 'اختصار جمل الوصل',
    titleEn: 'Reduced Relative Clauses',
    whatIsIt:
        'نختصر جملة الوصل بحذف that / which / who مع to be، أو بتحويل الفعل '
        'إلى ing.',
    when: [
      'لجعل الجملة أقصر وأرقى.',
      'عندما يكون ضمير الوصل فاعلا للجملة.',
      'في الكتابة والأخبار.',
    ],
    how: [
      'who is standing → standing',
      'which was written → written',
      'who lives → living | that were invited → invited',
      'The girl who is sitting next to me = The girl sitting next to me',
    ],
    notes: ['لا نختصر إذا كان ضمير الوصل مفعولا: the book that I bought.'],
    examples: [
      (
        en: 'The girl sitting next to me is my sister.',
        ar: 'الفتاة الجالسة بجانبي أختي.',
      ),
      (
        en: 'The book written by her is popular.',
        ar: 'الكتاب الذي كتبته مشهور.',
      ),
      (
        en: 'Students studying abroad need visas.',
        ar: 'الطلاب الذين يدرسون في الخارج يحتاجون تأشيرات.',
      ),
      (en: 'The people invited came early.', ar: 'الناس المدعوون جاءوا مبكرا.'),
    ],
    warning:
        'نحذف which / who فقط عندما يكون فاعلا، ثم نحذف be أو نحوّل الفعل '
        'إلى ing.',
    practice: 'حوّل 6 جمل وصل إلى صيغة مختصرة، ثم اكتب 3 جمل جديدة بالاختصار.',
  ),
  GrammarRule(
    id: 'grammar_b2_11',
    level: Level.b2,
    number: 11,
    title: 'جمل المشاركات',
    titleEn: 'Participle Clauses',
    whatIsIt:
        'جمل تبدأ بفعل ing أو ed أو having + pp لتعبر عن السبب أو الزمن أو '
        'التزامن بدل جملة كاملة.',
    when: [
      'ing- للفعل المعلوم والمتزامن أو السببي.',
      'ed- للمجهول.',
      'having + pp لما حدث قبل الفعل الرئيسي.',
    ],
    how: [
      '-ing: Walking home, I met a friend.',
      '-ed: Surprised by the news, he sat down.',
      'having + pp: Having finished the work, we left.',
    ],
    notes: ['فاعل الجملتين يجب أن يكون واحدا.'],
    examples: [
      (
        en: 'Walking home, I met a friend.',
        ar: 'أثناء مشيي إلى البيت قابلت أحد الأصدقاء.',
      ),
      (en: 'Feeling tired, she went to bed.', ar: 'لأنها كانت متعبة نامت.'),
      (
        en: 'Having finished the work, we left.',
        ar: 'بعد أن أنهينا العمل غادرنا.',
      ),
      (en: 'Surprised by the news, he sat down.', ar: 'فوجئ بالخبر فجلس.'),
    ],
    warning: 'خطأ: Walking home, the rain started. فالمطر ليس هو الماشي.',
    practice: 'اكتب 6 جمل بصيغ المشاركات الثلاث عن يومك وأحداثك.',
  ),
];
