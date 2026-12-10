import 'dart:math' as math;

import 'package:flutter/services.dart';

import 'package:diacritic/diacritic.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../utilities/utilities.dart';

part 'language_code.freezed.dart';

enum MatchingAlgorithm {
  jaroWrinkler('Jaro-Winkler'),
  levenshtein('Levenshtein'),
  nGram('Character n-gram'),
  damerauLevenshtein('Damerau-Levenshtein'),
  tokenDice('Token overlap');

  const MatchingAlgorithm(this.value);
  final String value;
}

class LanguageCodes {
  late final Set<LanguageCode> _items;
  Set<LanguageCode> get items => _items;

  Future<void> load() async {
    // Data from mkvmerge using --list-languages then parsed and encoded into json.
    final rawJson = await rootBundle.loadString(
      'assets/json/Language_Code_Min.json',
    );
    final codes = Set<LanguageCode>.from(
      (jsonDecode(rawJson) as Iterable).map((e) => LanguageCode.fromMap(e)),
    );
    _items = codes;
  }

  LanguageCode get defaultCode =>
      _items.singleWhere((code) => code.name == 'Undetermined');

  Future<LanguageCode> identify([String? isoCode, String? text]) async {
    if (isoCode == null && text == null) return defaultCode;

    LanguageCode result;
    result = identifyByCode(isoCode);
    if (result == defaultCode && text != null) {
      result = await identifyByText(text);
    }
    return result;
  }

  LanguageCode identifyByCode(String? isoCode, [String? isoCodeExtra]) {
    if (isoCode == null) return defaultCode;

    LanguageCode? result;
    result ??= _items.firstWhereOrNull((code) => code.iso6393 == isoCode);
    result ??= _items.firstWhereOrNull((code) => code.iso6392 == isoCode);
    result ??= _items.firstWhereOrNull((code) => code.iso6391 == isoCode);
    result ??= _items.firstWhereOrNull((code) => code.iso6393 == isoCodeExtra);
    result ??= _items.firstWhereOrNull((code) => code.iso6392 == isoCodeExtra);
    result ??= _items.firstWhereOrNull((code) => code.iso6391 == isoCodeExtra);
    result ??= defaultCode;
    return result;
  }

  /// Identify a language in a media filename/title. Exact normalized name/code
  /// matches win first; the selected algorithm is then used to rank fuzzy
  /// matches across likely title tokens and language names/codes.
  Future<LanguageCode> identifyByText(
    String text, {
    MatchingAlgorithm algo = MatchingAlgorithm.jaroWrinkler,
  }) async {
    final normalizedTitle = _normalize(text);
    if (normalizedTitle.isEmpty) return defaultCode;

    final titleWords = normalizedTitle.split(' ');
    final candidates = <String>{normalizedTitle};
    // Language names are usually one to three words embedded in release titles.
    // Compare short windows so codec/release tags do not drown out the name.
    for (var width = 1; width <= math.min(4, titleWords.length); width++) {
      for (var start = 0; start + width <= titleWords.length; start++) {
        candidates.add(titleWords.skip(start).take(width).join(' '));
      }
    }

    // Prefer an explicit language name anywhere in the title over a coincidental
    // short ISO code inside a release word.
    for (final candidate in candidates) {
      for (final language in _items) {
        for (final alias in _nameAliases(language)) {
          if (candidate == alias) return language;
        }
      }
    }
    for (final candidate in candidates) {
      for (final language in _items) {
        for (final alias in _codeAliases(language)) {
          if (candidate == alias) return language;
        }
      }
    }

    LanguageCode? best;
    var bestScore = 0.0;
    for (final candidate in candidates) {
      // Ignore punctuation-only/very short title fragments for fuzzy matching.
      if (candidate.length < 3) continue;
      for (final language in _items) {
        var score = 0.0;
        for (final alias in _aliases(language)) {
          if (alias.length < 3) continue;
          final nextScore = switch (algo) {
            MatchingAlgorithm.jaroWrinkler => Similarity.jaroWinklerSync(
              candidate,
              alias,
            ),
            MatchingAlgorithm.levenshtein => Similarity.normalizedLevenshtein(
              candidate,
              alias,
            ),
            MatchingAlgorithm.nGram => Similarity.nGramCosineSync(
              candidate,
              alias,
            ),
            MatchingAlgorithm.damerauLevenshtein =>
              Similarity.normalizedDamerauLevenshtein(candidate, alias),
            MatchingAlgorithm.tokenDice => Similarity.tokenDice(
              candidate,
              alias,
            ),
          };
          score = math.max(score, nextScore);
        }
        if (score > bestScore) {
          best = language;
          bestScore = score;
        }
      }
    }
    // A low-confidence nearest neighbor is more likely to be a false language
    // tag than useful information, so leave it undetermined.
    return bestScore >= 0.72 ? best! : defaultCode;
  }

  Iterable<String> _aliases(LanguageCode language) sync* {
    yield* _nameAliases(language);
    yield* _codeAliases(language);
  }

  Iterable<String> _nameAliases(LanguageCode language) sync* {
    yield _normalize(language.cleanName);
    final withoutQualifier = language.cleanName.replaceAll(
      RegExp(r'\s?\([^)]*\)'),
      '',
    );
    yield _normalize(withoutQualifier);
  }

  Iterable<String> _codeAliases(LanguageCode language) sync* {
    yield _normalize(language.iso6393);
    if (language.iso6392 != null) yield _normalize(language.iso6392!);
    if (language.iso6391 != null) yield _normalize(language.iso6391!);
  }

  String _normalize(String value) =>
      removeDiacritics(value)
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
          .trim()
          .replaceAll(RegExp(r'\s+'), ' ');
}

@freezed
abstract class LanguageCode with _$LanguageCode {
  const factory LanguageCode({
    required String name,
    required String iso6393,
    String? iso6392,
    String? iso6391,
  }) = _LanguageCode;

  const LanguageCode._();

  String get cleanName => removeDiacritics(name);

  bool get warn => iso6392 == null;

  String get fullName {
    var title = '$name ($iso6393';
    if (iso6392 != null) {
      title += ', $iso6392';
    }
    if (iso6391 != null) {
      title += ', $iso6391';
    }
    title += ')';
    return title;
  }

  String get fullCleanName {
    var title = '$cleanName ($iso6393';
    if (iso6392 != null) {
      title += ', $iso6392';
    }
    if (iso6391 != null) {
      title += ', $iso6391';
    }
    title += ')';
    return title;
  }

  factory LanguageCode.fromJson(String str) {
    final Map<String, dynamic> json = jsonDecode(str);
    return LanguageCode(
      name: json['name'],
      iso6393: json['iso639-3'],
      iso6392: json['iso639-2'],
      iso6391: json['iso639-1'],
    );
  }

  factory LanguageCode.fromMap(Map<String, dynamic> json) {
    return LanguageCode(
      name: json['name'],
      iso6393: json['iso639-3'],
      iso6392: json['iso639-2'],
      iso6391: json['iso639-1'],
    );
  }
}
