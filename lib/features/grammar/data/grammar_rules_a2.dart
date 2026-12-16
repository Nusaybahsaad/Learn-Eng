import '../../../core/enums/level.dart';
import '../domain/grammar_rule.dart';

/// Level A2 – 19 rules: past, future, comparison and quantity.
const grammarRulesA2 = <GrammarRule>[
  GrammarRule(
    id: 'grammar_a2_01',
    level: Level.a2,
    number: 1,
    title: 'الماضي البسيط',
    titleEn: 'Past Simple',
    whatIsIt: 'الماضي البسيط يصف أحداثا بدأت وانتهت في وقت محدد في الماضي.',
    when: [
      'لحدث انتهى: I visited Jeddah.',
      'مع كلمات الماضي: yesterday, last week, in 2020, ago.',
      'لسرد قصة بترتيب الأحداث.',
    ],
    how: [
      'regular: verb + ed → work → worked | study → studied | stop → stopped',
      'irregular: go → went | have → had | see → saw | eat → ate',
      "(-) did not (didn't) + base verb",
      '(?) Did + subject + base verb?',
    ],
    notes: ["مع did يرجع الفعل إلى شكله الأصلي: didn't go."],
    examples: [
      (en: 'I visited my aunt yesterday.', ar: 'زرت عمتي أمس.'),
      (en: 'She went to school.', ar: 'هي ذهبت إلى المدرسة.'),
      (en: "We didn't watch TV.", ar: 'لم نشاهد التلفاز.'),
      (en: 'Did you eat breakfast?', ar: 'هل تناولت الفطور؟'),
    ],
    warning:
        "خطأ: I didn't went. والصحيح: I didn't go. بعد did لا نضع ed ولا "
        'الماضي الشاذ.',
    practice:
        'اكتب 6 جمل عما فعلته أمس وفي الإجازة الماضية، مع جملتين منفيتين '
        'وسؤالين بـ Did.',
  ),
  GrammarRule(
    id: 'grammar_a2_02',
    level: Level.a2,
    number: 2,
    title: 'المستقبل بـ will',
    titleEn: 'Future with Will',
    whatIsIt: 'نستخدم will للقرارات الفورية والوعود والتوقعات والعروض.',
    when: [
      "قرار لحظة الكلام: I'll take this one.",
      'وعد: I will call you.',
      'توقع: It will rain tomorrow.',
      "عرض: I'll help you.",
    ],
    how: [
      'subject + will + base verb',
      "(-) will not (won't) + base verb",
      '(?) Will + subject + base verb?',
    ],
    notes: ["الاختصار: I'll, she'll, we'll, they'll."],
    examples: [
      (en: "I'll help you.", ar: 'سأساعدك.'),
      (en: 'It will rain tomorrow.', ar: 'ستمطر غدا.'),
      (en: "I won't be late.", ar: 'لن أتأخر.'),
      (en: 'Will you come to the party?', ar: 'هل ستأتون إلى الحفلة؟'),
    ],
    warning:
        'will لكل الضمائر ولا تأخذ s. خطأ: She wills go. والصحيح: She will go.',
    practice: 'اكتب وعدين، وعرضَي مساعدة، و3 توقعات للغد، وسؤالين بـ Will.',
  ),
  GrammarRule(
    id: 'grammar_a2_03',
    level: Level.a2,
    number: 3,
    title: 'المستقبل بـ going to',
    titleEn: 'Future with Going To',
    whatIsIt:
        'نستخدم going to للخطط التي قررناها قبل لحظة الكلام، وللتوقع المبني '
        'على دليل نراه الآن.',
    when: [
      "خطة: I'm going to study tonight.",
      'نية: She is going to learn Korean.',
      "توقع بدليل: Look at the clouds! It's going to rain.",
    ],
    how: [
      'am / is / are + going to + base verb',
      "(-) I'm not going to | she isn't going to",
      '(?) Are you going to...?',
    ],
    notes: ['الفرق: will قرار جديد، وgoing to خطة سابقة.'],
    examples: [
      (en: 'I am going to study tonight.', ar: 'سأذاكر الليلة.'),
      (en: 'She is going to travel next month.', ar: 'ستسافر الشهر القادم.'),
      (en: "We aren't going to stay long.", ar: 'لن نبقى طويلا.'),
      (en: 'Are you going to buy it?', ar: 'هل ستشترينه؟'),
    ],
    warning: "نقول I'm going to go أو I'm going to the market، وكلاهما صحيح.",
    practice:
        'اكتب 5 خطط لهذا الأسبوع، وجملتين منفيتين، وسؤالين، وتوقعا واحدا '
        'بدليل.',
  ),
  GrammarRule(
    id: 'grammar_a2_04',
    level: Level.a2,
    number: 4,
    title: 'صيغة المقارنة',
    titleEn: 'Comparative Adjectives',
    whatIsIt: 'نستخدم صيغة المقارنة لمقارنة شيئين، وبعدها كلمة than.',
    when: [
      'لمقارنة شخصين أو شيئين: She is taller than me.',
      'لمقارنة الأسعار والأماكن والأشياء.',
    ],
    how: [
      'short adjective + er + than → tall → taller | fast → faster',
      'ends in y → ier → happy → happier',
      'double consonant → big → bigger',
      'long adjective → more + adjective + than → more expensive',
      'irregular: good → better | bad → worse | far → farther',
    ],
    notes: ['لا نجمع more مع er.'],
    examples: [
      (en: 'My bag is bigger than yours.', ar: 'حقيبتي أكبر من حقيبتك.'),
      (
        en: 'English is easier than I thought.',
        ar: 'الإنجليزية أسهل مما ظننت.',
      ),
      (
        en: 'This phone is more expensive than that one.',
        ar: 'هذا الهاتف أغلى من ذلك.',
      ),
      (en: 'She is better than me at drawing.', ar: 'هي أفضل مني في الرسم.'),
    ],
    warning:
        'خطأ: more bigger والصحيح bigger، وخطأ: She is taller of me والصحيح '
        'taller than me.',
    practice: 'قارن بين 3 أزواج من الأشياء (مدينتان، هاتفان، مادتان) في 6 جمل.',
  ),
  GrammarRule(
    id: 'grammar_a2_05',
    level: Level.a2,
    number: 5,
    title: 'صيغة التفضيل',
    titleEn: 'Superlative Adjectives',
    whatIsIt: 'نستخدم صيغة التفضيل لنقول إن شيئا هو الأعلى في مجموعة.',
    when: [
      'لأطول وأكبر وأفضل شيء في مجموعة.',
      'بعدها غالبا in للمكان أو المجموعة، وof مع الجمع.',
    ],
    how: [
      'the + adjective + est → the tallest | the fastest',
      'ends in y → the happiest | the biggest',
      'long adjective → the most + adjective → the most expensive',
      'irregular: the best | the worst | the farthest',
    ],
    notes: ['نضع the دائما قبل صيغة التفضيل.'],
    examples: [
      (en: 'She is the tallest in the class.', ar: 'هي الأطول في الفصل.'),
      (en: 'This is the best cake.', ar: 'هذه أفضل كعكة.'),
      (
        en: 'It is the most expensive bag in the shop.',
        ar: 'إنها أغلى حقيبة في المتجر.',
      ),
      (en: 'He is the youngest of all.', ar: 'هو الأصغر بين الجميع.'),
    ],
    warning:
        'خطأ: She is tallest. والصحيح: She is the tallest. ولا نقول '
        'the most tallest.',
    practice: 'اكتب 6 جمل تفضيل عن أصدقائك ومدينتك وطعامك وأشيائك.',
  ),
  GrammarRule(
    id: 'grammar_a2_06',
    level: Level.a2,
    number: 6,
    title: 'كثير جدا / كافٍ',
    titleEn: 'Too / Enough',
    whatIsIt: 'too تعني أكثر من اللازم (سلبية)، وenough تعني بقدر الحاجة.',
    when: [
      'too لشيء زائد عن الحد ويسبب مشكلة.',
      'enough لشيء كاف أو غير كاف.',
      'enough بعد الصفة وقبل الاسم.',
    ],
    how: [
      'too + adjective → too hot',
      'adjective + enough → old enough',
      'enough + noun → enough time',
      'not + adjective + enough → not tall enough',
    ],
    notes: ['too much مع غير المعدود وtoo many مع المعدود.'],
    examples: [
      (en: "It's too hot to study.", ar: 'الجو حار جدا للمذاكرة.'),
      (en: 'She is old enough to drive.', ar: 'هي كبيرة بما يكفي للقيادة.'),
      (en: "I don't have enough time.", ar: 'ليس عندي وقت كاف.'),
      (en: 'This bag is too small.', ar: 'هذه الحقيبة صغيرة جدا.'),
    ],
    warning:
        "very تصف الدرجة فقط، أما too فتعني أن المشكلة وقعت: It's very hot "
        '(مجرد وصف) / too hot (لا يمكنني).',
    practice: 'اكتب 3 جمل بـ too، و3 بـ enough، وجملتين بـ not enough.',
  ),
  GrammarRule(
    id: 'grammar_a2_07',
    level: Level.a2,
    number: 7,
    title: 'بعض / أي',
    titleEn: 'Some / Any',
    whatIsIt: 'some وany تدلان على كمية غير محددة.',
    when: [
      'some في الجمل المثبتة.',
      'any في النفي والأسئلة.',
      'some في الأسئلة التي فيها عرض أو طلب: Would you like some tea?',
    ],
    how: [
      '(+) I have some friends.',
      "(-) I don't have any money.",
      '(?) Do you have any pens?',
      'offer / request: Can I have some water? | Would you like some tea?',
    ],
    notes: ['تستعمل مع المعدود الجمع وغير المعدود.'],
    examples: [
      (en: 'I have some friends.', ar: 'عندي بعض الأصدقاء.'),
      (en: "We don't have any milk.", ar: 'ليس عندنا حليب.'),
      (en: 'Do you have any pens?', ar: 'هل عندك أقلام؟'),
      (en: 'Would you like some tea?', ar: 'هل تريدون شايا؟'),
    ],
    warning: "خطأ: I don't have some money. والصحيح: I don't have any money.",
    practice: 'اكتب 3 جمل مثبتة، و3 منفية، و3 أسئلة، وعرضا واحدا.',
  ),
  GrammarRule(
    id: 'grammar_a2_08',
    level: Level.a2,
    number: 8,
    title: 'كثير',
    titleEn: 'Much / Many',
    whatIsIt: 'many مع المعدود الجمع، وmuch مع غير المعدود.',
    when: [
      'many مع المعدود: many books.',
      'much مع غير المعدود: much water.',
      'نستخدمهما غالبا في النفي والأسئلة، وفي المثبت نقول a lot of.',
    ],
    how: [
      'many + plural countable: many students',
      'much + uncountable: much money',
      '(+) a lot of + countable / uncountable',
    ],
    notes: ['مع too وso وas نستخدمهما: too much | so many.'],
    examples: [
      (en: "I don't have many books.", ar: 'ليس عندي كتب كثيرة.'),
      (en: "We don't have much time.", ar: 'ليس عندنا وقت كثير.'),
      (en: 'She has a lot of friends.', ar: 'عندها أصدقاء كثيرون.'),
      (en: 'There is too much sugar.', ar: 'فيه سكر كثير جدا.'),
    ],
    warning:
        'خطأ: I have much friends. والصحيح: I have a lot of friends / '
        'many friends.',
    practice: 'اكتب 3 جمل بـ many، و3 بـ much، و3 بـ a lot of عن حياتك.',
  ),
  GrammarRule(
    id: 'grammar_a2_09',
    level: Level.a2,
    number: 9,
    title: 'قليل (المعدود)',
    titleEn: 'Few / A Few',
    whatIsIt:
        'few وa few مع المعدود الجمع. a few معناها بضعة وإيجابية، وfew قليل '
        'تقريبا لا شيء وسلبية.',
    when: [
      'a few للحديث عن عدد قليل نرضى به.',
      'few للحديث عن عدد قليل لا يكفي.',
      'تأتي قبل الاسم الجمع.',
    ],
    how: [
      'a few + plural noun → I have a few friends.',
      'few + plural noun → I have few friends.',
    ],
    notes: ['a few = some، وfew = not many وقريبة من النفي.'],
    examples: [
      (en: 'I have a few books.', ar: 'عندي بضعة كتب.'),
      (en: 'She has few friends here.', ar: 'عندها أصدقاء قليلون جدا هنا.'),
      (en: 'A few students are late.', ar: 'بضعة طلبة متأخرون.'),
      (en: 'Few people know this.', ar: 'قليلون يعرفون هذا.'),
    ],
    warning: 'الفرق في الشعور: a few إيجابي، وfew سلبي يشبه النفي.',
    practice: 'اكتب 3 جمل بـ a few و3 جمل بـ few عن مدينتك وأصدقائك ودراستك.',
  ),
  GrammarRule(
    id: 'grammar_a2_10',
    level: Level.a2,
    number: 10,
    title: 'قليل (غير المعدود)',
    titleEn: 'Little / A Little',
    whatIsIt:
        'little وa little مع غير المعدود. a little معناها قليل مقبول، '
        'وlittle معناها تقريبا لا شيء.',
    when: [
      'a little للكمية القليلة المقبولة.',
      'little للكمية القليلة غير الكافية.',
      'تأتي قبل الاسم غير المعدود.',
    ],
    how: [
      'a little + uncountable → I have a little time.',
      'little + uncountable → I have little time.',
    ],
    notes: ['a little = some، وlittle = not much.'],
    examples: [
      (en: 'I have a little time.', ar: 'عندي قليل من الوقت.'),
      (en: 'There is little water.', ar: 'الماء قليل جدا.'),
      (en: 'Add a little sugar.', ar: 'أضيفوا قليلا من السكر.'),
      (en: 'He has little money.', ar: 'ماله قليل جدا.'),
    ],
    warning:
        'مع المعدود نقول few، ومع غير المعدود little: few books، little water.',
    practice: 'اكتب 3 جمل بـ a little و3 جمل بـ little عن وقتك ومالك وطعامك.',
  ),
  GrammarRule(
    id: 'grammar_a2_11',
    level: Level.a2,
    number: 11,
    title: 'كم؟',
    titleEn: 'How Much / How Many',
    whatIsIt: 'نستخدم How much وHow many للسؤال عن الكمية.',
    when: [
      'How many مع المعدود الجمع.',
      'How much مع غير المعدود وللسؤال عن السعر.',
    ],
    how: [
      'How many + plural noun + do / does ... ?',
      'How much + uncountable noun + do / does ... ?',
      'How much + is / are ... ? (price)',
    ],
    notes: ['الجواب: a lot, a few, some, none، أو رقم.'],
    examples: [
      (en: 'How many books do you have?', ar: 'كم كتابا عندك؟'),
      (en: 'How much water do you drink?', ar: 'كم ماء تشربون؟'),
      (en: 'How much is this bag?', ar: 'كم سعر هذه الحقيبة؟'),
      (en: 'How many students are there?', ar: 'كم طالبا هناك؟'),
    ],
    warning: 'خطأ: How many money? والصحيح: How much money?',
    practice: 'اكتب 3 أسئلة بـ How many و3 بـ How much وأجب عنها بجمل كاملة.',
  ),
  GrammarRule(
    id: 'grammar_a2_12',
    level: Level.a2,
    number: 12,
    title: 'ظروف التكرار',
    titleEn: 'Frequency Adverbs',
    whatIsIt: 'ظروف التكرار تبين كم مرة نفعل شيئا.',
    when: [
      'للحديث عن العادات.',
      'مع المضارع البسيط.',
      'للسؤال عن التكرار: How often...?',
    ],
    how: [
      'always 100% | usually 80% | often 60% | sometimes 40% | rarely 10% | '
          'never 0%',
      'subject + adverb + verb: I always drink tea.',
      'to be + adverb: She is never late.',
    ],
    notes: ['never معناها منفية، فلا نضع بعدها not.'],
    examples: [
      (en: 'I always drink tea.', ar: 'أشرب الشاي دائما.'),
      (en: 'She usually walks to school.', ar: 'هي عادة تمشي إلى المدرسة.'),
      (en: 'He is never late.', ar: 'هو لا يتأخر أبدا.'),
      (en: 'We sometimes eat out.', ar: 'أحيانا نأكل خارج البيت.'),
    ],
    warning: "خطأ: I don't never go. والصحيح: I never go.",
    practice: 'اكتب 7 جمل عن عاداتك بكل ظرف تكرار، ثم سؤالا بـ How often.',
  ),
  GrammarRule(
    id: 'grammar_a2_13',
    level: Level.a2,
    number: 13,
    title: 'يجب / يمنع',
    titleEn: "Must / Mustn't",
    whatIsIt: "must للإلزام القوي أو القواعد الواضحة، وmustn't للمنع.",
    when: [
      'للقوانين والتعليمات المهمة.',
      'للنصيحة القوية من المتكلم.',
      "mustn't للممنوع: لا تفعله.",
    ],
    how: ['subject + must + base verb', "subject + mustn't + base verb"],
    notes: ['must لا تأخذ s ولا تتغير مع الزمن.'],
    examples: [
      (en: 'You must wear a seat belt.', ar: 'يجب أن تربطوا حزام الأمان.'),
      (en: 'Students must arrive on time.', ar: 'يجب أن يصل الطلبة في الوقت.'),
      (en: "You mustn't use your phone here.", ar: 'يمنع استخدام الهاتف هنا.'),
      (en: 'We must be careful.', ar: 'يجب أن نكون حذرين.'),
    ],
    warning: "mustn't تعني ممنوع، وليست مثل don't have to التي تعني غير مضطر.",
    practice:
        "اكتب 3 قوانين للمدرسة بـ must، و3 ممنوعات بـ mustn't، ونصيحة قوية "
        'واحدة.',
  ),
  GrammarRule(
    id: 'grammar_a2_14',
    level: Level.a2,
    number: 14,
    title: 'عليّ أن',
    titleEn: 'Have To',
    whatIsIt:
        'have to تعبر عن الإلزام من الخارج مثل الجدول أو العمل أو القانون.',
    when: [
      'للواجبات والالتزامات: I have to work.',
      "don't have to تعني غير ضروري.",
      'has to مع he, she, it.',
    ],
    how: [
      'I / you / we / they have to + base verb',
      'he / she / it has to + base verb',
      "(-) don't have to | doesn't have to",
      '(?) Do you have to...? | Does she have to...?',
    ],
    notes: ["الفرق: mustn't = ممنوع | don't have to = لا داعي."],
    examples: [
      (en: 'I have to wake up early.', ar: 'عليّ أن أستيقظ مبكرا.'),
      (en: 'She has to study tonight.', ar: 'عليها أن تذاكر الليلة.'),
      (en: "You don't have to come.", ar: 'لستم مضطرين للمجيء.'),
      (en: 'Do we have to wear uniforms?', ar: 'هل علينا ارتداء الزي؟'),
    ],
    warning:
        'خطأ: She have to go. والصحيح: She has to go، وفي النفي: '
        "doesn't have to go.",
    practice:
        'اكتب 5 أشياء عليك فعلها، و3 أشياء لا يلزمك فعلها، وسؤالين بـ '
        'Do you have to.',
  ),
  GrammarRule(
    id: 'grammar_a2_15',
    level: Level.a2,
    number: 15,
    title: 'ينبغي / لا ينبغي',
    titleEn: "Should / Shouldn't",
    whatIsIt: "should لإعطاء النصيحة وطلبها، وshouldn't للنصيحة بعدم فعل شيء.",
    when: [
      'لنصح شخص: You should rest.',
      'لطلب النصيحة: What should I do?',
      "للتحذير بلطف: You shouldn't skip breakfast.",
    ],
    how: [
      'subject + should + base verb',
      "(-) shouldn't + base verb",
      '(?) Should + subject + base verb?',
    ],
    notes: ['should لا تأخذ s وبعدها الفعل الأصلي.'],
    examples: [
      (en: 'You should sleep early.', ar: 'ينبغي أن تناموا مبكرا.'),
      (
        en: "You shouldn't eat too much sugar.",
        ar: 'لا ينبغي أن تأكلوا سكرا كثيرا.',
      ),
      (en: 'Should I call him?', ar: 'هل ينبغي أن أتصل به؟'),
      (en: 'She should see a doctor.', ar: 'ينبغي أن تزور طبيبا.'),
    ],
    warning: 'should أخف من must: should نصيحة، أما must فإلزام.',
    practice:
        'اكتب 3 نصائح لصديق متعب، ونصيحتين عن الدراسة، و3 أشياء لا ينبغي '
        'فعلها، وسؤالا.',
  ),
  GrammarRule(
    id: 'grammar_a2_16',
    level: Level.a2,
    number: 16,
    title: 'المصدر بـ ing',
    titleEn: 'Gerunds',
    whatIsIt: 'الجيرند هو الفعل مع ing ويعمل كاسم في الجملة.',
    when: [
      'فاعلا للجملة: Swimming is fun.',
      'بعد أفعال مثل enjoy, like, love, hate, finish, stop, mind, avoid.',
      'بعد حرف الجر: good at drawing.',
    ],
    how: [
      'verb + ing → swimming, reading, cooking',
      'enjoy / like / love / hate / finish / mind + verb-ing',
      'preposition + verb-ing: good at drawing | interested in learning',
    ],
    notes: ['التهجئة مثل المضارع المستمر: run → running | make → making.'],
    examples: [
      (en: 'Swimming is fun.', ar: 'السباحة ممتعة.'),
      (en: 'I enjoy reading.', ar: 'أستمتع بالقراءة.'),
      (en: 'She is good at drawing.', ar: 'هي ماهرة في الرسم.'),
      (en: 'He finished eating.', ar: 'انتهى من الأكل.'),
    ],
    warning:
        'خطأ: I enjoy to read. والصحيح: I enjoy reading. بعد enjoy نستخدم ing.',
    practice:
        'اكتب 6 جمل عن هواياتك بكلمات enjoy وlike وlove وgood at، وجملة عن '
        'شيء تكره فعله.',
  ),
  GrammarRule(
    id: 'grammar_a2_17',
    level: Level.a2,
    number: 17,
    title: 'المصدر بـ to',
    titleEn: 'Infinitives',
    whatIsIt:
        'المصدر المقرون بـ to هو to + الفعل الأصلي، ونستعمله بعد بعض الأفعال '
        'والصفات.',
    when: [
      'بعد want, need, hope, plan, decide, learn, would like.',
      'لبيان الغرض: I went to the shop to buy milk.',
      'بعد بعض الصفات: happy to see you.',
    ],
    how: [
      'want / need / hope / plan / decide / learn / would like + to + '
          'base verb',
      'to + base verb (purpose)',
      'adjective + to + base verb',
    ],
    notes: ['بعد can وmust وshould نستخدم الفعل الأصلي بدون to.'],
    examples: [
      (en: 'I want to learn English.', ar: 'أريد أن أتعلم الإنجليزية.'),
      (en: 'She decided to study abroad.', ar: 'قررت أن تدرس في الخارج.'),
      (en: 'I went out to buy bread.', ar: 'خرجت لأشتري خبزا.'),
      (en: "I'm happy to see you.", ar: 'يسعدني رؤيتك.'),
    ],
    warning:
        'خطأ: I want go. والصحيح: I want to go. وخطأ: I can to go. والصحيح: '
        'I can go.',
    practice:
        'اكتب 5 جمل عن خططك وأهدافك بـ want / need / plan / hope / decide، '
        'وجملتين بغرض.',
  ),
  GrammarRule(
    id: 'grammar_a2_18',
    level: Level.a2,
    number: 18,
    title: 'المضارع التام',
    titleEn: 'Present Perfect (Basic)',
    whatIsIt:
        'المضارع التام يربط الماضي بالحاضر، فنهتم بالنتيجة أو بالخبرة لا بوقت '
        'الحدث.',
    when: [
      'للخبرات: Have you ever visited Makkah?',
      'لحدث انتهى حديثا وله أثر الآن: I have just finished.',
      'مع already, yet, ever, never, just.',
    ],
    how: [
      'have / has + past participle',
      "(-) haven't / hasn't + past participle",
      '(?) Have / Has + subject + past participle?',
    ],
    notes: [
      'التصريف الثالث: regular +ed | go → gone | see → seen | eat → eaten | '
          'do → done | write → written.',
    ],
    examples: [
      (en: 'I have visited Makkah.', ar: 'زرت مكة. (خبرة)'),
      (en: 'She has never eaten sushi.', ar: 'هي لم تأكل السوشي قط.'),
      (
        en: 'Have you ever tried Korean food?',
        ar: 'هل جربتم الأكل الكوري من قبل؟',
      ),
      (en: 'I have just finished my homework.', ar: 'أنهيت واجبي للتو.'),
    ],
    warning:
        'خطأ: I have seen him yesterday. والصحيح: I saw him yesterday. مع '
        'وقت محدد في الماضي نستخدم الماضي البسيط.',
    practice:
        'اكتب 5 خبرات حياتية بـ have، وجملتين بـ never، و3 أسئلة بـ '
        'Have you ever.',
  ),
  GrammarRule(
    id: 'grammar_a2_19',
    level: Level.a2,
    number: 19,
    title: 'جمل الوصل',
    titleEn: 'Basic Relative Clauses',
    whatIsIt: 'جملة الوصل تعطي معلومة إضافية عن الاسم وتبدأ بكلمة ربط.',
    when: [
      'who للأشخاص.',
      'which للأشياء.',
      'that للأشخاص والأشياء.',
      'where للأماكن.',
    ],
    how: [
      'person + who + verb → the girl who lives next door',
      'thing + which / that → the book which I bought',
      'place + where → the café where we met',
    ],
    notes: ['لا نكرر الضمير بعد who أو which.'],
    examples: [
      (
        en: 'The girl who lives next door is my friend.',
        ar: 'الفتاة التي تسكن بجوارنا صديقتي.',
      ),
      (
        en: 'This is the book which I bought.',
        ar: 'هذا هو الكتاب الذي اشتريته.',
      ),
      (
        en: 'That is the café where we met.',
        ar: 'ذلك هو المقهى الذي التقينا فيه.',
      ),
      (
        en: 'I know a teacher that speaks Korean.',
        ar: 'أعرف معلمة تتحدث الكورية.',
      ),
    ],
    warning: 'خطأ: The man who he lives here. والصحيح: The man who lives here.',
    practice:
        'اكتب 6 جمل تصف فيها شخصا وكتابا ومكانا بـ who وwhich وthat وwhere.',
  ),
];
