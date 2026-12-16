import '../../../core/enums/level.dart';
import '../domain/grammar_rule.dart';
import 'grammar_rules_a1.dart';
import 'grammar_rules_a2.dart';
import 'grammar_rules_b1.dart';
import 'grammar_rules_b2.dart';
import 'grammar_rules_c1.dart';

export 'grammar_rules_a1.dart';
export 'grammar_rules_a2.dart';
export 'grammar_rules_b1.dart';
export 'grammar_rules_b2.dart';
export 'grammar_rules_c1.dart';

/// Every built-in grammar rule, ordered by level then rule number.
const allGrammarRules = <GrammarRule>[
  ...grammarRulesA1,
  ...grammarRulesA2,
  ...grammarRulesB1,
  ...grammarRulesB2,
  ...grammarRulesC1,
];

/// Rules of a single level. Beginners study the A1 set.
List<GrammarRule> grammarRulesFor(Level level) => switch (level) {
  Level.beginner || Level.a1 => grammarRulesA1,
  Level.a2 => grammarRulesA2,
  Level.b1 => grammarRulesB1,
  Level.b2 => grammarRulesB2,
  Level.c1 => grammarRulesC1,
};

/// Looks a rule up by its id, or returns null when the id is unknown.
GrammarRule? grammarRuleById(String id) {
  for (final rule in allGrammarRules) {
    if (rule.id == id) return rule;
  }
  return null;
}
