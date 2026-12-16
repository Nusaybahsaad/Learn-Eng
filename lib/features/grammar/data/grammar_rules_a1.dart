import '../../../core/enums/level.dart';
import '../domain/grammar_rule.dart';

/// Level A1 – 28 rules: from the alphabet to simple sentences.
const grammarRulesA1 = <GrammarRule>[
  GrammarRule(
    id: 'grammar_a1_01',
    level: Level.a1,
    number: 1,
    title: 'الأبجدية',
    titleEn: 'Alphabet',
    whatIsIt:
        'الأبجدية الإنجليزية فيها 26 حرفا: 5 حروف علة (A E I O U) و21 حرفا '
        'ساكنا. لكل حرف شكل كبير وشكل صغير.',
    when: [
      'عند تهجئة اسمك أو بريدك الإلكتروني للآخرين.',
      'عند قراءة كلمة جديدة ومعرفة كيف تنطق.',
      'عند الترتيب الأبجدي مثل القواميس وقوائم الأسماء.',
    ],
    how: [
      'A a  B b  C c  D d  E e  F f  G g  H h  I i  J j  K k  L l  M m',
      'N n  O o  P p  Q q  R r  S s  T t  U u  V v  W w  X x  Y y  Z z',
    ],
    notes: [
      'حروف العلة: A, E, I, O, U، وما بقي حروف ساكنة.',
      'اسم الحرف يختلف عن صوته: الحرف C اسمه «سي» وصوته /k/ في كلمة cat.',
    ],
    examples: [
      (en: 'My name is Nene: N-E-N-E.', ar: 'اسمي نيني، وتهجئته N-E-N-E.'),
      (en: 'Cat is C-A-T.', ar: 'كلمة cat تتهجى C-A-T.'),
      (en: 'The vowels are A, E, I, O, U.', ar: 'حروف العلة هي A, E, I, O, U.'),
      (en: 'B is for book.', ar: 'الحرف B لكلمة book.'),
    ],
    warning:
        'كلمة phone تبدأ بحرف P لكن صوتها /f/. لا يكفي الاعتماد على الحرف '
        'وحده، فنسمع الكلمة ثم نقلد نطقها.',
    practice:
        'اكتب الحروف كبيرة وصغيرة، ثم تهجَّ اسمك الكامل و5 كلمات تحبها حرفا '
        'حرفا.',
  ),
  GrammarRule(
    id: 'grammar_a1_02',
    level: Level.a1,
    number: 2,
    title: 'الحروف الكبيرة',
    titleEn: 'Capitalization',
    whatIsIt:
        'نكتب بعض الكلمات بحرف أول كبير (Capital Letter) حسب قواعد ثابتة، '
        'والخطأ فيها شائع عند المبتدئين.',
    when: [
      'أول حرف في الجملة.',
      'الضمير I دائما كبير.',
      'الأسماء الخاصة: الأشخاص والمدن والدول واللغات والجنسيات.',
      'أيام الأسبوع والأشهر والأعياد.',
      'الكلمات المهمة في العناوين.',
    ],
    how: ['Sentence start: This is a book.', 'Always: I am happy.'],
    notes: [
      'الفصول (summer, winter) والجهات (north) تُكتب صغيرة ما لم تبدأ الجملة.',
      'الأيام والأشهر كبيرة: Monday, July.',
    ],
    examples: [
      (en: 'She lives in Jeddah.', ar: 'هي تسكن في جدة.'),
      (en: 'I speak Arabic and English.', ar: 'أنا أتكلم العربية والإنجليزية.'),
      (en: 'My birthday is in March.', ar: 'عيد ميلادي في مارس.'),
      (en: 'We study on Sunday.', ar: 'ندرس يوم الأحد.'),
    ],
    warning: 'خطأ: i am from saudi arabia. والصحيح: I am from Saudi Arabia.',
    practice:
        'اكتب 3 جمل بحروف صغيرة عمدا ثم صححها بالحروف الكبيرة، وبعدها اكتب '
        '4 جمل جديدة فيها اسم مدينة ويوم وشهر.',
  ),
  GrammarRule(
    id: 'grammar_a1_03',
    level: Level.a1,
    number: 3,
    title: 'علامات الترقيم',
    titleEn: 'Punctuation',
    whatIsIt:
        'علامات الترقيم تُظهر نهاية الجملة ونوعها وتفصل بين الأفكار والكلمات.',
    when: [
      'النقطة . في نهاية الجملة الخبرية.',
      'علامة الاستفهام ? في نهاية السؤال.',
      'علامة التعجب ! للانفعال أو التأكيد.',
      'الفاصلة , للفصل بين عناصر قائمة أو بعد كلمة افتتاحية.',
      "الفاصلة العليا ' للاختصار (I'm) والملكية (Sara's bag).",
    ],
    how: [
      ". period   ? question mark   ! exclamation mark   , comma   ' apostrophe",
    ],
    notes: [
      'لا نترك مسافة قبل العلامة ونترك مسافة بعدها.',
      'في القوائم نفصل بفاصلة، وقبل and الأخيرة يمكن وضع فاصلة.',
    ],
    examples: [
      (en: 'I like tea.', ar: 'أحب الشاي.'),
      (en: 'Do you like tea?', ar: 'هل تحبون الشاي؟'),
      (en: "Wow, that's great!", ar: 'رائع، هذا ممتاز!'),
      (en: 'I have a pen, a book, and a bag.', ar: 'عندي قلم وكتاب وحقيبة.'),
    ],
    warning:
        'في الإنجليزية تأتي الفاصلة والنقطة ملاصقتين للكلمة السابقة، ولا '
        'نستعمل الفاصلة العربية «،».',
    practice:
        'اكتب جملة عادية وسؤالا وجملة تعجب، ثم جملة فيها قائمة من 3 أشياء، '
        "ثم جملة فيها اختصار مثل I'm أو it's.",
  ),
  GrammarRule(
    id: 'grammar_a1_04',
    level: Level.a1,
    number: 4,
    title: 'الأرقام',
    titleEn: 'Numbers',
    whatIsIt:
        'نستخدم الأعداد الأصلية (one, two) للعد، والأعداد الترتيبية '
        '(first, second) للترتيب.',
    when: [
      'العمر والسعر ورقم الهاتف والساعة.',
      'عد الأشياء والأشخاص.',
      'الترتيب والتواريخ: the first, the second.',
    ],
    how: [
      '1 one  2 two  3 three  4 four  5 five',
      '6 six  7 seven  8 eight  9 nine  10 ten',
      '11 eleven  12 twelve  13 thirteen ... 19 nineteen',
      '20 twenty  30 thirty  40 forty  50 fifty ... 100 one hundred',
    ],
    notes: [
      'الأعداد من 13 إلى 19 تنتهي بـ teen، والعشرات تنتهي بـ ty.',
      'الترتيبية: first, second, third, fourth, fifth ... وتنتهي غالبا بـ th.',
    ],
    examples: [
      (en: 'I am twenty years old.', ar: 'عمري عشرون سنة.'),
      (en: 'There are seven days in a week.', ar: 'في الأسبوع سبعة أيام.'),
      (en: 'This is my third book.', ar: 'هذا كتابي الثالث.'),
      (en: 'The price is fifty riyals.', ar: 'السعر خمسون ريالا.'),
    ],
    warning:
        'الفرق في النطق: thirteen (التشديد على آخر الكلمة) وthirty (التشديد '
        'على أولها).',
    practice:
        'اكتب بالأحرف: عمرك ورقم منزلك وسعر شيء اشتريته وترتيبك في عائلتك، '
        'ثم اكتب الأعداد من 1 إلى 20 بالإنجليزية.',
  ),
  GrammarRule(
    id: 'grammar_a1_05',
    level: Level.a1,
    number: 5,
    title: 'أدوات التنكير والتعريف',
    titleEn: 'Articles (a, an, the)',
    whatIsIt:
        'تأتي a وan قبل الاسم المفرد الذي نذكره لأول مرة أو غير المحدد، وتأتي '
        'the قبل شيء محدد معروف للطرفين.',
    when: [
      'a قبل صوت ساكن، وan قبل صوت علة.',
      'the عندما يعرف السامع أي شيء تقصد.',
      'بدون أداة مع الأسماء الجمع أو غير المعدودة عند الكلام العام.',
    ],
    how: [
      'a + consonant sound: a book, a university',
      'an + vowel sound: an apple, an hour',
      'the + specific thing: the book on the table',
    ],
    notes: [
      'المهم الصوت لا الحرف: an hour (الـ h صامتة) وa university (يبدأ بصوت y).',
      'لا نضع a/an قبل الجمع: books وليس a books.',
    ],
    examples: [
      (en: 'I have a cat.', ar: 'عندي قطة.'),
      (en: 'She eats an apple every day.', ar: 'هي تأكل تفاحة كل يوم.'),
      (en: 'The cat is black.', ar: 'القطة سوداء. (قطة معينة)'),
      (en: 'It takes an hour.', ar: 'يستغرق ساعة.'),
    ],
    warning:
        'نستعمل the مع الشيء الفريد: the sun, the moon، ولا نستعملها مع أسماء '
        'الأشخاص ومعظم الدول.',
    practice:
        'اكتب 6 جمل عن أشياء في غرفتك: 3 فيها a/an و3 فيها the، ثم ضع خطا '
        'تحت الأداة في كل جملة.',
  ),
  GrammarRule(
    id: 'grammar_a1_06',
    level: Level.a1,
    number: 6,
    title: 'ضمائر الفاعل',
    titleEn: 'Subject Pronouns',
    whatIsIt: 'ضمائر الفاعل تحل محل الاسم الذي يقوم بالفعل وتأتي قبل الفعل.',
    when: [
      'لتجنب تكرار الاسم نفسه.',
      'لا يمكن حذفها في الإنجليزية كما نفعل في العربية.',
    ],
    how: ['I | you | he | she | it | we | they'],
    notes: [
      'I أنا، you أنت وأنتم، he هو، she هي، it للأشياء والحيوان، we نحن، '
          'they هم وهن.',
      'ضمير you يصلح للمفرد والجمع، المذكر والمؤنث.',
      'ضمير it للأشياء والحيوانات والطقس: It is cold.',
    ],
    examples: [
      (en: 'I am a student.', ar: 'أنا طالب/ة.'),
      (en: 'She works in Makkah.', ar: 'هي تعمل في مكة.'),
      (en: 'They play football.', ar: 'هم يلعبون كرة القدم.'),
      (en: 'It is a big house.', ar: 'إنه بيت كبير.'),
    ],
    warning:
        'خطأ: Is a good teacher. والصحيح: She is a good teacher. الجملة '
        'الإنجليزية تحتاج فاعلا دائما.',
    practice:
        'حوّل هذه الأسماء إلى ضمائر: Sara، my brothers، the book، you and I، '
        'Ali and Sara، ثم اكتب 5 جمل تبدأ بضمائر مختلفة.',
  ),
  GrammarRule(
    id: 'grammar_a1_07',
    level: Level.a1,
    number: 7,
    title: 'ضمائر المفعول',
    titleEn: 'Object Pronouns',
    whatIsIt:
        'ضمائر المفعول تأتي بعد الفعل أو بعد حرف الجر وتدل على من يقع عليه '
        'الفعل.',
    when: [
      'بعد الفعل: She knows me.',
      'بعد حرف الجر: This gift is for them.',
      'بدل تكرار اسم المفعول.',
    ],
    how: [
      'I → me | you → you | he → him | she → her',
      'it → it | we → us | they → them',
    ],
    notes: ['الترتيب: فاعل + فعل + ضمير المفعول.'],
    examples: [
      (en: 'She knows me.', ar: 'هي تعرفني.'),
      (en: 'I help them every day.', ar: 'أساعدهم كل يوم.'),
      (en: 'Call him now.', ar: 'اتصلوا به الآن.'),
      (en: 'This gift is for us.', ar: 'هذه الهدية لنا.'),
    ],
    warning:
        'خطأ: Me like coffee. والصحيح: I like coffee. ضمير المفعول لا يأتي '
        'فاعلا.',
    practice:
        'اكتب 6 جمل تستبدل فيها الاسم بضمير مفعول، مثل: I see Sara → '
        'I see her.',
  ),
  GrammarRule(
    id: 'grammar_a1_08',
    level: Level.a1,
    number: 8,
    title: 'صفات الملكية',
    titleEn: 'Possessive Adjectives',
    whatIsIt: 'صفات الملكية تأتي قبل الاسم لتبيّن لمن يعود.',
    when: [
      'لقول إن الشيء يخص شخصا: my book.',
      'للحديث عن العائلة والأشياء والعمل.',
    ],
    how: [
      'my | your | his | her | its | our | their',
      'possessive adjective + noun: my bag, her name',
    ],
    notes: ['تتغير حسب المالك لا حسب الشيء المملوك.'],
    examples: [
      (en: 'This is my bag.', ar: 'هذه حقيبتي.'),
      (en: 'Her name is Lina.', ar: 'اسمها لينا.'),
      (en: 'We love our teacher.', ar: 'نحب معلمنا.'),
      (en: 'Their house is big.', ar: 'بيتهم كبير.'),
    ],
    warning:
        "its ملكية بدون فاصلة، أما it's فتعني it is. ولا نقول his name's "
        'للملكية.',
    practice:
        'اكتب 6 جمل عن عائلتك وأغراضك باستخدام my, your, his, her, our, their.',
  ),
  GrammarRule(
    id: 'grammar_a1_09',
    level: Level.a1,
    number: 9,
    title: 'ضمائر الملكية',
    titleEn: 'Possessive Pronouns',
    whatIsIt:
        'ضمائر الملكية تغني عن ذكر الاسم بعدها لأنها تحمل معنى الملكية والشيء '
        'معا.',
    when: [
      'حين يكون الشيء مفهوما ولا نريد تكراره.',
      'للإجابة عن سؤال ‎Whose...?',
    ],
    how: [
      'mine | yours | his | hers | ours | theirs',
      'my book = mine | your bag = yours',
    ],
    notes: ["لا نضع اسما بعدها ولا نضيف 's."],
    examples: [
      (en: 'This book is mine.', ar: 'هذا الكتاب لي.'),
      (en: 'Is that pen yours?', ar: 'هل ذلك القلم لك؟'),
      (en: 'The red bag is hers.', ar: 'الحقيبة الحمراء لها.'),
      (en: 'The house is ours.', ar: 'البيت لنا.'),
    ],
    warning:
        'خطأ: This is mine book. والصحيح: This is my book / This book is mine.',
    practice:
        'حوّل كل جملة: This is my pen → This pen is mine، ثم اكتب 6 جمل '
        'مختلفة بالطريقة نفسها.',
  ),
  GrammarRule(
    id: 'grammar_a1_10',
    level: Level.a1,
    number: 10,
    title: 'أسماء الإشارة',
    titleEn: 'Demonstratives',
    whatIsIt:
        'نستخدم this / that / these / those للإشارة إلى شيء قريب أو بعيد، '
        'مفرد أو جمع.',
    when: [
      'this / these للقريب مني.',
      'that / those للبعيد عني.',
      'this وthat للمفرد، these وthose للجمع.',
    ],
    how: [
      'near: this (singular) | these (plural)',
      'far: that (singular) | those (plural)',
    ],
    notes: ['بعد الإشارة يأتي الاسم أو الفعل is/are.'],
    examples: [
      (en: 'This is my phone.', ar: 'هذا هاتفي. (قريب)'),
      (en: 'That is a tall building.', ar: 'ذلك مبنى طويل. (بعيد)'),
      (en: 'These are my friends.', ar: 'هؤلاء أصدقائي.'),
      (en: 'Those shoes are nice.', ar: 'تلك الأحذية جميلة.'),
    ],
    warning: 'this/that مع المفرد فقط: this books خطأ، والصحيح these books.',
    practice:
        'ضع أشياء قريبة وأخرى بعيدة أمامك، ثم اكتب 6 جمل تصفها باستخدام '
        'الكلمات الأربع.',
  ),
  GrammarRule(
    id: 'grammar_a1_11',
    level: Level.a1,
    number: 11,
    title: 'المفرد والجمع',
    titleEn: 'Singular and Plural Nouns',
    whatIsIt:
        'الاسم المفرد يدل على واحد، والجمع يدل على أكثر من واحد، وغالبا نضيف s.',
    when: [
      'عند الحديث عن أكثر من شيء.',
      'بعد الأعداد: two books.',
      'مع these وthose.',
    ],
    how: [
      '+s: book → books',
      's, x, ch, sh → +es: box → boxes, watch → watches',
      'consonant + y → ies: city → cities',
      'f / fe → ves: knife → knives',
    ],
    notes: [
      'جموع شاذة: man → men | woman → women | child → children | '
          'foot → feet | person → people.',
    ],
    examples: [
      (en: 'I have two books.', ar: 'عندي كتابان.'),
      (en: 'There are three boxes.', ar: 'هناك ثلاثة صناديق.'),
      (en: 'The children are happy.', ar: 'الأطفال سعداء.'),
      (en: 'Many people like tea.', ar: 'كثير من الناس يحبون الشاي.'),
    ],
    warning:
        'خطأ: two childs. والصحيح: two children. تُحفظ الجموع الشاذة كأنها '
        'كلمات مستقلة.',
    practice:
        'اكتب جمع 10 كلمات من عندك (منها 3 شاذة)، ثم اكتب 4 جمل تستخدم فيها '
        'جموعا.',
  ),
  GrammarRule(
    id: 'grammar_a1_12',
    level: Level.a1,
    number: 12,
    title: 'المعدود وغير المعدود',
    titleEn: 'Countable and Uncountable Nouns',
    whatIsIt:
        'الاسم المعدود نستطيع عده (one book, two books)، وغير المعدود لا نعده '
        'مباشرة (water, rice).',
    when: [
      'مع المعدود نستخدم a/an والأرقام والجمع.',
      'مع غير المعدود نستخدم some وmuch وأوعية القياس: a glass of water.',
      'غير المعدود لا يأخذ s ويأخذ فعلا مفردا.',
    ],
    how: [
      'countable: a book, two books, many books',
      'uncountable: water, rice, milk, money, homework, information, advice',
    ],
    notes: [
      'لعد غير المعدود نستعين بمقياس: a cup of tea | a piece of advice | '
          'a bottle of water.',
    ],
    examples: [
      (en: 'I have three books.', ar: 'عندي ثلاثة كتب.'),
      (en: 'I need some water.', ar: 'أحتاج قليلا من الماء.'),
      (en: 'She has a lot of homework.', ar: 'عندها واجبات كثيرة.'),
      (en: 'Rice is cheap.', ar: 'الأرز رخيص.'),
    ],
    warning:
        'خطأ: informations، advices، homeworks. هذه كلها غير معدودة في '
        'الإنجليزية ولا تأخذ s.',
    practice:
        'صنّف 12 كلمة إلى معدود وغير معدود في عمودين، ثم اكتب 4 جمل: اثنتان '
        'بمعدود واثنتان بغير معدود.',
  ),
  GrammarRule(
    id: 'grammar_a1_13',
    level: Level.a1,
    number: 13,
    title: 'الصفات',
    titleEn: 'Adjectives',
    whatIsIt:
        'الصفة تصف الاسم وتأتي قبله مباشرة أو بعد فعل to be، ولا تتغير في '
        'الجمع.',
    when: [
      'لوصف الناس والأشياء والأماكن.',
      'قبل الاسم: a beautiful bag.',
      'بعد am/is/are: The bag is beautiful.',
    ],
    how: [
      'a / an + adjective + noun: a big house',
      'subject + be + adjective: The house is big.',
    ],
    notes: ['الصفة لا تأخذ s ولا تتغير مع المؤنث: tall boys, tall girls.'],
    examples: [
      (en: 'She has a beautiful bag.', ar: 'عندها حقيبة جميلة.'),
      (en: 'The bags are expensive.', ar: 'الحقائب غالية.'),
      (en: 'It is a small town.', ar: 'إنها بلدة صغيرة.'),
      (en: 'My teacher is kind.', ar: 'المعلم لطيف.'),
    ],
    warning: 'الصفة قبل الاسم بعكس العربية: a big house وليس a house big.',
    practice:
        'اكتب 6 جمل تصف فيها غرفتك أو مدينتك أو صديقا، ولكل جملة صفتان على '
        'الأقل.',
  ),
  GrammarRule(
    id: 'grammar_a1_14',
    level: Level.a1,
    number: 14,
    title: 'الظروف',
    titleEn: 'Adverbs',
    whatIsIt: 'الظرف (Adverb) يصف الفعل ويبين كيف أو متى أو أين حدث.',
    when: [
      'لبيان طريقة الفعل: quickly, slowly.',
      'لبيان الزمن: today, now.',
      'لبيان المكان: here, there.',
    ],
    how: [
      'adjective + ly: quick → quickly, slow → slowly, careful → carefully',
      'irregular: good → well | fast → fast | hard → hard | late → late',
    ],
    notes: ['غالبا يأتي الظرف بعد الفعل أو بعد المفعول.'],
    examples: [
      (en: 'He runs quickly.', ar: 'هو يجري بسرعة.'),
      (en: 'She speaks English well.', ar: 'هي تتحدث الإنجليزية جيدا.'),
      (en: 'I work hard.', ar: 'أعمل بجد.'),
      (en: 'Please speak slowly.', ar: 'تحدث ببطء من فضلك.'),
    ],
    warning: 'good صفة وwell ظرف: She is a good singer / She sings well.',
    practice:
        'اكتب 6 جمل عن عاداتك وطريقة قيامك بالأشياء مستخدما ظروفا مثل '
        'carefully وwell وquickly.',
  ),
  GrammarRule(
    id: 'grammar_a1_15',
    level: Level.a1,
    number: 15,
    title: 'فعل الكينونة',
    titleEn: 'Verb To Be: Am, Is, Are',
    whatIsIt:
        'يربط فعل to be الفاعل بالصفة أو الاسم أو المكان. في الإنجليزية لا '
        'يمكن حذفه بخلاف العربية.',
    when: [
      'للتعريف بنفسك: I am Nene.',
      'للعمر والجنسية والمهنة.',
      'لوصف الحالة والمكان.',
    ],
    how: [
      'I am | he / she / it is | you / we / they are',
      "(-) I am not | is not (isn't) | are not (aren't)",
      '(?) Am I...? | Is she...? | Are you...?',
    ],
    notes: ["الاختصار: I'm, she's, they're."],
    examples: [
      (en: 'I am a student.', ar: 'أنا طالب/ة.'),
      (en: 'She is tall.', ar: 'هي طويلة.'),
      (en: 'They are not at home.', ar: 'هم ليسوا في البيت.'),
      (en: 'Are you ready?', ar: 'هل أنتم جاهزون؟'),
    ],
    warning: 'خطأ: She tall. والصحيح: She is tall. لا بد من am/is/are.',
    practice:
        'عرّف بنفسك في 4 جمل (الاسم، العمر، المهنة، المدينة)، ثم اكتب جملتين '
        'منفيتين وسؤالين.',
  ),
  GrammarRule(
    id: 'grammar_a1_16',
    level: Level.a1,
    number: 16,
    title: 'عندي وعندها',
    titleEn: 'Have & Has',
    whatIsIt:
        'نستخدم have وhas للتعبير عن الملكية أو الأشياء التي نملكها أو '
        'الخصائص والعائلة.',
    when: [
      'have مع I, you, we, they.',
      'has مع he, she, it.',
      'للملكية والعائلة والمرض الخفيف: have a cold.',
    ],
    how: [
      'I / you / we / they have',
      'he / she / it has',
      "(-) don't have | doesn't have",
      '(?) Do you have...? | Does she have...?',
    ],
    notes: ["بعد doesn't نعود إلى الفعل الأصلي have."],
    examples: [
      (en: 'I have a laptop.', ar: 'عندي حاسوب محمول.'),
      (en: 'She has two sisters.', ar: 'عندها أختان.'),
      (en: "They don't have a car.", ar: 'ليس عندهم سيارة.'),
      (en: 'Does he have a pen?', ar: 'هل عنده قلم؟'),
    ],
    warning: "خطأ: She doesn't has a pen. والصحيح: She doesn't have a pen.",
    practice:
        'اكتب 6 جمل عن ممتلكاتك وممتلكات الأصدقاء، منها جملتان منفيتان وسؤال '
        'واحد.',
  ),
  GrammarRule(
    id: 'grammar_a1_17',
    level: Level.a1,
    number: 17,
    title: 'يوجد',
    titleEn: 'There Is & There Are',
    whatIsIt: 'نستخدم there is وthere are للتعبير عن وجود شيء في مكان.',
    when: [
      'there is مع المفرد وغير المعدود.',
      'there are مع الجمع.',
      'لوصف الغرفة والمدينة والمكان.',
    ],
    how: [
      'There is + a / an / one + singular',
      'There are + plural',
      "(-) There isn't | There aren't",
      '(?) Is there...? | Are there...?',
    ],
    notes: ["الاختصار: there's."],
    examples: [
      (en: 'There is a book on the table.', ar: 'يوجد كتاب على الطاولة.'),
      (en: 'There are three chairs.', ar: 'توجد ثلاثة كراسي.'),
      (en: "There isn't any milk.", ar: 'لا يوجد حليب.'),
      (en: 'Is there a bank near here?', ar: 'هل يوجد بنك قريب؟'),
    ],
    warning:
        'للتعبير عن الوجود لا نقول It has a book on the table بل نستخدم '
        'There is.',
    practice:
        'صف غرفتك أو مدينتك في 6 جمل باستخدام there is وthere are، مع جملة '
        'منفية وسؤال.',
  ),
  GrammarRule(
    id: 'grammar_a1_18',
    level: Level.a1,
    number: 18,
    title: 'المضارع البسيط',
    titleEn: 'Present Simple',
    whatIsIt: 'المضارع البسيط يصف العادات والروتين والحقائق الثابتة.',
    when: [
      'للعادات: I drink tea every day.',
      'للحقائق: The sun rises in the east.',
      'مع كلمات التكرار: always, usually, never, every day.',
    ],
    how: [
      'I / you / we / they + verb',
      'he / she / it + verb + s',
      "(-) don't / doesn't + verb",
      '(?) Do / Does + subject + verb?',
    ],
    notes: [
      'إضافة s: go → goes | watch → watches | study → studies | have → has.',
    ],
    examples: [
      (en: 'I wake up at six.', ar: 'أستيقظ في السادسة.'),
      (en: 'She works in a bank.', ar: 'هي تعمل في بنك.'),
      (en: "He doesn't drink coffee.", ar: 'هو لا يشرب القهوة.'),
      (en: 'Do you study English?', ar: 'هل تدرسون الإنجليزية؟'),
    ],
    warning:
        "خطأ: She work / He don't like. والصحيح: She works / He doesn't like. "
        'وبعد does يأتي الفعل بدون s.',
    practice:
        'اكتب روتينك اليومي في 6 جمل، ثم جملتين منفيتين عن أشياء لا تفعلها، '
        'وسؤالين.',
  ),
  GrammarRule(
    id: 'grammar_a1_19',
    level: Level.a1,
    number: 19,
    title: 'المضارع المستمر',
    titleEn: 'Present Continuous',
    whatIsIt: 'المضارع المستمر يصف شيئا يحدث الآن أو مؤقتا في هذه الفترة.',
    when: [
      'لما يحدث لحظة الكلام: I am reading now.',
      'لحدث مؤقت: I am studying English this month.',
      'مع كلمات: now, at the moment, today.',
    ],
    how: [
      'am / is / are + verb + ing',
      "(-) I'm not | isn't | aren't + verb + ing",
      '(?) Is she studying...?',
    ],
    notes: [
      'التهجئة: write → writing | run → running | make → making.',
      'أفعال الحالة مثل know وlike وwant لا تأتي غالبا بصيغة ing.',
    ],
    examples: [
      (en: 'I am reading now.', ar: 'أنا أقرأ الآن.'),
      (en: 'She is cooking dinner.', ar: 'هي تطبخ العشاء.'),
      (en: "They aren't playing today.", ar: 'هم لا يلعبون اليوم.'),
      (en: 'Are you studying?', ar: 'هل تذاكرون؟'),
    ],
    warning: 'خطأ: I am knowing the answer. والصحيح: I know the answer.',
    practice:
        'اكتب 6 جمل عما تفعله الآن وما يفعله من حولك، مع جملة منفية وسؤال.',
  ),
  GrammarRule(
    id: 'grammar_a1_20',
    level: Level.a1,
    number: 20,
    title: 'الأمر',
    titleEn: 'Imperatives',
    whatIsIt:
        'فعل الأمر نستعمله للتعليمات والطلبات والنصائح، ولا نذكر فيه الفاعل.',
    when: [
      'لإعطاء تعليمات: Open your book.',
      'للطلب بأدب: Please sit down.',
      "للنهي: Don't be late.",
      "للاقتراح: Let's go.",
    ],
    how: [
      'verb (base form): Open the door.',
      "Don't + verb: Don't run.",
      "Please + verb | Let's + verb",
    ],
    notes: ['الصيغة واحدة للمفرد والجمع.'],
    examples: [
      (en: 'Open the window.', ar: 'افتحوا النافذة.'),
      (en: "Don't forget your keys.", ar: 'لا تنسوا مفاتيحكم.'),
      (en: 'Please sit down.', ar: 'تفضلوا بالجلوس.'),
      (en: "Let's study together.", ar: 'هيا نذاكر معا.'),
    ],
    warning: 'يُستحسن Please لتخفيف حدة الأمر، فالأمر المجرد قد يبدو فظا.',
    practice:
        "اكتب 6 تعليمات لوصفة أو لطريق، ثم 3 جمل نهي، وجملة اقتراح بـ Let's.",
  ),
  GrammarRule(
    id: 'grammar_a1_21',
    level: Level.a1,
    number: 21,
    title: 'أسئلة نعم/لا',
    titleEn: 'Yes/No Questions',
    whatIsIt:
        'أسئلة نعم/لا هي الأسئلة التي إجابتها yes أو no، وتبدأ بفعل مساعد.',
    when: [
      'للتأكد من معلومة.',
      'للحديث البسيط والتعارف.',
      'للإجابة نستعمل إجابات قصيرة.',
    ],
    how: [
      'Be: Are you a student? | Is she here?',
      'Do / Does: Do you like tea? | Does he work?',
      'Can: Can you swim?',
    ],
    notes: [
      "الإجابة القصيرة: Yes, I am. | No, she isn't. | Yes, I do. | "
          "No, he doesn't.",
    ],
    examples: [
      (en: 'Are you tired?', ar: 'هل أنتم متعبون؟'),
      (en: 'Do you like coffee?', ar: 'هل تحبون القهوة؟'),
      (en: 'Does she live here?', ar: 'هل تسكن هنا؟'),
      (en: 'Can you help me?', ar: 'هل تستطيعون مساعدتي؟'),
    ],
    warning:
        'خطأ: Do you are tired? والصحيح: Are you tired? لا نجمع Do مع '
        'am/is/are.',
    practice:
        'اكتب 5 أسئلة نعم/لا لسؤال شخص جديد، مع إجابة قصيرة بجانب كل سؤال.',
  ),
  GrammarRule(
    id: 'grammar_a1_22',
    level: Level.a1,
    number: 22,
    title: 'أسئلة الاستفهام',
    titleEn: 'Wh- Questions',
    whatIsIt: 'أسئلة ‎Wh- تبدأ بكلمة استفهام وتطلب معلومة محددة.',
    when: [
      'What للشيء، Who للشخص، Where للمكان.',
      'When للوقت، Why للسبب، How للطريقة.',
      'Which للاختيار، Whose للملكية.',
    ],
    how: [
      'What | Who | Where | When | Why | How | Which | Whose',
      'Wh-word + do / does / is / are + subject ...?',
    ],
    notes: ['Why تجاب بـ because.'],
    examples: [
      (en: 'What is your name?', ar: 'ما اسمك؟'),
      (en: 'Where do you live?', ar: 'أين تسكنون؟'),
      (en: 'When does the class start?', ar: 'متى يبدأ الدرس؟'),
      (en: 'Why are you happy?', ar: 'لماذا أنتم سعداء؟'),
    ],
    warning:
        'للسؤال عن العمر نقول How old are you?، وللسؤال عن الاسم '
        'What is your name?',
    practice: 'اكتب سؤالا لكل كلمة استفهام (8 أسئلة)، وأجب عن 3 منها.',
  ),
  GrammarRule(
    id: 'grammar_a1_23',
    level: Level.a1,
    number: 23,
    title: 'تكوين السؤال',
    titleEn: 'Question Formation',
    whatIsIt:
        'ترتيب السؤال في الإنجليزية ثابت، وإذا خالفته تصبح الجملة غير صحيحة.',
    when: [
      'كل سؤال يحتاج فعلا مساعدا: do, does, am, is, are, can.',
      'بعد do/does يأتي الفعل الأصلي بدون s.',
      'كلمة الاستفهام تأتي أولا.',
    ],
    how: [
      '(Wh-) + auxiliary + subject + main verb',
      'Where + do + you + live?',
      'What + is + she + doing?',
    ],
    notes: [
      'المضارع البسيط: Do / Does + فعل، ومع to be: Am / Is / Are + subject.',
    ],
    examples: [
      (en: 'Where do you live?', ar: 'أين تسكنون؟'),
      (en: 'What does she study?', ar: 'ماذا تدرس هي؟'),
      (en: 'Is he a teacher?', ar: 'هل هو معلم؟'),
      (en: 'Why are they late?', ar: 'لماذا تأخروا؟'),
    ],
    warning:
        'خطأ: Where you live? / Does she works? والصحيح: Where do you live? / '
        'Does she work?',
    practice:
        'حوّل هذه الجمل إلى أسئلة: She lives in Riyadh. You like tea. '
        'They are happy. He works here، ثم اكتب 4 أسئلة من عندك.',
  ),
  GrammarRule(
    id: 'grammar_a1_24',
    level: Level.a1,
    number: 24,
    title: 'حروف الجر للمكان',
    titleEn: 'Prepositions of Place',
    whatIsIt: 'حروف الجر للمكان تحدد موقع الشيء بالنسبة لشيء آخر.',
    when: [
      'in داخل مكان، on فوق سطح، at عند نقطة.',
      'under تحت، next to بجانب، between بين.',
      'behind خلف، in front of أمام، near قرب.',
    ],
    how: [
      'in the box | on the table | at school | under the chair',
      'next to | between | behind | in front of | near | above',
    ],
    notes: ['at للأماكن العامة كنقطة: at home, at work, at the bus stop.'],
    examples: [
      (en: 'The book is on the table.', ar: 'الكتاب على الطاولة.'),
      (en: 'The cat is under the chair.', ar: 'القطة تحت الكرسي.'),
      (en: 'I am at school.', ar: 'أنا في المدرسة.'),
      (en: 'The bank is next to the cafe.', ar: 'البنك بجانب المقهى.'),
    ],
    warning:
        'نقول in Riyadh (مدينة) لكن at the airport (نقطة)، وتُتعلم الاستعمالات '
        'المشهورة كعبارات.',
    practice:
        'انظر إلى غرفتك واكتب 7 جمل عن أماكن الأشياء، ثم ارسم مخططا صغيرا '
        'وأضف تسمياته.',
  ),
  GrammarRule(
    id: 'grammar_a1_25',
    level: Level.a1,
    number: 25,
    title: 'حروف الجر للزمن',
    titleEn: 'Prepositions of Time',
    whatIsIt: 'نستخدم at وon وin قبل الزمن بحسب نوعه.',
    when: [
      "at مع الساعات: at 7 o'clock، ومع night وnoon.",
      'on مع الأيام والتواريخ: on Friday.',
      'in مع الأشهر والسنوات والفصول وأجزاء اليوم.',
    ],
    how: [
      'at → at 6:30 | at night | at noon',
      'on → on Monday | on 5 May',
      'in → in July | in 2026 | in summer | in the morning',
    ],
    notes: ['الاستثناء: at night لكن in the evening.'],
    examples: [
      (en: 'The class starts at eight.', ar: 'يبدأ الدرس في الثامنة.'),
      (en: 'I study on Sunday.', ar: 'أذاكر يوم الأحد.'),
      (en: 'My birthday is in April.', ar: 'عيد ميلادي في أبريل.'),
      (en: 'We eat dinner in the evening.', ar: 'نتعشى في المساء.'),
    ],
    warning: 'خطأ: in Friday / at March. والصحيح: on Friday / in March.',
    practice:
        'اكتب 6 جمل عن مواعيدك: ساعة الاستيقاظ، يوم الدراسة، شهر ميلادك، '
        'السنة، الفصل المفضل.',
  ),
  GrammarRule(
    id: 'grammar_a1_26',
    level: Level.a1,
    number: 26,
    title: 'أدوات الربط',
    titleEn: 'Basic Conjunctions (and, but, or)',
    whatIsIt: 'أدوات الربط تصل بين كلمتين أو جملتين.',
    when: ['and للإضافة.', 'but للتعارض بين فكرتين.', 'or للاختيار بين أمرين.'],
    how: [
      'and → I like tea and coffee.',
      "but → I like tea, but I don't like coffee.",
      'or → Do you want tea or coffee?',
    ],
    notes: ['قبل but نضع فاصلة عند ربط جملتين كاملتين.'],
    examples: [
      (en: 'I like tea and coffee.', ar: 'أحب الشاي والقهوة.'),
      (en: 'She is tired but happy.', ar: 'هي متعبة لكن سعيدة.'),
      (en: 'Do you want tea or juice?', ar: 'هل تريدون شايا أم عصيرا؟'),
      (en: 'I have a pen and a notebook.', ar: 'معي قلم ودفتر.'),
    ],
    warning:
        'لا نستعمل and مع كل كلمة في القائمة: apples, oranges and bananas.',
    practice: 'اكتب 3 جمل بـ and، و3 جمل بـ but، و3 جمل بـ or عن حياتك.',
  ),
  GrammarRule(
    id: 'grammar_a1_27',
    level: Level.a1,
    number: 27,
    title: 'أستطيع / لا أستطيع',
    titleEn: "Can / Can't",
    whatIsIt: 'نستخدم can للتعبير عن القدرة والإذن والطلب.',
    when: [
      'القدرة: I can swim.',
      'الإذن: Can I open the window?',
      'الطلب: Can you help me?',
    ],
    how: [
      'subject + can + base verb',
      "(-) cannot (can't) + base verb",
      '(?) Can + subject + base verb?',
    ],
    notes: ['can واحدة لكل الضمائر ولا تأخذ s.'],
    examples: [
      (en: 'I can swim.', ar: 'أستطيع السباحة.'),
      (en: "She can't drive.", ar: 'هي لا تستطيع القيادة.'),
      (en: 'Can I sit here?', ar: 'هل يمكنني الجلوس هنا؟'),
      (en: 'Can you speak English?', ar: 'هل تتحدثون الإنجليزية؟'),
    ],
    warning: 'خطأ: He cans / I can to swim. والصحيح: He can swim.',
    practice:
        'اكتب 5 أشياء تستطيع فعلها، و3 أشياء لا تستطيعها، و3 أسئلة بـ Can.',
  ),
  GrammarRule(
    id: 'grammar_a1_28',
    level: Level.a1,
    number: 28,
    title: "الملكية بـ 's",
    titleEn: "Possessive 's",
    whatIsIt: "نضيف 's للاسم لنقول إن الشيء يخص شخصا.",
    when: [
      "مع الأشخاص والحيوانات: Sara's bag.",
      "الجمع المنتهي بـ s نضيف الفاصلة العليا فقط: the students' books.",
      "الجمع الشاذ يأخذ 's: the children's toys.",
    ],
    how: [
      "singular + 's → Sara's bag | my brother's car",
      "plural + ' → the students' books",
      "irregular plural + 's → the children's toys",
    ],
    notes: ['هذه الصيغة تأتي قبل الشيء المملوك.'],
    examples: [
      (en: "This is Sara's bag.", ar: 'هذه حقيبة سارة.'),
      (en: "My brother's car is red.", ar: 'سيارة أخي حمراء.'),
      (en: "The students' books are here.", ar: 'كتب الطلبة هنا.'),
      (en: "The children's room is big.", ar: 'غرفة الأطفال كبيرة.'),
    ],
    warning:
        "قد يكون 's اختصارا لـ is مثل: Sara's happy، ويُفهم المعنى من الجملة.",
    practice:
        'اكتب 6 جمل عن أشياء أفراد عائلتك وأصدقائك، منها جملة بجمع منتهٍ بـ s.',
  ),
];
