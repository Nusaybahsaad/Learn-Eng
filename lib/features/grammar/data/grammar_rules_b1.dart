import '../../../core/enums/level.dart';
import '../domain/grammar_rule.dart';

/// Level B1 – 11 rules: continuous tenses, conditionals and the passive.
const grammarRulesB1 = <GrammarRule>[
  GrammarRule(
    id: 'grammar_b1_01',
    level: Level.b1,
    number: 1,
    title: 'المضارع التام المستمر',
    titleEn: 'Present Perfect Continuous',
    whatIsIt:
        'يصف نشاطا بدأ في الماضي وما زال مستمرا حتى الآن، أو انتهى قبل قليل '
        'وله أثر واضح، ونركز فيه على مدة النشاط.',
    when: [
      'للسؤال عن المدة: How long have you been...?',
      'مع for (مدة) وsince (نقطة بداية).',
      "لتفسير نتيجة ظاهرة: I'm tired because I've been running.",
    ],
    how: [
      'have / has + been + verb-ing',
      "(-) haven't / hasn't been + verb-ing",
      '(?) Have / Has + subject + been + verb-ing?',
      'for two years | since 2024 | all day | lately',
    ],
    notes: ['الأفعال الحالية مثل know وlike لا تأتي بهذه الصيغة.'],
    examples: [
      (
        en: 'I have been studying English for two years.',
        ar: 'أدرس الإنجليزية منذ سنتين.',
      ),
      (
        en: "She has been waiting since five o'clock.",
        ar: 'هي تنتظر منذ الساعة الخامسة.',
      ),
      (en: 'It has been raining all day.', ar: 'الأمطار تهطل طوال اليوم.'),
      (
        en: 'How long have you been living here?',
        ar: 'منذ متى وأنتم تسكنون هنا؟',
      ),
    ],
    warning:
        'الفرق: I have read the book (انتهيت من الكتاب) / I have been reading '
        'the book (أقرأه منذ مدة وقد لا أنهيه).',
    practice:
        'اكتب 3 جمل عن نشاط تقوم به منذ مدة بـ for وsince، وجملتين عن سبب '
        'تعبك أو سعادتك، وسؤالين بـ How long.',
  ),
  GrammarRule(
    id: 'grammar_b1_02',
    level: Level.b1,
    number: 2,
    title: 'الماضي المستمر',
    titleEn: 'Past Continuous',
    whatIsIt:
        'يصف حدثا كان جاريا في لحظة محددة من الماضي، أو حدثا طويلا قاطعه حدث '
        'قصير.',
    when: [
      'لوصف خلفية القصة.',
      'لحدثين متزامنين بـ while.',
      'لحدث طويل قاطعه حدث قصير بـ when.',
    ],
    how: [
      'was / were + verb-ing',
      "(-) wasn't / weren't + verb-ing",
      '(?) Was / Were + subject + verb-ing?',
      'while + past continuous | when + past simple',
    ],
    notes: ['الحدث الطويل بالمستمر، والحدث القصير بالماضي البسيط.'],
    examples: [
      (en: 'I was reading when you called.', ar: 'كنت أقرأ عندما اتصلتم.'),
      (
        en: 'They were playing while we were studying.',
        ar: 'كانوا يلعبون بينما كنا نذاكر.',
      ),
      (en: 'At eight, she was cooking.', ar: 'في الثامنة كانت تطبخ.'),
      (
        en: 'What were you doing at 9 pm?',
        ar: 'ماذا كنتم تفعلون في التاسعة مساء؟',
      ),
    ],
    warning: 'بعد when نضع الحدث القصير: I was sleeping when the phone rang.',
    practice:
        'اكتب 3 جمل عما كنت تفعله أمس في أوقات محددة، وجملتين فيهما حدث '
        'قاطع، وجملة بـ while.',
  ),
  GrammarRule(
    id: 'grammar_b1_03',
    level: Level.b1,
    number: 3,
    title: 'المستقبل المستمر',
    titleEn: 'Future Continuous',
    whatIsIt: 'يصف عملا سيكون جاريا في وقت محدد في المستقبل.',
    when: [
      'لما سنكون نفعله في وقت محدد غدا أو الأسبوع القادم.',
      'للسؤال بلطف عن خطط شخص: Will you be using the car?',
    ],
    how: [
      'will + be + verb-ing',
      "(-) won't be + verb-ing",
      '(?) Will + subject + be + verb-ing?',
      'at 9 tomorrow | this time next week',
    ],
    notes: [
      'الفرق: I will study (قرار) / I will be studying at 9 (سأكون منشغلة '
          'بالمذاكرة).',
    ],
    examples: [
      (
        en: 'At nine tomorrow, I will be studying.',
        ar: 'في التاسعة غدا سأكون أذاكر.',
      ),
      (
        en: 'This time next week, we will be flying to Dubai.',
        ar: 'في مثل هذا الوقت الأسبوع القادم سنكون على الطائرة إلى دبي.',
      ),
      (en: "She won't be working on Friday.", ar: 'لن تكون تعمل يوم الجمعة.'),
      (
        en: 'Will you be using the laptop tonight?',
        ar: 'هل ستستخدمون الحاسوب الليلة؟',
      ),
    ],
    warning:
        'لا نستخدمه لحدث قصير سينتهي سريعا: نقول I will call you وليس '
        'I will be calling you ما لم نقصد استمرارا.',
    practice:
        'اكتب 5 جمل عما ستكون تفعله في أوقات محددة الأسبوع القادم، وسؤالين '
        'بـ Will you be.',
  ),
  GrammarRule(
    id: 'grammar_b1_04',
    level: Level.b1,
    number: 4,
    title: 'الشرط الأول',
    titleEn: 'First Conditional',
    whatIsIt: 'يتحدث عن شرط ممكن الحدوث في المستقبل ونتيجته المحتملة.',
    when: [
      'لتوقع نتيجة لشرط حقيقي.',
      'للتحذير والوعد والتهديد البسيط.',
      'مع unless بمعنى if not.',
    ],
    how: [
      'If + present simple, will + base verb',
      'will + base verb + if + present simple',
      'Unless = If ... not',
    ],
    notes: ['نضع فاصلة إذا بدأت الجملة بـ if.'],
    examples: [
      (en: 'If it rains, I will stay home.', ar: 'إذا أمطرت سأبقى في البيت.'),
      (en: 'If you study, you will pass.', ar: 'إذا ذاكرتم ستنجحون.'),
      (en: "She won't come if she is tired.", ar: 'لن تأتي إذا كانت متعبة.'),
      (
        en: 'What will you do if you miss the bus?',
        ar: 'ماذا ستفعلون إذا فاتتكم الحافلة؟',
      ),
    ],
    warning: 'خطأ: If it will rain. والصحيح: If it rains. لا نضع will بعد if.',
    practice: 'اكتب 6 جمل شرطية عن خططك وتوقعاتك، منها جملتان بـ unless.',
  ),
  GrammarRule(
    id: 'grammar_b1_05',
    level: Level.b1,
    number: 5,
    title: 'الشرط الثاني',
    titleEn: 'Second Conditional',
    whatIsIt: 'يتحدث عن شرط غير واقعي أو بعيد الاحتمال في الحاضر أو المستقبل.',
    when: [
      'للأحلام والتخيل: If I won the lottery...',
      'لإعطاء نصيحة: If I were you...',
      'لتخيل موقف مختلف عن الواقع.',
    ],
    how: [
      'If + past simple, would + base verb',
      'would + base verb + if + past simple',
      'If I / he / she / it were ...',
    ],
    notes: ['نستخدم were مع كل الضمائر في الأسلوب الراقي.'],
    examples: [
      (
        en: 'If I had a car, I would drive to work.',
        ar: 'لو كان عندي سيارة لقدت إلى العمل.',
      ),
      (
        en: 'If I were you, I would study more.',
        ar: 'لو كنت مكانك لذاكرت أكثر.',
      ),
      (
        en: 'She would travel if she had time.',
        ar: 'كانت ستسافر لو كان عندها وقت.',
      ),
      (
        en: 'What would you do if you won a million?',
        ar: 'ماذا ستفعلون لو ربحتم مليونا؟',
      ),
    ],
    warning:
        'خطأ: If I would have time. والصحيح: If I had time. لا نضع would '
        'بعد if.',
    practice:
        'اكتب 6 جمل عن أحلامك وأشياء متخيلة، وجملتين نصيحة بـ If I were you.',
  ),
  GrammarRule(
    id: 'grammar_b1_06',
    level: Level.b1,
    number: 6,
    title: 'المبني للمجهول',
    titleEn: 'Passive Voice',
    whatIsIt:
        'نستخدم المبني للمجهول عندما يكون الفعل أو المفعول أهم من الفاعل، أو '
        'عندما يكون الفاعل مجهولا.',
    when: [
      'للأخبار والتقارير والكتابة الرسمية.',
      'عندما لا نعرف الفاعل أو لا يهم.',
      'لإبراز المفعول.',
    ],
    how: [
      'be + past participle (+ by agent)',
      'present: is / are + pp | past: was / were + pp',
      'future: will be + pp | perfect: has / have been + pp',
    ],
    notes: ['المفعول به في الجملة المعلومة يصبح فاعلا في المجهول.'],
    examples: [
      (
        en: 'English is spoken all over the world.',
        ar: 'تتحدث الإنجليزية في كل العالم.',
      ),
      (en: 'The window was broken yesterday.', ar: 'كسرت النافذة أمس.'),
      (en: 'The report will be finished tomorrow.', ar: 'سينجز التقرير غدا.'),
      (
        en: 'This book was written by a famous author.',
        ar: 'كتب هذا الكتاب مؤلف مشهور.',
      ),
    ],
    warning:
        'الأفعال اللازمة لا تأتي مجهولة: خطأ It was happened. والصحيح '
        'It happened.',
    practice:
        'حوّل 6 جمل معلومة إلى مجهول (من كتبك أو أخبارك)، ثم اكتب 3 جمل '
        'مجهول من عندك.',
  ),
  GrammarRule(
    id: 'grammar_b1_07',
    level: Level.b1,
    number: 7,
    title: 'الكلام المنقول',
    titleEn: 'Reported Speech',
    whatIsIt:
        'ننقل كلام شخص آخر دون اقتباسه حرفيا، وغالبا نرجع بالزمن خطوة إلى '
        'الماضي.',
    when: [
      'لنقل ما قاله شخص: She said that...',
      'لنقل الأسئلة: She asked if...',
      'في الأخبار وسرد المحادثات.',
    ],
    how: [
      'present simple → past simple | present continuous → past continuous',
      'will → would | can → could | have done → had done',
      'now → then | today → that day | tomorrow → the next day | '
          'here → there',
    ],
    notes: ['الأسئلة: asked + if / wh-word + ترتيب الجملة الخبرية.'],
    examples: [
      (en: '"I am tired." → She said she was tired.', ar: 'قالت إنها متعبة.'),
      (
        en: '"I will call you." → He said he would call me.',
        ar: 'قال إنه سيتصل بي.',
      ),
      (
        en: '"I like pizza." → She said she liked pizza.',
        ar: 'قالت إنها تحب البيتزا.',
      ),
      (
        en: '"Are you ready?" → She asked if I was ready.',
        ar: 'سألتني إن كنت جاهزا/ة.',
      ),
    ],
    warning: 'told تحتاج مفعولا: told me، وsaid لا تحتاجه: said that.',
    practice:
        'اكتب 3 جمل مباشرة ثم حوّلها إلى منقول، وبعدها اكتب 3 أسئلة وحوّلها.',
  ),
  GrammarRule(
    id: 'grammar_b1_08',
    level: Level.b1,
    number: 8,
    title: 'so / such',
    titleEn: 'So / Such',
    whatIsIt:
        'كلاهما للتأكيد على الدرجة، لكن so تأتي قبل الصفة، وsuch قبل الاسم.',
    when: [
      'so + صفة أو ظرف.',
      'such + اسم (مع صفة أو بدونها).',
      'للنتيجة: so ... that وsuch ... that.',
    ],
    how: [
      'so + adjective / adverb → so tired | so fast',
      'such + (a / an) + adjective + noun → such a long day',
      'so many / so much + noun → so many people',
      'result: so ... that | such ... that',
    ],
    notes: ['مع اسم مفرد معدود نضع a/an بعد such.'],
    examples: [
      (en: 'The movie was so boring.', ar: 'كان الفيلم مملا جدا.'),
      (en: 'It was such a boring movie.', ar: 'كان فيلما مملا جدا.'),
      (
        en: "She speaks so fast that I can't understand.",
        ar: 'تتحدث بسرعة كبيرة لدرجة أني لا أفهم.',
      ),
      (en: 'There were so many people.', ar: 'كان هناك أناس كثيرون جدا.'),
    ],
    warning:
        'خطأ: such tired والصحيح so tired، وخطأ: so a long day والصحيح '
        'such a long day.',
    practice: 'اكتب 3 جمل بـ so و3 بـ such عن حياتك، وجملتين بـ that للنتيجة.',
  ),
  GrammarRule(
    id: 'grammar_b1_09',
    level: Level.b1,
    number: 9,
    title: 'الأفعال المركبة',
    titleEn: 'Phrasal Verbs',
    whatIsIt:
        'الفعل المركب فعل مع حرف (up, down, out, off...) ومعناه غالبا مختلف '
        'عن معنى الفعل وحده.',
    when: [
      'شائعة جدا في الحديث اليومي والأفلام.',
      'بعضها ينفصل (turn off the light) وبعضها لا ينفصل (look after).',
      'نتعلمها كعبارات كاملة.',
    ],
    how: [
      'give up = stop | look for = search | turn on / off | pick up | find out',
      'come back | get up | look after = take care of | run out of | '
          'look forward to',
    ],
    notes: ['المنفصل: turn it off. وغير المنفصل: look after them.'],
    examples: [
      (en: 'Please turn off the light.', ar: 'أطفئوا الضوء من فضلكم.'),
      (en: 'She gave up smoking.', ar: 'أقلعت عن التدخين.'),
      (en: 'We ran out of milk.', ar: 'نفد الحليب عندنا.'),
      (en: 'I look forward to the holiday.', ar: 'أتطلع إلى الإجازة.'),
    ],
    warning: 'مع الضمير المنفصل نقول turn it off وليس turn off it.',
    practice: 'اكتب 10 أفعال مركبة جديدة بمعانيها، ثم استخدم 5 منها في جمل.',
  ),
  GrammarRule(
    id: 'grammar_b1_10',
    level: Level.b1,
    number: 10,
    title: 'كلمات الكمية',
    titleEn: 'Quantifiers',
    whatIsIt:
        'كلمات الكمية تخبرنا بمقدار الشيء دون ذكر رقم، وبعضها مع المعدود '
        'وبعضها مع غير المعدود.',
    when: [
      'لقول كم من الشيء: some, many, plenty of.',
      'مع الأسماء المعدودة أو غير المعدودة.',
      'مع of قبل the أو الضمير: most of them.',
    ],
    how: [
      'countable: many | few | a few | several | a number of',
      'uncountable: much | little | a little | a great deal of',
      'both: a lot of | plenty of | some | any | enough | all | most | no',
      'all of us | none of them | most of the students',
    ],
    notes: ['a number of + جمع (عدد من)، أما the number of + مفرد (عدد ...).'],
    examples: [
      (en: 'There are several options.', ar: 'هناك عدة خيارات.'),
      (en: 'We have plenty of time.', ar: 'عندنا وقت وفير.'),
      (en: 'Most students passed.', ar: 'معظم الطلبة نجحوا.'),
      (en: 'I have little energy today.', ar: 'طاقتي قليلة اليوم.'),
    ],
    warning: 'a number of يأخذ فعلا جمعا، وthe number of يأخذ فعلا مفردا.',
    practice: 'اكتب 8 جمل عن غرفتك ومدرستك وأصدقائك بـ 8 كلمات كمية مختلفة.',
  ),
  GrammarRule(
    id: 'grammar_b1_11',
    level: Level.b1,
    number: 11,
    title: 'used to وما يشبهها',
    titleEn: 'Used To / Be Used To / Get Used To',
    whatIsIt:
        'ثلاث عبارات متشابهة الشكل مختلفة المعنى: عادة قديمة، ومعتاد على، '
        'وبدأ يتعود.',
    when: [
      'used to + فعل: عادة أو حالة في الماضي انتهت.',
      'be used to + اسم أو ing: معتاد على الآن.',
      'get used to + اسم أو ing: يتعود تدريجيا.',
    ],
    how: [
      'used to + base verb',
      "(-) didn't use to | (?) Did ... use to?",
      'be used to + noun / verb-ing',
      'get used to + noun / verb-ing',
    ],
    notes: ['be وget يتغيران حسب الزمن: I am used to / I got used to.'],
    examples: [
      (
        en: 'I used to play football when I was young.',
        ar: 'كنت ألعب كرة القدم وأنا صغير/ة.',
      ),
      (
        en: 'She is used to waking up early.',
        ar: 'هي معتادة على الاستيقاظ مبكرا.',
      ),
      (
        en: "I'm getting used to the cold weather.",
        ar: 'بدأت أتعود على الجو البارد.',
      ),
      (en: 'Did you use to live here?', ar: 'هل كنتم تسكنون هنا؟'),
    ],
    warning: "في النفي والسؤال نقول use to بدون d: didn't use to.",
    practice:
        'اكتب 3 عادات كانت عندك في الطفولة، و3 أشياء اعتدت عليها، وشيئين '
        'بدأت التعود عليهما الآن.',
  ),
];
