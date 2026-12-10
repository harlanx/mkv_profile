import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:mkv_profile/utilities/similarity_algorithms.dart';

void main() {
  group('Similarity', () {
    test('normalized edit scores handle identical and empty values', () {
      expect(Similarity.normalizedLevenshtein('', ''), 1);
      expect(Similarity.normalizedDamerauLevenshtein('english', 'english'), 1);
      expect(Similarity.normalizedLevenshtein('', 'abc'), 0);
    });

    test('Damerau-Levenshtein treats adjacent transposition as one edit', () {
      expect(Similarity.damerauLevenshteinSync('englsih', 'english'), 1);
    });

    test('n-gram cosine includes repeated gram frequency', () {
      expect(
        Similarity.nGramCosineSync('aaaa', 'aaab'),
        closeTo(6 / math.sqrt(45), 1e-12),
      );
      expect(Similarity.nGramCosineSync('', 'english'), 0);
    });

    test('token Dice is insensitive to token order', () {
      expect(
        Similarity.tokenDice('Brazilian Portuguese', 'Portuguese Brazilian'),
        1,
      );
    });
  });
}
