import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';

/// Test content for trying the app end to end. Every document has a fixed
/// `seed_` id, so seeding again overwrites instead of duplicating, and
/// [deleteSeedData] removes exactly these documents.
class SeedData {
  SeedData(this._data);

  final DataRepository _data;

  static const _levels = ['beginner', 'a1', 'a2', 'b1', 'b2', 'c1'];

  /// Writes all test documents in one batch (well under the 500-write cap).
  Future<int> seed() async {
    final docs = _allDocs();
    final batch = _data.db.batch();
    for (final MapEntry(key: path, value: data) in docs.entries) {
      batch.set(_data.db.doc(path), {
        ...data,
        'seed': true,
        'createdAt': FieldValue.serverTimestamp(),
        'date': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    return docs.length;
  }

  Future<void> deleteSeedData() async {
    final batch = _data.db.batch();
    for (final path in _allDocs().keys) {
      batch.delete(_data.db.doc(path));
    }
    await batch.commit();
  }

  Map<String, Json> _allDocs() => {
    ..._readingTexts(),
    ..._videos(),
    ..._topics(),
    ..._templates(),
    ..._lessonsAndExercises(),
    ..._guideTips(),
    ..._articles(),
  };

  // ---------------------------------------------------------------- Reading

  Map<String, Json> _readingTexts() {
    const texts = {
      'beginner': (
        'My Cat',
        'I have a cat. Her name is Lulu. She is small and white. '
            'She likes milk. She sleeps on my bed. I love my cat.',
      ),
      'a1': (
        'My Family',
        'My name is Sara. I live in a small house with my family. '
            'My father is a teacher and my mother is a doctor. '
            'I have one brother. His name is Omar and he is ten years old. '
            'We eat dinner together every evening. On Fridays we visit '
            'my grandparents. I love my family very much.',
      ),
      'a2': (
        'A Day at the Beach',
        'Last summer, my friends and I went to the beach. The weather was '
            'hot and sunny. We swam in the sea for two hours and then we '
            'built a big sandcastle. At lunchtime we ate sandwiches and '
            'drank cold juice. In the afternoon, Ali found a small crab '
            'under a rock. We took photos of it and put it back in the '
            'water. It was a wonderful day and we want to go again soon.',
      ),
      'b1': (
        'Learning Online',
        'More and more people are choosing to learn online. One reason is '
            'flexibility: students can watch lessons whenever they have '
            'free time, even late at night. Online courses are also often '
            'cheaper than traditional classes. However, learning alone at '
            'home requires discipline. Without a teacher in the room, it is '
            'easy to get distracted by social media or television. Many '
            'successful online learners set a fixed schedule and clear '
            'goals for each week.',
      ),
      'b2': (
        'The Power of Habits',
        'Psychologists estimate that a large part of our daily behaviour is '
            'driven by habit rather than conscious decision. A habit forms '
            'through a simple loop: a cue triggers a routine, which is then '
            'followed by a reward. Over time, the brain begins to anticipate '
            'the reward as soon as it notices the cue. This explains why '
            'bad habits are so hard to break. Rather than relying on '
            'willpower alone, researchers suggest keeping the same cue and '
            'reward while deliberately replacing the routine.',
      ),
      'c1': (
        'The Paradox of Choice',
        'Conventional wisdom holds that more options lead to greater '
            'satisfaction. Yet a growing body of research suggests the '
            'opposite may be true. When confronted with an overwhelming '
            'number of alternatives, people frequently postpone decisions '
            'altogether, or make them and subsequently suffer from regret, '
            'wondering whether an unchosen option might have been superior. '
            'This phenomenon, often termed the paradox of choice, has '
            'significant implications for how businesses design products '
            'and how individuals might deliberately simplify their lives.',
      ),
    };
    return {
      for (final MapEntry(key: level, value: (title, body)) in texts.entries)
        '${FirestorePaths.readingTexts}/seed_reading_$level': {
          'title': title,
          'levelId': level,
          'body': body,
        },
    };
  }

  // -------------------------------------------------------------- Listening

  /// Public TED talks (embeddable on YouTube).
  Map<String, Json> _videos() {
    const videos = [
      (
        'b1',
        'https://www.youtube.com/watch?v=arj7oStGLkU',
        'Inside the mind of a master procrastinator',
        'Tim Urban explains, with humour, why we leave things until the '
            'last minute.',
      ),
      (
        'b2',
        'https://www.youtube.com/watch?v=Ks-_Mh1QhMc',
        'Your body language may shape who you are',
        'Amy Cuddy talks about how body language affects how others see '
            'us and how we see ourselves.',
      ),
      (
        'c1',
        'https://www.youtube.com/watch?v=iG9CE55wbtY',
        'Do schools kill creativity?',
        'Sir Ken Robinson argues that education systems should nurture '
            'creativity rather than undermine it.',
      ),
    ];
    return {
      for (final (level, url, title, description) in videos)
        '${FirestorePaths.listeningVideos}/seed_video_$level': {
          'youtubeUrl': url,
          'title': title,
          'description': description,
          'levelId': level,
        },
    };
  }

  // ----------------------------------------------------------------- Topics

  Map<String, Json> _topics() {
    // level -> (writing topic, speaking topic)
    const topics = {
      'beginner': (
        (
          'description',
          'Write about your favourite colour.',
          ['My favourite colour is ...', 'I like it because ...'],
        ),
        (
          'description',
          'Say your name and your age.',
          ['My name is ...', 'I am ... years old.'],
        ),
      ),
      'a1': (
        (
          'description',
          'Describe your bedroom.',
          ['In my bedroom there is ...', 'My bed is ...'],
        ),
        (
          'general',
          'Talk about your daily routine.',
          ['I wake up at ...', 'After breakfast, I ...'],
        ),
      ),
      'a2': (
        (
          'narrative',
          'Write about your last holiday.',
          ['Last year, I went to ...', 'The best part was ...'],
        ),
        (
          'opinion',
          'What is your favourite food and why?',
          ['My favourite food is ...', 'I love it because ...'],
        ),
      ),
      'b1': (
        (
          'comparison',
          'Compare living in a city and living in a village.',
          ['Living in a city is ...', 'On the other hand, villages ...'],
        ),
        (
          'choice',
          'Would you rather travel by plane or by train? Why?',
          ['I would rather ...', 'The main reason is ...'],
        ),
      ),
      'b2': (
        (
          'opinion',
          'Should homework be banned in schools?',
          ['In my opinion, ...', 'Critics might argue that ...'],
        ),
        (
          'opinion',
          'Is social media good or bad for young people?',
          [
            'There are strong arguments on both sides.',
            'Personally, I believe ...',
          ],
        ),
      ),
      'c1': (
        (
          'opinion',
          'To what extent should governments regulate artificial '
              'intelligence?',
          [
            'It is widely acknowledged that ...',
            'Nevertheless, one must consider ...',
          ],
        ),
        (
          'narrative',
          'Describe a decision that changed the course of your life.',
          ['Looking back, I realise that ...', 'Had I not ..., I would ...'],
        ),
      ),
    };
    final result = <String, Json>{};
    for (final MapEntry(key: level, value: (w, s)) in topics.entries) {
      for (final (kind, (qt, text, starters)) in [
        ('writing', w),
        ('speaking', s),
      ]) {
        result['${FirestorePaths.topics}/seed_topic_${kind}_$level'] = {
          'kind': kind,
          'questionType': qt,
          'levelId': level,
          'text': text,
          'starters': starters,
        };
      }
    }
    return result;
  }

  // -------------------------------------------------------------- Templates

  Map<String, Json> _templates() {
    const general = [
      ('opinion', 'I think that ... because ...'),
      ('opinion', 'From my point of view, ...'),
      ('comparison', 'Compared to ..., ... is ...'),
      ('description', 'It is ... and it has ...'),
      ('narrative', 'First, ... Then, ... Finally, ...'),
      ('general', 'To sum up, ...'),
    ];
    final result = <String, Json>{};
    for (final level in _levels) {
      for (final kind in ['writing', 'speaking']) {
        for (final (i, (qt, text)) in general.indexed) {
          result['${FirestorePaths.templates}/seed_tpl_${kind}_${level}_$i'] = {
            'kind': kind,
            'questionType': qt,
            'levelId': level,
            'text': text,
          };
        }
      }
    }
    return result;
  }

  // ------------------------------------------------- Lessons & exercises

  Map<String, Json> _lessonsAndExercises() {
    final result = <String, Json>{};

    void lesson(
      String id, {
      required String level,
      required String category,
      required String title,
      required String content,
      String? stage,
      int order = 0,
      List<Json> exercises = const [],
    }) {
      final lessonId = 'seed_lesson_$id';
      result['${FirestorePaths.lessons}/$lessonId'] = {
        'categoryId': category,
        'levelId': level,
        'stage': stage,
        'title': title,
        'content': content,
        'audioUrl': null,
        'order': order,
      };
      for (final (i, ex) in exercises.indexed) {
        result['${FirestorePaths.exercises}/${lessonId}_ex$i'] = {
          'options': const <String>[],
          'mediaUrl': null,
          ...ex,
          'lessonId': lessonId,
          'order': i,
        };
      }
    }

    Json mc(String q, List<String> options, String answer) => {
      'type': 'multipleChoice',
      'question': q,
      'options': options,
      'answer': answer,
    };
    Json blank(String q, String answer) => {
      'type': 'fillBlank',
      'question': q,
      'answer': answer,
    };
    Json reorder(String q, String sentence) => {
      'type': 'reorder',
      'question': q,
      'options': sentence.split(' '),
      'answer': sentence,
    };
    Json card(
      String front,
      String back, {
      String partOfSpeech = '',
      String definition = '',
      List<String> collocations = const [],
      String example = '',
    }) => {
      'type': 'flashcard',
      'question': front,
      'answer': back,
      'options': collocations,
      'partOfSpeech': partOfSpeech,
      'definition': definition,
      'example': example,
    };

    // ---- Beginner stages ----
    lesson(
      'beginner_letters',
      level: 'beginner',
      category: 'vocabulary',
      stage: 'letters',
      title: 'الحروف الإنجليزية (A–Z)',
      content:
          'A a  B b  C c  D d  E e  F f  G g  H h  I i  J j  K k  L l  M m\n'
          'N n  O o  P p  Q q  R r  S s  T t  U u  V v  W w  X x  Y y  Z z\n\n'
          'Vowels: A, E, I, O, U',
      exercises: [
        mc('Which letter comes after "C"?', ['B', 'D', 'E'], 'D'),
        mc('Which one is a vowel?', ['B', 'K', 'E'], 'E'),
        card('a', 'A'),
      ],
    );
    lesson(
      'beginner_numbers',
      level: 'beginner',
      category: 'vocabulary',
      stage: 'numbers',
      order: 1,
      title: 'الأرقام من 1 إلى 10',
      content:
          '1 one   2 two   3 three   4 four   5 five\n'
          '6 six   7 seven   8 eight   9 nine   10 ten',
      exercises: [
        card('3', 'three'),
        card('7', 'seven'),
        mc('What is "5" in English?', ['four', 'five', 'six'], 'five'),
      ],
    );
    lesson(
      'beginner_words',
      level: 'beginner',
      category: 'vocabulary',
      stage: 'words',
      order: 2,
      title: 'كلمات يومية',
      content:
          'apple – تفاحة\nbook – كتاب\nhouse – بيت\nwater – ماء\n'
          'cat – قطة\nsun – شمس',
      exercises: [
        card(
          'book',
          'كتاب',
          partOfSpeech: 'Noun',
          definition: 'a set of printed pages that you read',
          collocations: ['read a book', 'a good book'],
          example: 'This is my English book.',
        ),
        card(
          'water',
          'ماء',
          partOfSpeech: 'Noun',
          definition: 'the clear liquid that we drink',
          collocations: ['a glass of water', 'drink water'],
          example: 'Can I have some water, please?',
        ),
        mc('"قطة" in English is:', ['dog', 'cat', 'cow'], 'cat'),
      ],
    );

    // ---- Grammar ----
    lesson(
      'a1_grammar_to_be',
      level: 'a1',
      category: 'grammar',
      title: 'The verb "to be"',
      content:
          'I am\nYou are\nHe / She / It is\nWe / They are\n\n'
          'Examples:\nI am a student.\nShe is happy.\nThey are at home.',
      exercises: [
        mc('She ___ a doctor.', ['am', 'is', 'are'], 'is'),
        blank('They ___ my friends.', 'are'),
        reorder('Put the words in order.', 'I am from Saudi Arabia'),
      ],
    );
    lesson(
      'a2_grammar_past_simple',
      level: 'a2',
      category: 'grammar',
      title: 'Past simple',
      content:
          'Regular verbs add -ed: play → played, watch → watched.\n'
          'Some verbs are irregular: go → went, eat → ate, see → saw.\n\n'
          'Negative: I did not (didn\'t) go.\nQuestion: Did you go?',
      exercises: [
        mc('Yesterday I ___ to the park.', ['go', 'went', 'goes'], 'went'),
        blank('She ___ (watch) a film last night.', 'watched'),
        reorder('Make a question.', 'Did you see the match'),
      ],
    );
    lesson(
      'b1_grammar_present_perfect',
      level: 'b1',
      category: 'grammar',
      title: 'Present perfect vs past simple',
      content:
          'Present perfect (have/has + past participle) connects the past '
          'to now:\nI have lived here for five years.\n\n'
          'Past simple is for finished time:\nI lived in Jeddah in 2015.',
      exercises: [
        mc('I ___ this film twice.', ['have seen', 'saw', 'see'], 'have seen'),
        blank('She ___ (finish) her homework yesterday.', 'finished'),
        reorder('Put the words in order.', 'Have you ever been to London'),
      ],
    );
    lesson(
      'b2_grammar_conditionals',
      level: 'b2',
      category: 'grammar',
      title: 'Second and third conditionals',
      content:
          'Second conditional (unreal present):\n'
          'If I had more time, I would travel more.\n\n'
          'Third conditional (unreal past):\n'
          'If I had studied, I would have passed.',
      exercises: [
        mc('If I ___ rich, I would buy a boat.', [
          'am',
          'were',
          'will be',
        ], 'were'),
        blank(
          'If she had left earlier, she would ___ caught the train.',
          'have',
        ),
      ],
    );
    lesson(
      'c1_grammar_inversion',
      level: 'c1',
      category: 'grammar',
      title: 'Inversion for emphasis',
      content:
          'After negative adverbials, the subject and auxiliary swap:\n'
          'Never have I seen such a view.\n'
          'Not only did he arrive late, but he also forgot the tickets.\n'
          'Rarely do we get a chance like this.',
      exercises: [
        mc('Never ___ such a beautiful sunset.', [
          'I have seen',
          'have I seen',
          'I saw',
        ], 'have I seen'),
        reorder('Put the words in order.', 'Rarely do we meet such people'),
      ],
    );

    // ---- Vocabulary ----
    lesson(
      'a1_vocab_food',
      level: 'a1',
      category: 'vocabulary',
      title: 'Food and drink',
      content:
          'bread – خبز\nrice – أرز\nchicken – دجاج\nmilk – حليب\n'
          'juice – عصير\negg – بيضة',
      exercises: [
        card(
          'rice',
          'أرز',
          partOfSpeech: 'Noun',
          definition: 'small white or brown grains cooked and eaten as food',
          collocations: ['boiled rice', 'fried rice', 'a bowl of rice'],
          example: 'We eat rice with chicken every Friday.',
        ),
        card(
          'egg',
          'بيضة',
          partOfSpeech: 'Noun',
          definition: 'an oval object laid by a bird, often eaten as food',
          collocations: ['boiled egg', 'fried egg', 'scrambled eggs'],
          example: 'I have an egg for breakfast.',
        ),
        mc('Which one is a drink?', ['bread', 'juice', 'chicken'], 'juice'),
      ],
    );
    lesson(
      'a2_vocab_travel',
      level: 'a2',
      category: 'vocabulary',
      title: 'Travel',
      content:
          'airport – مطار\nticket – تذكرة\nluggage – أمتعة\n'
          'passport – جواز سفر\nhotel – فندق',
      exercises: [
        card(
          'luggage',
          'أمتعة / حقائب السفر',
          partOfSpeech: 'Noun',
          definition: 'the bags and cases you take with you when you travel',
          collocations: [
            'carry-on luggage',
            'check in your luggage',
            'lost luggage',
            'pack your luggage',
          ],
          example: 'Please keep your luggage with you at all times.',
        ),
        blank('You need a ___ to travel to another country.', 'passport'),
      ],
    );
    lesson(
      'b1_vocab_work',
      level: 'b1',
      category: 'vocabulary',
      title: 'Work and careers',
      content:
          'colleague – زميل عمل\nsalary – راتب\ndeadline – موعد نهائي\n'
          'promotion – ترقية\ninterview – مقابلة',
      exercises: [
        card(
          'deadline',
          'موعد نهائي',
          partOfSpeech: 'Noun',
          definition: 'a time or day by which something must be done',
          collocations: [
            'meet a deadline',
            'miss a deadline',
            'a tight deadline',
            'extend the deadline',
          ],
          example: 'We worked late to meet the deadline.',
        ),
        mc('A rise to a higher job is a ___.', [
          'salary',
          'promotion',
          'colleague',
        ], 'promotion'),
      ],
    );
    return result;
  }

  // ------------------------------------------------------- Guide & articles

  Map<String, Json> _guideTips() {
    const tips = [
      (
        'tip',
        'تعلّم كل يوم ولو قليلًا',
        'عشر دقائق يوميًا أفضل من ساعتين مرة في الأسبوع. الاستمرارية أهم من الكمية.',
      ),
      (
        'tip',
        'لا تخف من الأخطاء',
        'الأخطاء جزء طبيعي من التعلّم. تكلّم واكتب حتى لو لم تكن متأكدًا.',
      ),
      (
        'method',
        'طريقة الظل (Shadowing)',
        'شغّل مقطعًا صوتيًا قصيرًا وردّد الكلام بعد المتحدث مباشرة بنفس النبرة والسرعة.',
      ),
      (
        'method',
        'التكرار المتباعد',
        'راجع الكلمات الجديدة بعد يوم، ثم بعد ثلاثة أيام، ثم بعد أسبوع حتى تثبت في الذاكرة.',
      ),
    ];
    return {
      for (final (i, (category, title, body)) in tips.indexed)
        '${FirestorePaths.guideTips}/seed_tip_$i': {
          'category': category,
          'title': title,
          'body': body,
        },
    };
  }

  Map<String, Json> _articles() {
    const articles = [
      (
        'published',
        null,
        'كيف تبني عادة التعلّم اليومية؟',
        'ابدأ بهدف صغير وواضح، مثل قراءة نص قصير كل صباح. اربط التعلّم بعادة موجودة لديك مثل شرب القهوة، وسجّل تقدّمك يوميًا حتى ترى إنجازك يكبر.',
      ),
      (
        'published',
        'a2',
        'أفضل طريقة لحفظ المفردات',
        'لا تحفظ الكلمات منفردة، بل احفظها داخل جمل. استخدم البطاقات التعليمية وراجعها بانتظام، وحاول استخدام كل كلمة جديدة في جملة من تأليفك.',
      ),
      (
        'published',
        'b1',
        'تحسين الاستماع بالمسلسلات',
        'اختر مسلسلًا تحبه، وشاهده أولًا بترجمة عربية ثم بترجمة إنجليزية ثم بدون ترجمة. ركّز على العبارات المتكررة وسجّلها.',
      ),
      (
        'draft',
        null,
        'مقال تجريبي (مسودة)',
        'هذا المقال مسودة ولا يجب أن يظهر للمتعلّمين.',
      ),
    ];
    return {
      for (final (i, (status, level, title, body)) in articles.indexed)
        '${FirestorePaths.articles}/seed_article_$i': {
          'status': status,
          'levelId': level,
          'title': title,
          'body': body,
        },
    };
  }
}

final seedDataProvider = Provider<SeedData>(
  (ref) => SeedData(ref.watch(dataRepositoryProvider)),
);
