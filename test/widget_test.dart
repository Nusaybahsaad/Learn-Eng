import 'package:flutter_test/flutter_test.dart';
import 'package:learn_en/core/enums/level.dart';
import 'package:learn_en/core/utils/youtube.dart';
import 'package:learn_en/features/lessons/domain/lesson.dart';
import 'package:learn_en/features/templates/domain/template_models.dart';
import 'package:learn_en/features/writing_correction/domain/correction.dart';
import 'package:learn_en/features/writing_correction/presentation/correction_view.dart';
import 'package:learn_en/core/enums/content_enums.dart';

void main() {
  group('YouTube id', () {
    test('parses common formats', () {
      const id = 'dQw4w9WgXcQ';
      expect(extractYoutubeId('https://www.youtube.com/watch?v=$id'), id);
      expect(extractYoutubeId('https://youtu.be/$id'), id);
      expect(extractYoutubeId('https://youtube.com/shorts/$id'), id);
      expect(extractYoutubeId('https://www.youtube.com/embed/$id'), id);
      expect(extractYoutubeId(id), id);
      expect(extractYoutubeId('https://example.com/watch?v=$id'), isNull);
    });
  });

  group('Placement', () {
    test('below A1 suggests Beginner (FR-2.5)', () {
      expect(PlacementOutcome.belowA1.suggestedLevel, Level.beginner);
      expect(PlacementOutcome.c2.suggestedLevel, Level.c1);
    });
  });

  group('Templates', () {
    test(
      'insert text drops trailing dots and is detected (FR-7.4 / FR-9.2)',
      () {
        const t = TemplateItem(id: '1', text: 'I would personally go for...');
        expect(t.insertText, 'I would personally go for ');
        final ranges = findTemplateRanges(
          'Well, I would personally go for the beach.',
          [t.detectKey],
        );
        expect(ranges, hasLength(1));
        expect(ranges.first.start, 6);
      },
    );
  });

  group('Correction', () {
    test('maps LanguageTool issue types', () {
      final e = CorrectionError.fromLanguageTool({
        'offset': 0,
        'length': 4,
        'message': 'Possible spelling mistake',
        'replacements': [
          {'value': 'This'},
        ],
        'rule': {
          'issueType': 'misspelling',
          'category': {'id': 'TYPOS'},
        },
      });
      expect(e.type, ErrorType.spelling);
      expect(e.suggestion, 'This');
    });

    test('score decreases with errors', () {
      const r = CorrectionResult(errors: [], wordCount: 10);
      expect(r.score, 100);
      final r2 = CorrectionResult(
        errors: List.generate(
          2,
          (_) => const CorrectionError(
            offset: 0,
            length: 1,
            type: ErrorType.grammar,
            message: '',
          ),
        ),
        wordCount: 10,
      );
      expect(r2.score, 80);
    });
  });

  test('exercise answers are compared loosely', () {
    const ex = Exercise(
      id: 'e',
      lessonId: 'l',
      type: ExerciseType.fillBlank,
      question: 'She ___ to school.',
      answer: 'goes',
    );
    expect(ex.isCorrect('  Goes. '), isTrue);
    expect(ex.isCorrect('go'), isFalse);
  });
}
