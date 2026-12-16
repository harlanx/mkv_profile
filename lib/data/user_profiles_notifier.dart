import 'package:flutter/foundation.dart';

import '../models/models.dart';
import '../utilities/utilities.dart';

class UserProfilesNotifier extends ChangeNotifier {
  late final Map<int, UserProfile> _items = {};
  Map<int, UserProfile> get items => _items;

  static List<UserProfile> defaultProfiles = [
    UserProfile(id: 0, name: 'None', isDefault: true),
    UserProfile(
      id: 1,
      name: 'Movie (Default)',
      isDefault: true,
      showTitleFormat: '%show_title%% (year)%',
      videoTitleFormat: '%show_title%',
      audioTitleFormat: '%language%',
      subtitleTitleFormat: '%language%% (hearing_impaired)%% (forced)%',
      defaultFlagOrder: ['hearing_impaired', 'default'],
      defaultAudioLanguage: 'eng',
      audioLanguages: UserProfile.defaultLanguages,
      defaultSubtitleLanguage: 'eng',
      subtitleLanguages: UserProfile.defaultLanguages,
      modifiers: UserProfile.defaultModifiers,
    ),
    UserProfile(
      id: 2,
      name: 'Series (Default)',
      isDefault: true,
      showTitleFormat: '%show_title%',
      videoTitleFormat:
          '%show_title%% - Sseason_number%%Eepisode_number%% - episode_title%',
      audioTitleFormat: '%language%',
      subtitleTitleFormat: '%language%% (hearing_impaired)%% (forced)%',
      defaultFlagOrder: ['hearing_impaired', 'default'],
      defaultAudioLanguage: 'eng',
      audioLanguages: UserProfile.defaultLanguages,
      defaultSubtitleLanguage: 'eng',
      subtitleLanguages: UserProfile.defaultLanguages,
      modifiers: UserProfile.defaultModifiers,
    ),
  ];

  void load() {
    // Loads hard-coded default profiles
    // Used only on initial usage of the app.
    _items
      ..clear()
      ..addEntries(defaultProfiles.map((e) => MapEntry(e.id, e)));

    // Loading saved profiles
    // Hard-coded default profiles are replaced by the saved default profiles.
    final userProfilesJson = AppDatabase.getStringList('UserProfiles');
    if (userProfilesJson != null) {
      for (final profileJson in userProfilesJson) {
        try {
          final decoded = jsonDecode(profileJson);
          if (decoded is! Map) continue;
          final profile = UserProfile.fromJson(
            Map<String, dynamic>.from(decoded),
          );
          if (profile.id >= 0) _items[profile.id] = profile;
        } on Object catch (error) {
          debugPrint('Skipping invalid saved profile: $error');
        }
      }
    }
    _ensureAiProfiles();
  }

  void _ensureAiProfiles() {
    const providers = {'gemini': 'Gemini', 'openAi': 'OpenAI'};
    for (final entry in providers.entries) {
      final provider = entry.key;
      final providerName = entry.value;

      // Older versions used one profile per provider. Keep its custom
      // settings and infer which media type it was last used for.
      final legacy = _items.values.where(
        (profile) =>
            profile.aiProvider == provider ||
            (profile.aiProvider.isEmpty && profile.name == providerName),
      );
      final legacyProfile = legacy.isEmpty ? null : legacy.first;
      final legacyMediaType = legacyProfile == null
          ? null
          : legacyProfile.videoTitleFormat.contains('season_number') ||
                legacyProfile.videoTitleFormat.contains('episode_number')
          ? 'series'
          : 'movie';
      if (legacyProfile != null) {
        legacyProfile.aiProvider = '${provider}_$legacyMediaType';
        if (legacyProfile.name == providerName) {
          legacyProfile.name =
              '$providerName (${legacyMediaType == 'movie' ? 'Movie' : 'Series'})';
        }
      }

      for (final mediaType in ['movie', 'series']) {
        final providerId = '${provider}_$mediaType';
        if (_items.values.any((profile) => profile.aiProvider == providerId)) {
          continue;
        }

        final defaults = _items[mediaType == 'movie' ? 1 : 2]!;
        var id = 3;
        while (_items.containsKey(id)) {
          id++;
        }
        _items[id] = defaults.copyWith(
          id: id,
          name: '$providerName (${mediaType == 'movie' ? 'Movie' : 'Series'})',
          isDefault: false,
          aiProvider: providerId,
        );
      }
    }
  }

  Future<void> save() async {
    final toBeSaved = _items.values.map((e) => jsonEncode(e)).toList();
    await AppDatabase.setStringList('UserProfiles', toBeSaved);
  }

  Future<void> import(String path) async {
    final file = File(path);
    if (await file.exists()) {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! List) {
        throw const FormatException('Profile export must be a JSON array.');
      }
      final importedProfiles = <UserProfile>[];
      for (final entry in decoded) {
        if (entry is! Map) {
          throw const FormatException('Profile entry must be a JSON object.');
        }
        importedProfiles.add(
          UserProfile.fromJson(Map<String, dynamic>.from(entry)),
        );
      }
      for (final profile in importedProfiles) {
        // Protected profiles are managed by the app and are never imported.
        if (profile.isDefault || profile.aiProvider.isNotEmpty) continue;

        // Profile IDs 0–2 are reserved for the built-in profiles. Imported
        // profiles reusing those IDs must not replace them.
        if (profile.id < 3 ||
            (_items[profile.id] != null &&
                _isProtectedProfile(_items[profile.id]!))) {
          profile.update(id: _nextProfileId());
        }
        _items[profile.id] = profile;
      }
    }
    _ensureAiProfiles();
    notifyListeners();
  }

  Future<void> export(String path) async {
    // Exclude defaults and other app-managed profiles that cannot be deleted.
    final toBeSaved = <UserProfile>[
      for (final item in _items.values)
        if (!_isProtectedProfile(item)) item,
    ];
    final jsonString = jsonEncode(toBeSaved);
    await File(path).writeAsString(jsonString);
  }

  void refresh() => notifyListeners();

  void add(int key, UserProfile profile) {
    _items.addAll({key: profile});
    notifyListeners();
  }

  int addNew(UserProfile profile) {
    final id = _nextProfileId();
    profile.update(id: id, isDefault: false);
    _items[id] = profile;
    notifyListeners();
    return id;
  }

  void remove(int id) {
    final profile = _items[id];
    if (profile == null || _isProtectedProfile(profile)) return;
    _items.remove(id);
    notifyListeners();
  }

  int _nextProfileId() {
    var id = 3;
    while (_items.containsKey(id)) {
      id++;
    }
    return id;
  }

  bool _isProtectedProfile(UserProfile profile) =>
      profile.isDefault || profile.aiProvider.isNotEmpty || profile.id < 3;

  void updateDefaultModifiers(String json) {
    final List<dynamic> jsonList = jsonDecode(json);
    final newModifiers = jsonList
        .map((e) => TextModifier.fromJson(e as Map<String, dynamic>))
        .toList();
    // Movies (Default)
    // Series (Default)
    _items[1]!.modifiers = newModifiers;
    _items[2]!.modifiers = newModifiers;
    notifyListeners();
  }
}
