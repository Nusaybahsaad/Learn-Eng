import '../domain/sentence_starter.dart';

const _a = 'A1–A2';
const _b1 = 'B1';
const _bc = 'B2–C1';

TemplateStep _step(String en, String ar, String a, String b, String c) =>
    TemplateStep(
      titleEn: en,
      titleAr: ar,
      options: [(tag: _a, text: a), (tag: _b1, text: b), (tag: _bc, text: c)],
    );

/// The 10 extra templates of the guide.
final starterTemplates = <StarterTemplate>[
  StarterTemplate(
    number: 1,
    titleEn: 'The 60-Second Answer',
    titleAr: 'إجابة الدقيقة الواحدة',
    use: TemplateUse.speaking,
    when:
        'لأي سؤال تتحدث فيه عن رأيك: في الاختبارات، المقابلات، والمحادثات '
        'اليومية.',
    how:
        'جهز جملة واحدة لكل خطوة، ثم تحدث بالترتيب نفسه. غير الفكرة كل يوم '
        'واحتفظ بالهيكل.',
    steps: [
      _step(
        'Opinion',
        'رأيك',
        'I think…',
        'In my opinion, …',
        'From my perspective, …',
      ),
      _step(
        'Reason',
        'السبب',
        'I like it because…',
        'The main reason is…',
        'The main reason for this is…',
      ),
      _step(
        'Example',
        'مثال',
        'For example, …',
        'A good example is…',
        'A good example of this is…',
      ),
      _step(
        'Extra idea',
        'فكرة إضافية',
        'Also, …',
        'What’s more, …',
        'Furthermore, …',
      ),
      _step(
        'Ending',
        'الخاتمة',
        'That’s why…',
        'To sum up, …',
        'All in all, …',
      ),
    ],
  ),
  StarterTemplate(
    number: 2,
    titleEn: 'Describe a Person, Place or Thing',
    titleAr: 'وصف شخص أو مكان أو شيء',
    use: TemplateUse.both,
    when: 'عند وصف صورة، مكان زرته، صديق، منتج أو أي شيء يُطلب منك وصفه.',
    how: 'ابدأ بالتعريف العام ثم الشكل والتفاصيل، واختم برأيك الشخصي.',
    steps: [
      _step(
        'What is it?',
        'ما هو؟',
        'It is…',
        'It’s known for…',
        'What sets… apart from… is…',
      ),
      _step(
        'How does it look?',
        'كيف يبدو؟',
        'It looks…',
        'It reminds me of…',
        'What I find particularly interesting is…',
      ),
      _step(
        'Details',
        'التفاصيل',
        'It has a lot of…',
        'One of the most important features is…',
        'One thing worth mentioning is…',
      ),
      _step(
        'Your opinion',
        'رأيك فيه',
        'The best thing about it is…',
        'What makes it special is…',
        'What appeals to me most is…',
      ),
      _step(
        'Ending',
        'الخاتمة',
        'I like it because…',
        'That’s why I believe…',
        'Taking everything into account, …',
      ),
    ],
  ),
  StarterTemplate(
    number: 3,
    titleEn: 'Tell a Story',
    titleAr: 'سرد قصة أو تجربة',
    use: TemplateUse.both,
    when: 'عند الحديث عن موقف حدث لك، رحلة، أو تجربة مرت بك.',
    how:
        'رتب الأحداث زمنيا: متى، ماذا حدث، نقطة التحول، النهاية، ثم ما '
        'تعلمته.',
    steps: [
      _step(
        'Setting',
        'الزمان والمكان',
        'Last week, I…',
        'A few years ago, …',
        'It all started when…',
      ),
      _step(
        'What happened',
        'ماذا حدث',
        'I went to…',
        'What happened was…',
        'What happened next was…',
      ),
      _step(
        'Turning point',
        'نقطة التحول',
        'After that, I…',
        'After a while, …',
        'The turning point came when…',
      ),
      _step(
        'Ending',
        'النهاية',
        'I had a great time…',
        'In the end, …',
        'Eventually, …',
      ),
      _step(
        'Feeling or lesson',
        'الشعور أو الدرس',
        'I enjoyed…',
        'I learned a lot from…',
        'This experience taught me that…',
      ),
    ],
  ),
  StarterTemplate(
    number: 4,
    titleEn: 'Compare Two Options and Decide',
    titleAr: 'مقارنة خيارين واتخاذ قرار',
    use: TemplateUse.both,
    when:
        'عند الاختيار بين مدينتين، وظيفتين، طريقتين للدراسة، أو أي سؤال '
        'يبدأ بـ «أيهما تفضل؟».',
    how: 'قدم الخيارين، قارن بينهما، ثم اختر واحدا مع سبب.',
    steps: [
      _step(
        'Introduce both',
        'قدم الخيارين',
        'I like … more than…',
        'Compared to…',
        'Compared with…',
      ),
      _step(
        'Similarities',
        'أوجه التشابه',
        'They are similar.',
        'Both … and…',
        'There are similarities between…',
      ),
      _step(
        'Differences',
        'أوجه الاختلاف',
        '… is different from…',
        'Unlike…',
        'The main difference between… and… is…',
      ),
      _step(
        'Advantages',
        'المزايا',
        '… is better than…',
        'The good thing about … is…',
        'One major advantage is…',
      ),
      _step(
        'Decide',
        'القرار',
        'I prefer … to…',
        'I would choose … because…',
        'If I had to choose, I’d…',
      ),
    ],
  ),
  StarterTemplate(
    number: 5,
    titleEn: 'Discussion: Agree, Disagree, Clarify',
    titleAr: 'نقاش: الاتفاق والاختلاف والتوضيح',
    use: TemplateUse.speaking,
    when: 'في نقاش مع زميل أو معلم، أو في الجزء التفاعلي من اختبار المحادثة.',
    how:
        'ابدأ بتفاعل قصير مع كلام الطرف الآخر، ثم أعلن موقفك، ثم أضف '
        'فكرتك.',
    steps: [
      _step(
        'React',
        'تفاعل',
        'That’s interesting.',
        'That’s a good point.',
        'That’s a valid point.',
      ),
      _step(
        'Agree',
        'وافق',
        'I agree.',
        'I completely agree.',
        'I couldn’t agree more.',
      ),
      _step(
        'Disagree politely',
        'اختلف بلباقة',
        'I don’t agree.',
        'I’m not sure I agree.',
        'I see your point, but…',
      ),
      _step(
        'Ask for clarity',
        'اطلب التوضيح',
        'What do you think?',
        'Could you explain what you mean?',
        'Could you elaborate on that?',
      ),
      _step(
        'Add your idea',
        'أضف فكرتك',
        'I think…',
        'I’d also like to mention…',
        'I’d like to build on that point.',
      ),
    ],
  ),
  StarterTemplate(
    number: 6,
    titleEn: 'Paragraph Builder',
    titleAr: 'بناء فقرة',
    use: TemplateUse.writing,
    when: 'لأي فقرة كتابية: واجب، تعليق، أو جزء من مقال.',
    how: 'جملة لكل خطوة، ثم اربطها لتصبح فقرة من 5 إلى 8 جمل.',
    steps: [
      _step(
        'Topic sentence',
        'جملة الفكرة',
        'My favourite … is…',
        'One thing I love about … is…',
        'One of the main reasons why… is that…',
      ),
      _step(
        'Explain',
        'اشرح',
        'This is because…',
        'This means that…',
        'What I mean by this is…',
      ),
      _step(
        'Example',
        'مثال',
        'For example, …',
        'For instance, …',
        'A clear example would be…',
      ),
      _step(
        'Extra point',
        'فكرة إضافية',
        'Also, …',
        'In addition, …',
        'Moreover, …',
      ),
      _step('Closing', 'خاتمة', 'That’s why…', 'To sum up, …', 'Overall, …'),
    ],
  ),
  StarterTemplate(
    number: 7,
    titleEn: 'Opinion Essay',
    titleAr: 'مقال رأي',
    use: TemplateUse.writing,
    when: 'عند الكتابة عن موضوع جدلي أو سؤال يطلب منك أن تُبدي رأيك وتدعمه.',
    how: 'اكتب فقرة لكل خطوة (أو جملتين لكل خطوة في المستويات الأولى).',
    steps: [
      _step(
        'Introduction',
        'المقدمة وموقفك',
        'I think…',
        'In my opinion, …',
        'I would argue that…',
      ),
      _step(
        'Reason 1',
        'السبب الأول',
        'One reason is…',
        'One reason is that…',
        'One of the reasons why… is that…',
      ),
      _step(
        'Reason 2',
        'السبب الثاني',
        'Another reason is…',
        'Another point is…',
        'Another factor to consider is…',
      ),
      _step(
        'The other side',
        'الرأي المخالف',
        'But…',
        'On the other hand, …',
        'Although this may be true, …',
      ),
      _step(
        'Conclusion',
        'الخاتمة',
        'That’s why…',
        'In conclusion, …',
        'All things considered, …',
      ),
    ],
  ),
  const StarterTemplate(
    number: 8,
    titleEn: 'Email or Message',
    titleAr: 'رسالة أو بريد إلكتروني',
    use: TemplateUse.writing,
    when: 'لرسالة لصديق (غير رسمية) أو لمعلم أو شركة (رسمية).',
    how:
        'اختر العمود المناسب (غير رسمي أو رسمي) وأكمل كل خطوة بسطر أو '
        'سطرين.',
    steps: [
      TemplateStep(
        titleEn: 'Opening',
        titleAr: 'البداية',
        options: [
          (tag: 'غير رسمي', text: 'Hi …, / Hello …,'),
          (tag: 'رسمي', text: 'Dear Mr / Ms …,'),
        ],
      ),
      TemplateStep(
        titleEn: 'Reason for writing',
        titleAr: 'سبب الكتابة',
        options: [
          (tag: 'غير رسمي', text: 'I’m writing to…'),
          (tag: 'رسمي', text: 'I am writing to…'),
        ],
      ),
      TemplateStep(
        titleEn: 'Details or request',
        titleAr: 'التفاصيل أو الطلب',
        options: [
          (tag: 'غير رسمي', text: 'Could you…? / Can you…?'),
          (tag: 'رسمي', text: 'I would be grateful if you could…'),
        ],
      ),
      TemplateStep(
        titleEn: 'Closing line',
        titleAr: 'جملة الختام',
        options: [
          (tag: 'غير رسمي', text: 'Let me know what you think.'),
          (tag: 'رسمي', text: 'I look forward to hearing from you.'),
        ],
      ),
      TemplateStep(
        titleEn: 'Sign-off',
        titleAr: 'التوقيع',
        options: [
          (tag: 'غير رسمي', text: 'Best wishes, / See you soon,'),
          (tag: 'رسمي', text: 'Yours sincerely, / Kind regards,'),
        ],
      ),
    ],
  ),
  StarterTemplate(
    number: 9,
    titleEn: 'Problem and Solution',
    titleAr: 'مشكلة وحل',
    use: TemplateUse.writing,
    when:
        'عند الكتابة عن مشكلة اجتماعية أو شخصية، أو في أسئلة «ما المشكلة '
        'وما الحل؟».',
    how: 'ابدأ بالمشكلة وسببها وأثرها، ثم قدم الحل، واختم بتوصية.',
    steps: [
      _step(
        'The problem',
        'المشكلة',
        'I have a problem with…',
        'One problem is…',
        'One of the main problems is…',
      ),
      _step(
        'The cause',
        'السبب',
        'This is because…',
        'This is mainly due to…',
        'This can be traced back to…',
      ),
      _step(
        'The effect',
        'الأثر',
        'That’s why…',
        'As a result, …',
        'Consequently, …',
      ),
      _step(
        'The solution',
        'الحل',
        'You should…',
        'A possible solution is…',
        'One possible solution would be…',
      ),
      _step(
        'Recommendation',
        'التوصية',
        'I hope…',
        'I think we should…',
        'A more effective approach would be to…',
      ),
    ],
  ),
  const StarterTemplate(
    number: 10,
    titleEn: 'Describing Trends and Changes',
    titleAr: 'وصف الاتجاهات والتغيرات',
    use: TemplateUse.writing,
    when:
        'عند وصف رسم بياني أو ظاهرة تتغير مع الزمن، ولأسئلة المقالات من '
        'مستوى B1 فما فوق.',
    how: 'صف الاتجاه العام، ثم الارتفاع والانخفاض، ثم السبب والتوقع.',
    steps: [
      TemplateStep(
        titleEn: 'Introduce the trend',
        titleAr: 'قدم الاتجاه',
        options: [
          (tag: 'B1', text: 'These days, …'),
          (tag: 'B2', text: 'There has been a growing interest in…'),
          (tag: 'C1', text: 'There has been a marked increase in…'),
        ],
      ),
      TemplateStep(
        titleEn: 'Increase',
        titleAr: 'الارتفاع',
        options: [
          (tag: 'B1', text: 'Compared to the past, …'),
          (tag: 'B2', text: 'There has been a significant rise in…'),
          (tag: 'C1', text: 'There has been a gradual shift towards…'),
        ],
      ),
      TemplateStep(
        titleEn: 'Decrease',
        titleAr: 'الانخفاض',
        options: [
          (tag: 'B1', text: 'Over time, …'),
          (tag: 'B2', text: 'There has been a gradual decline in…'),
          (tag: 'C1', text: 'This reflects a broader shift in…'),
        ],
      ),
      TemplateStep(
        titleEn: 'Reason',
        titleAr: 'السبب',
        options: [
          (tag: 'B1', text: 'Things have changed because…'),
          (tag: 'B2', text: 'This is largely because…'),
          (tag: 'C1', text: 'This can largely be attributed to…'),
        ],
      ),
      TemplateStep(
        titleEn: 'Prediction',
        titleAr: 'التوقع',
        options: [
          (tag: 'B1', text: 'I guess…'),
          (tag: 'B2', text: 'This trend is likely to continue.'),
          (tag: 'C1', text: 'The trend appears to be…'),
        ],
      ),
    ],
  ),
];
