import 'package:fluent_ui/fluent_ui.dart' show AutoSuggestBoxItem;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:version/version.dart';
import 'package:http/http.dart' as http;

import '../data/app_data.dart';
import '../models/models.dart';
import 'utilities.dart';

export 'dart:io';
export 'dart:convert';

export 'package:collection/collection.dart';

export '../l10n/app_localizations.dart';
export 'extensions.dart';
export 'app_database.dart';
export 'similarity_algorithms.dart';
export 'custom_widgets/custom_widgets.dart';
export 'custom_fluent_localizations/custom_fluent_localizations.dart';

const _updateRequestTimeout = Duration(seconds: 15);

class Utilities {
  static List<AutoSuggestBoxItem<LanguageCode>> searchSorter(
    String text,
    List<AutoSuggestBoxItem<LanguageCode>> items,
  ) {
    text = text.trim();
    if (text.isEmpty) return items;

    final filtered = items.where((element) {
      return element.label.toLowerCase().contains(text.toLowerCase());
    }).toList();

    filtered.sort(
      (a, b) => (Similarity.levenshteinSync(
        text,
        a.value!.cleanName,
      )).compareTo(Similarity.levenshteinSync(text, b.value!.cleanName)),
    );

    return filtered;
  }

  static Future<AppUpdate?> checkVersion() async {
    final url = Uri.https(
      'api.github.com',
      'repos/harlanx/mkv_profile/releases/latest',
    );
    http.Response? response;
    try {
      response = await http.get(url).timeout(_updateRequestTimeout);
    } on Object catch (error) {
      debugPrint('Could not check the latest app release: $error');
    }

    MapEntry<bool, String?> modifiersUpdate;
    try {
      modifiersUpdate = await _checkTextModifiersUpdate();
    } on Object catch (error) {
      debugPrint('Could not check text modifier updates: $error');
      modifiersUpdate = const MapEntry(false, null);
    }

    MapEntry<bool, String?> patternsUpdate;
    try {
      patternsUpdate = await _checkScanningPatternsUpdate();
    } on Object catch (error) {
      debugPrint('Could not check scanning pattern updates: $error');
      patternsUpdate = const MapEntry(false, null);
    }

    Map<String, dynamic>? latestData;
    var isOutdated = false;
    if (response != null && response.statusCode == 200) {
      latestData = jsonDecode(response.body) as Map<String, dynamic>;
      final currentVersion = Version.parse(AppData.appInfo.version);
      final tagName = latestData['tag_name'] as String;
      final latestVersion = Version.parse(
        tagName.startsWith('v') ? tagName.substring(1) : tagName,
      );
      isOutdated = latestVersion > currentVersion;
    }

    if (latestData == null && !modifiersUpdate.key && !patternsUpdate.key) {
      return null;
    }
    return AppUpdate(
      isOutdated: isOutdated,
      info: latestData ?? const {},
      isModifiersOutdated: modifiersUpdate.key,
      modifiersInfo: modifiersUpdate.value ?? '',
      isPatternsOutdated: patternsUpdate.key,
      patternsInfo: patternsUpdate.value ?? '',
    );
  }

  static Future<MapEntry<bool, String?>> _checkTextModifiersUpdate() async {
    String latestModifiers = '';

    if (kDebugMode) {
      final file = await rootBundle.loadString('default_modifiers.json');
      // Re-encoding to remove any formatting (compact)
      latestModifiers = jsonEncode(jsonDecode(file));
    } else {
      final url = Uri.https(
        'raw.githubusercontent.com',
        'harlanx/mkv_profile/main/default_modifiers.json',
      );
      final response = await http.get(url).timeout(_updateRequestTimeout);
      if (response.statusCode == 200) {
        // Re-encoding to remove any formatting (compact)
        latestModifiers = jsonEncode(jsonDecode(response.body));
      }
    }
    final currentModifiers = jsonEncode(AppData.profiles.items[1]!.modifiers);
    final modifiersDiffer =
        latestModifiers.isNotEmpty &&
        !const DeepCollectionEquality().equals(
          jsonDecode(latestModifiers),
          jsonDecode(currentModifiers),
        );
    if (modifiersDiffer) {
      return MapEntry(true, latestModifiers);
    }
    return const MapEntry(false, null);
  }

  static Future<MapEntry<bool, String?>> _checkScanningPatternsUpdate() async {
    String latestPatterns = '';

    if (kDebugMode) {
      final file = await rootBundle.loadString('default_patterns.json');
      // Re-encoding to remove any formatting (compact)
      latestPatterns = jsonEncode(jsonDecode(file));
    } else {
      final url = Uri.https(
        'raw.githubusercontent.com',
        'harlanx/mkv_profile/main/default_patterns.json',
      );
      final response = await http.get(url).timeout(_updateRequestTimeout);
      if (response.statusCode == 200) {
        // Re-encoding to remove any formatting (compact)
        latestPatterns = jsonEncode(jsonDecode(response.body));
      }
    }
    final currentPatterns = jsonEncode(AppData.appSettings.scanningPatterns);
    final patternsDiffer =
        latestPatterns.isNotEmpty &&
        !const DeepCollectionEquality().equals(
          jsonDecode(latestPatterns),
          jsonDecode(currentPatterns),
        );
    if (patternsDiffer) {
      return MapEntry(true, latestPatterns);
    }
    return const MapEntry(false, null);
  }
}
