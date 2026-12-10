import 'dart:math' as math;

/// String distance and similarity functions used by language-title matching.
/// Similarity scores are in the range 0..1; edit distances are non-negative.
class Similarity {
  static Future<double> nGramCosine(
    String a,
    String b, [
    int nGramSize = 2,
  ]) async => nGramCosineSync(a, b, nGramSize);

  /// Cosine similarity over character n-gram frequencies (rather than sets).
  /// This preserves repeated letters and gives sensible results for short text.
  static double nGramCosineSync(String a, String b, [int nGramSize = 2]) {
    if (nGramSize < 1) throw ArgumentError.value(nGramSize, 'nGramSize');
    if (a == b) return 1;
    if (a.isEmpty || b.isEmpty) return 0;
    final left = _nGramCounts(a, nGramSize);
    final right = _nGramCounts(b, nGramSize);
    var dot = 0.0;
    var leftSquares = 0.0;
    var rightSquares = 0.0;
    for (final count in left.values) {
      leftSquares += count * count;
    }
    for (final count in right.values) {
      rightSquares += count * count;
    }
    for (final entry in left.entries) {
      dot += entry.value * (right[entry.key] ?? 0);
    }
    return dot / math.sqrt(leftSquares * rightSquares);
  }

  static Map<String, int> _nGramCounts(String value, int n) {
    // For very short strings use the whole string as one feature.
    if (value.length < n) return {value: 1};
    final counts = <String, int>{};
    for (var i = 0; i <= value.length - n; i++) {
      final gram = value.substring(i, i + n);
      counts[gram] = (counts[gram] ?? 0) + 1;
    }
    return counts;
  }

  static Future<int> levenshtein(String a, String b) async =>
      levenshteinSync(a, b);

  /// Levenshtein distance using two rows of memory.
  static int levenshteinSync(String a, String b) {
    if (a.length < b.length) return levenshteinSync(b, a);
    if (b.isEmpty) return a.length;
    var previous = List<int>.generate(b.length + 1, (i) => i);
    for (var i = 1; i <= a.length; i++) {
      final current = List<int>.filled(b.length + 1, 0)..[0] = i;
      for (var j = 1; j <= b.length; j++) {
        final cost = a[i - 1] == b[j - 1] ? 0 : 1;
        current[j] = math.min(
          math.min(current[j - 1] + 1, previous[j] + 1),
          previous[j - 1] + cost,
        );
      }
      previous = current;
    }
    return previous[b.length];
  }

  /// Similarity normalized by the longer string, suitable for ranking names
  /// of different lengths.
  static double normalizedLevenshtein(String a, String b) {
    if (a.isEmpty && b.isEmpty) return 1;
    final longest = math.max(a.length, b.length);
    return 1 - levenshteinSync(a, b) / longest;
  }

  static Future<int> damerauLevenshtein(String a, String b) async =>
      damerauLevenshteinSync(a, b);

  /// Optimal-string-alignment distance, which treats an adjacent transposition
  /// (for example, "englsih") as one edit.
  static int damerauLevenshteinSync(String a, String b) {
    final d = List.generate(
      a.length + 1,
      (_) => List<int>.filled(b.length + 1, 0),
    );
    for (var i = 0; i <= a.length; i++) {
      d[i][0] = i;
    }
    for (var j = 0; j <= b.length; j++) {
      d[0][j] = j;
    }
    for (var i = 1; i <= a.length; i++) {
      for (var j = 1; j <= b.length; j++) {
        final cost = a[i - 1] == b[j - 1] ? 0 : 1;
        d[i][j] = math.min(
          math.min(d[i - 1][j] + 1, d[i][j - 1] + 1),
          d[i - 1][j - 1] + cost,
        );
        if (i > 1 && j > 1 && a[i - 1] == b[j - 2] && a[i - 2] == b[j - 1]) {
          d[i][j] = math.min(d[i][j], d[i - 2][j - 2] + 1);
        }
      }
    }
    return d[a.length][b.length];
  }

  static double normalizedDamerauLevenshtein(String a, String b) {
    if (a.isEmpty && b.isEmpty) return 1;
    return 1 - damerauLevenshteinSync(a, b) / math.max(a.length, b.length);
  }

  static Future<double> jaroWinkler(String a, String b) async =>
      jaroWinklerSync(a, b);

  static double jaroWinklerSync(String a, String b) {
    if (a == b) return 1;
    if (a.isEmpty || b.isEmpty) return 0;
    final matchDistance = (math.max(a.length, b.length) ~/ 2) - 1;
    final window = math.max(0, matchDistance);
    final aMatches = List<bool>.filled(a.length, false);
    final bMatches = List<bool>.filled(b.length, false);
    var matches = 0;
    for (var i = 0; i < a.length; i++) {
      final start = math.max(0, i - window);
      final end = math.min(i + window + 1, b.length);
      for (var j = start; j < end; j++) {
        if (bMatches[j] || a[i] != b[j]) continue;
        aMatches[i] = true;
        bMatches[j] = true;
        matches++;
        break;
      }
    }
    if (matches == 0) return 0;
    var transpositions = 0;
    var j = 0;
    for (var i = 0; i < a.length; i++) {
      if (!aMatches[i]) continue;
      while (!bMatches[j]) {
        j++;
      }
      if (a[i] != b[j]) transpositions++;
      j++;
    }
    final m = matches.toDouble();
    final jaro =
        (m / a.length + m / b.length + (m - transpositions / 2) / m) / 3;
    var prefix = 0;
    while (prefix < math.min(4, math.min(a.length, b.length)) &&
        a[prefix] == b[prefix]) {
      prefix++;
    }
    // Winkler's prefix boost is intended for already-similar strings; applying
    // it to weak matches can make unrelated names with a shared first letter
    // look deceptively close.
    return jaro > 0.7 ? jaro + prefix * 0.1 * (1 - jaro) : jaro;
  }

  /// Token Dice score, useful when a release title contains a language name
  /// with words in a different order.
  static double tokenDice(String a, String b) {
    final left = a.split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toSet();
    final right = b.split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toSet();
    if (left.isEmpty || right.isEmpty) {
      return left.isEmpty && right.isEmpty ? 1 : 0;
    }
    final common = left.intersection(right).length;
    return 2 * common / (left.length + right.length);
  }
}
