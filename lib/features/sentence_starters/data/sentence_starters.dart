import '../domain/sentence_starter.dart';
import 'starters_a1a2.dart';
import 'starters_b1.dart';
import 'starters_b2.dart';
import 'starters_c1.dart';

export 'starter_templates.dart';

/// The whole "English Sentence Starters Guide" (A1 → C1), built into the app
/// so it works offline and without seeding.
const allStarterGuides = <StarterLevelGuide>[
  startersA1A2,
  startersB1,
  startersB2,
  startersC1,
];

StarterLevelGuide starterGuideFor(StarterLevel level) => switch (level) {
  StarterLevel.a1a2 => startersA1A2,
  StarterLevel.b1 => startersB1,
  StarterLevel.b2 => startersB2,
  StarterLevel.c1 => startersC1,
};

/// Stable key of a starter (used for the ✓ "used" marks).
String starterKey(StarterLevel level, StarterTopic topic, String starter) =>
    '${level.id}|${topic.number}|$starter';
