import '../../../core/enums/level.dart';
import '../domain/reading.dart';
import 'builtin_story_texts.dart';

/// Reading texts that ship with the app, so every level has texts without
/// seeding and offline. Texts the Admin adds in Firestore are listed after
/// them.
///
/// Ids start with `builtin_` so they never clash with Firestore ids.
const builtinReadingIdPrefix = 'builtin_reading_';

ReadingText _t(Level level, int n, String title, String body) => ReadingText(
  id: '$builtinReadingIdPrefix${level.id}_$n',
  title: title,
  body: body,
  level: level,
);

final List<ReadingText> builtinReadingTexts = [
  // ------------------------------------------------------------- Beginner
  _t(
    Level.beginner,
    1,
    'My Family',
    'This is my family. My father is Ali. My mother is Sara. I have one '
        'brother and one sister. My brother is ten. My sister is six. We '
        'have a small cat. The cat is white. I love my family.',
  ),
  _t(
    Level.beginner,
    2,
    'My Day',
    'I wake up at seven. I eat bread and eggs. I drink milk. I go to '
        'school by bus. I read and write at school. I come home at two. I '
        'play with my friends. I sleep at nine.',
  ),
  _t(
    Level.beginner,
    3,
    'At the Market',
    'This is a big market. There are red apples and yellow bananas. The '
        'apples are one dollar. I buy three apples and two bananas. The man '
        'is happy. I say "Thank you!" and go home.',
  ),

  // -------------------------------------------------------------------- A1
  _t(
    Level.a1,
    1,
    'A New Friend',
    'My name is Omar and I am twelve years old. Last week a new student '
        'came to my class. His name is Leo and he is from Italy. He speaks '
        'Italian and a little English. At lunch, I sat with him. We talked '
        'about football, because we both love it. Leo is very friendly and '
        'funny. Now we play football together every Tuesday after school. I '
        'teach him Arabic words, and he teaches me Italian words. It is a lot '
        'of fun.',
  ),
  _t(
    Level.a1,
    2,
    'The Weekend',
    'On Saturday morning, I usually clean my room and help my mother in '
        'the kitchen. In the afternoon, we visit my grandparents. My '
        'grandmother makes a delicious cake, and my grandfather tells us old '
        'stories. On Sunday, I go to the park with my sister. We ride our '
        'bikes and eat ice cream. In the evening, I prepare my school bag '
        'and go to bed early. I like weekends because I can relax with my '
        'family.',
  ),
  _t(
    Level.a1,
    3,
    'The Weather',
    'In my country, summer is very hot and dry. The sun shines every day, '
        'and people stay inside at noon. Winter is short and mild. Sometimes '
        'it rains, and the streets are wet. Spring is my favourite season. '
        'The weather is warm, the sky is blue, and there are flowers '
        'everywhere. In spring, my family often has picnics in the '
        'countryside. What is the weather like in your country?',
  ),

  // -------------------------------------------------------------------- A2
  _t(
    Level.a2,
    1,
    'A Trip to the Sea',
    'Last summer, my family and I went on a trip to the sea. We left home '
        'early in the morning because the journey was five hours long. When '
        'we arrived, the beach was already full of people. My brother and I '
        'ran straight into the water. It was cold at first, but we soon got '
        'used to it. In the afternoon, we built a big sandcastle and my '
        'father took lots of photos. In the evening, we ate fresh fish at a '
        'small restaurant near the beach. I was tired but very happy. I '
        'hope we can go back next year, and this time I want to try '
        'snorkelling.',
  ),
  _t(
    Level.a2,
    2,
    'Learning to Cook',
    'Until last year, I could not cook anything except tea. Then my aunt '
        'offered to teach me. Every Friday, I went to her house and we '
        'cooked a new dish together. First, she showed me how to cut '
        'vegetables safely. Then we made simple things like soup and rice. '
        'After a few weeks, I was able to make pasta with tomato sauce on my '
        'own. Last month, I cooked dinner for my whole family for the first '
        'time. Everyone said it was delicious, although the chicken was a '
        'little dry. Cooking is now one of my favourite hobbies.',
  ),
  _t(
    Level.a2,
    3,
    'The Library',
    'There is a public library in the centre of my town. It is an old '
        'building with big windows and tall shelves. Anyone can become a '
        'member for free, and members can borrow up to five books for two '
        'weeks. The library also has computers, a quiet study room and a '
        'section for children. On Saturdays, there is a reading club where '
        'people talk about a book they have all read. I joined the club two '
        'months ago, and since then I have read more books than in the '
        'whole of last year.',
  ),

  // -------------------------------------------------------------------- B1
  _t(
    Level.b1,
    1,
    'Working From Home',
    'Since 2020, millions of people around the world have started working '
        'from home. For many of them, the change has brought real benefits. '
        'They no longer spend hours in traffic, they can organise their day '
        'more freely, and they often save money on transport and lunches. '
        'Some companies have also discovered that their employees are just '
        'as productive at home as in the office.\n\n'
        'However, working from home is not perfect. Many people say they '
        'feel lonely because they miss chatting with colleagues. Others find '
        'it difficult to separate their work from their private life, '
        'especially when they live in a small flat. Experts suggest a few '
        'simple solutions: keep a regular timetable, create a separate space '
        'for work, and take short breaks to move around. As a result, many '
        'companies now prefer a mix of both: a few days at home and a few '
        'days in the office.',
  ),
  _t(
    Level.b1,
    2,
    'The Power of Habits',
    'Have you ever wondered why it is so hard to start going to the gym, '
        'but so easy to check your phone a hundred times a day? The answer '
        'is habits. A habit is something we do automatically, without '
        'thinking about it. Scientists explain that every habit has three '
        'parts: a trigger, an action and a reward. For example, you feel '
        'bored (the trigger), you open social media (the action), and you '
        'see something interesting (the reward).\n\n'
        'The good news is that we can use the same system to build good '
        'habits. If you want to read more, put a book next to your bed so '
        'that you see it every night. Start small: read just two pages. '
        'Then reward yourself, for example by ticking a box in a calendar. '
        'After a few weeks, reading will feel natural, and you will not '
        'need to force yourself any more.',
  ),
  _t(
    Level.b1,
    3,
    'Street Food Around the World',
    'Street food is one of the best ways to discover a new culture. In '
        'Mexico, you can buy tacos filled with meat, onions and fresh '
        'coriander on almost every corner. In Thailand, night markets are '
        'full of stalls selling noodles, grilled meat and sweet mango with '
        'sticky rice. In Egypt, many people start their day with ful, a '
        'warm dish of beans served with bread.\n\n'
        'Street food is usually cheap, fast and delicious, which is why it '
        'is popular with both locals and tourists. However, travellers '
        'should be careful. It is a good idea to choose stalls with many '
        'customers, because the food there is more likely to be fresh. '
        'Watching how the food is prepared can also help you decide whether '
        'it is safe to eat.',
  ),

  // -------------------------------------------------------------------- B2
  _t(
    Level.b2,
    1,
    'The Four-Day Working Week',
    'In recent years, a growing number of companies have experimented with '
        'a four-day working week, in which employees work fewer hours for the '
        'same salary. Supporters argue that this arrangement not only '
        'improves staff wellbeing but also boosts productivity. In several '
        'large-scale trials, companies reported that output remained stable '
        'or even increased, while employees took fewer sick days and were '
        'less likely to resign.\n\n'
        'Critics, however, point out that the model does not suit every '
        'industry. Hospitals, schools and shops, for instance, need to be '
        'staffed throughout the week, so reducing working days could simply '
        'shift pressure onto other employees or require additional hiring. '
        'There are also concerns that some workers may try to squeeze five '
        "days' worth of tasks into four, leading to longer, more stressful "
        'days.\n\n'
        'What seems clear is that the traditional nine-to-five, five-day '
        'week is no longer seen as the only option. Whether the four-day '
        'week becomes the norm will probably depend on how well companies '
        'can adapt it to their own needs.',
  ),
  _t(
    Level.b2,
    2,
    'Why We Forget',
    'Most of us have walked into a room and immediately forgotten why we '
        'went there. While such moments can be frustrating, psychologists '
        'insist that forgetting is not necessarily a sign of a poor memory. '
        'In fact, it may be an essential part of how the brain works.\n\n'
        'Every day, we are exposed to an enormous amount of information, '
        'most of which is irrelevant. If the brain stored everything, it '
        'would become far harder to find the memories that actually matter. '
        'Forgetting therefore acts as a filter, allowing us to focus on what '
        'is important and to adapt to new situations.\n\n'
        'That said, there are ways to remember things better when we need '
        'to. Research suggests that reviewing information several times '
        'over a period of days, rather than all at once, makes it much more '
        'likely to stay in long-term memory. Testing yourself, instead of '
        'simply rereading your notes, is another highly effective strategy.',
  ),
  _t(
    Level.b2,
    3,
    'Fast Fashion',
    'Fast fashion refers to clothing that is designed, produced and sold '
        'quickly and cheaply, allowing shoppers to follow the latest trends '
        'at a low price. Over the past two decades, the industry has grown '
        'dramatically, and many people now buy twice as many clothes as '
        'their parents did.\n\n'
        'This convenience, however, comes at a cost. The fashion industry is '
        'responsible for a significant share of global water use and '
        'pollution, and millions of tonnes of clothing end up in landfill '
        'every year, often after being worn only a handful of times. '
        'Moreover, garment workers in some countries are paid very low wages '
        'and work in unsafe conditions.\n\n'
        'In response, a movement towards "slow fashion" has emerged. Its '
        'supporters encourage consumers to buy fewer, better-quality items, '
        'to repair clothes rather than throw them away, and to shop '
        'second-hand. Whether this movement can genuinely change the habits '
        'of millions of shoppers remains to be seen.',
  ),

  // -------------------------------------------------------------------- C1
  _t(
    Level.c1,
    1,
    'The Attention Economy',
    'In an age of endless notifications, human attention has arguably '
        'become one of the most valuable resources on the planet. Many of '
        'the digital platforms we use every day are free precisely because '
        'they make money by capturing our attention and selling it to '
        'advertisers. The longer we stay, the more profitable we become.\n\n'
        'To achieve this, designers draw heavily on behavioural psychology. '
        'Infinite scrolling removes natural stopping points, while '
        'unpredictable rewards, such as a sudden burst of likes, operate in '
        'much the same way as a slot machine. Few users are fully aware of '
        'how deliberately these features have been engineered.\n\n'
        'Critics contend that this business model undermines our capacity '
        'for deep concentration and may contribute to rising levels of '
        'anxiety, particularly among teenagers. Others caution against moral '
        'panic, noting that similar fears accompanied the arrival of '
        'television and even the novel. Nonetheless, there is a growing '
        'consensus that individuals alone cannot be expected to resist '
        'systems specifically designed to be irresistible, and that '
        'regulation may ultimately be required.',
  ),
  _t(
    Level.c1,
    2,
    'The Paradox of Choice',
    'Conventional wisdom holds that more choice leads to greater '
        'satisfaction: the more options we have, the more likely we are to '
        'find exactly what we want. Yet a substantial body of research '
        'suggests that, beyond a certain point, an abundance of choice can '
        'be paralysing.\n\n'
        'In one frequently cited experiment, shoppers who were offered a '
        'small selection of jams were considerably more likely to make a '
        'purchase than those presented with a vast array. Faced with too '
        'many alternatives, people tend to postpone decisions, and when '
        'they do eventually choose, they are often less satisfied, haunted '
        'by the suspicion that a better option was available.\n\n'
        'It would be simplistic, however, to conclude that choice is '
        'inherently harmful. Subsequent studies have shown that the effect '
        'depends heavily on context, including how familiar people are with '
        'the products and how clearly the options are organised. Perhaps '
        'the real lesson is not that we need fewer choices, but that we '
        'need better ways of navigating them.',
  ),
  _t(
    Level.c1,
    3,
    'Learning a Language as an Adult',
    'It is often claimed that adults are incapable of mastering a foreign '
        'language and that, after childhood, the window of opportunity has '
        'firmly closed. While it is true that children who grow up '
        'bilingual tend to achieve a more native-like accent, the broader '
        'claim does not stand up to scrutiny.\n\n'
        'Adults in fact enjoy several advantages over young learners. They '
        'can grasp abstract grammatical rules, draw on a rich vocabulary in '
        'their first language and deliberately apply effective learning '
        'strategies. Studies have shown that, in the early stages at least, '
        'adults frequently progress faster than children.\n\n'
        'What tends to hold adults back is not their brain but their '
        'circumstances: limited time, fear of making mistakes and fewer '
        'opportunities for genuine immersion. Consequently, the most '
        'successful adult learners are typically those who build regular '
        'exposure into their daily lives, embrace errors as part of the '
        'process, and seek out real conversations rather than relying '
        'solely on textbooks.',
  ),

  // Stories and articles from the A1–B2 book, after the texts above.
  ...builtinStoryTexts,
];

/// Built-in texts of [level], in order.
List<ReadingText> builtinReadingTextsFor(Level level) =>
    builtinReadingTexts.where((t) => t.level == level).toList();

/// The built-in text with [id], or `null` when it is not a built-in one.
ReadingText? builtinReadingTextById(String id) {
  for (final t in builtinReadingTexts) {
    if (t.id == id) return t;
  }
  return null;
}
