import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';

import '../models/models.dart';
import '../services/app_services.dart';
import '../utilities/utilities.dart';
import 'app_data.dart';

class ShowNotifier extends InputBasic with ChangeNotifier {
  ShowNotifier(Show show, UserProfile profile)
    : super(show: show, profile: profile);

  final Set<String> expandedNodes = {};
  Future<void>? _loadingInfo;

  void refresh() => notifyListeners();

  Future<void> loadInfo() {
    final loadingInfo = _loadingInfo;
    if (loadingInfo != null) return loadingInfo;

    final future = _loadInfo();
    _loadingInfo = future;
    return future.catchError((Object error, StackTrace stackTrace) {
      _loadingInfo = null;
      Error.throwWithStackTrace(error, stackTrace);
    });
  }

  Future<void> _loadInfo() async {
    var scannerLoaded = false;
    try {
      MetadataScanner.load();
      scannerLoaded = true;
      MetadataScanner.active = true;
      final videos = show is Movie
          ? [(show as Movie).video]
          : (show as Series).allVideos;
      for (var v in videos) {
        await v.loadInfo();
        for (final audio in v.audios) {
          await audio.loadInfo();
        }
        for (final subtitle in v.subtitles) {
          await subtitle.loadInfo();
        }
      }
    } finally {
      MetadataScanner.active = false;
      if (scannerLoaded) MetadataScanner.unload();
    }
  }

  void _previewProfile() {
    show.title = TitleScanner.show(this);
    final videos = show is Movie
        ? [(show as Movie).video]
        : (show as Series).allVideos;
    for (var video in videos) {
      video.fileTitle = TitleScanner.video(show.title, video, profile);
      video.title = video.fileTitle;
      video.extraOptions = profile.videoExtraOptions;
      _previewTracks(video);
    }
  }

  void _previewTracks(Video video) {
    _assignDefaultAudio(video.audios);
    _assignDefaultSubtitle(video.subtitles);
    sortTracks();
    for (var audio in video.audios) {
      audio.title = TitleScanner.audio(audio, profile);
      audio.extraOptions = profile.audioExtraOptions;
    }
    for (var subtitle in video.subtitles) {
      subtitle.title = TitleScanner.subtitle(subtitle, profile);
      subtitle.extraOptions = profile.subtitleExtraOptions;
    }

    for (var attachment in video.addedAttachments) {
      attachment.extraOptions = profile.attachmentExtraOptions;
    }
  }

  void _assignDefaultAudio(List<TrackProperties> tracks) {
    List<TrackProperties> matches = [];
    for (final flagName in profile.defaultFlagOrder) {
      matches = tracks.where((track) {
        final isDefaultLanguage =
            track.language.iso6393 == profile.defaultAudioLanguage;
        return track.flags[flagName]!.value && isDefaultLanguage;
      }).toList();

      if (matches.isEmpty) {
        continue;
      } else {
        break;
      }
    }
    for (final track in tracks) {
      if (profile.audioLanguages.contains(track.language.iso6393)) {
        track.include = true;
        if (matches.contains(track)) {
          track.flags['default']!.value = true;
        } else {
          track.flags['default']!.value = false;
        }
      } else {
        track.include = false;
      }
    }
  }

  void _assignDefaultSubtitle(List<TrackProperties> tracks) {
    List<TrackProperties> matches = [];
    for (final flagOrder in profile.defaultFlagOrder) {
      if (flagOrder == 'default') {
        matches = tracks.where((track) {
          final isDefaultLanguage =
              track.language.iso6393 == profile.defaultSubtitleLanguage;
          final orderableFlags = track.flags.values.where((flag) {
            return !['enabled', 'default'].contains(flag.definedKey);
          }).toList();

          return orderableFlags.every((flag) => flag.value == false) &&
              isDefaultLanguage;
        }).toList();
      } else {
        matches = tracks.where((track) {
          final isDefaultLanguage =
              track.language.iso6393 == profile.defaultSubtitleLanguage;

          return track.flags[flagOrder]!.value && isDefaultLanguage;
        }).toList();
      }
      if (matches.isEmpty) {
        continue;
      } else {
        break;
      }
    }
    for (final track in tracks) {
      if (profile.subtitleLanguages.contains(track.language.iso6393)) {
        track.include = true;
        if (matches.contains(track)) {
          track.flags['default']!.value = true;
        } else {
          track.flags['default']!.value = false;
        }
      } else {
        track.include = false;
      }
    }
  }

  /// Sort the tracks by their flags in the following order:
  /// include, Alphabetically, Default,
  /// Original Language, Forced, Commentary,
  /// HearingImpaired, VisualImpaired, TextDescription
  void sortTracks() {
    final videos = show is Movie
        ? [(show as Movie).video]
        : (show as Series).allVideos;

    for (var v in videos) {
      v.embeddedAudios.sort(_sortMethodA);
      v.addedAudios.sort(_sortMethodA);
      v.embeddedSubtitles.sort(_sortMethodA);
      v.addedSubtitles.sort(_sortMethodA);
    }
  }

  /// This sort method will not consider other flags.
  /// If it is Default = true and TextDescription = true, it will be placed at the first order.
  int _sortMethodA(TrackProperties a, TrackProperties b) {
    final flags = a.flags;

    if (a.include == b.include) {
      if (a.language.cleanName == b.language.cleanName) {
        for (int i = 0; i < flags.length; i++) {
          final aValue = a.flagByIndex(i).value;
          final bValue = b.flagByIndex(i).value;
          if (aValue != bValue) {
            return aValue ? -1 : 1;
          }
        }
      } else {
        return compareNatural(a.language.cleanName, b.language.cleanName);
      }
    } else if (a.include) {
      return -1;
    } else {
      return 1;
    }

    return 0;
  }

  /// This sort method will consider other flags.
  /// If it is Default = true and TextDescription = true, it will be placed at the last order.
  /// ignore: unused_element
  int _sortMethodB(TrackProperties a, TrackProperties b) {
    final flags = a.flags;
    if (a.include == b.include) {
      if (a.language.cleanName == b.language.cleanName) {
        for (int i = flags.length; i > flags.length; i--) {
          if (a.flagByIndex(i).value != b.flagByIndex(i).value) {
            if (b.flagByIndex(i).value) {
              return -1;
            } else {
              return 1;
            }
          }
        }
      } else {
        return compareNatural(a.language.cleanName, b.language.cleanName);
      }
    } else if (a.include) {
      return -1;
    } else {
      return 1;
    }

    return 0;
  }

  ShowNotifier copyWith({Show? show, UserProfile? profile}) {
    return ShowNotifier(show ?? this.show, profile ?? this.profile);
  }

  void updateProfile(
    UserProfile profile, {
    bool preserveTrackSettings = false,
  }) {
    final trackStates = <TrackProperties, _TrackSettings>{};
    if (preserveTrackSettings) {
      final videos = show is Movie
          ? [(show as Movie).video]
          : (show as Series).allVideos;
      for (final video in videos) {
        for (final track in [...video.audios, ...video.subtitles]) {
          trackStates[track] = _TrackSettings(
            include: track.include,
            flags: {
              for (final entry in track.flags.entries)
                entry.key: entry.value.value,
            },
          );
        }
      }
    }

    this.profile = profile;
    _previewProfile();
    for (final entry in trackStates.entries) {
      entry.key.include = entry.value.include;
      for (final flag in entry.value.flags.entries) {
        entry.key.flags[flag.key]?.value = flag.value;
      }
    }
    if (preserveTrackSettings) sortTracks();
    notifyListeners();
  }

  void addToExpanded(String path) {
    expandedNodes.add(path);
  }

  void removeFromExpanded(String path) {
    expandedNodes.remove(path);
  }
}

class _TrackSettings {
  const _TrackSettings({required this.include, required this.flags});

  final bool include;
  final Map<String, bool> flags;
}

class ShowListNotifier extends ChangeNotifier {
  final Map<int, ShowNotifier> _items = {};
  int _nextId = 0;
  Map<int, ShowNotifier> get items => _items;

  Future<void> add(List<String?> paths) async {
    // While it would be better to put this checker
    // in the MetadataScanner by consistency I think it's more effecient
    // to check before it scans for files since it won't be processed by
    // MetadataScanner anyways if the MediaInfo tool isn't working.
    final l10n = AppLocalizations.of(AppData.mainNavigatorKey.currentContext!);
    if (await AppData.checkMediaInfo()) {
      final List<ScanError> failedPaths = [];
      for (var path in paths) {
        if (path != null) {
          if (await FileSystemEntity.isDirectory(path)) {
            try {
              final pathKey = normalizePathKey(path);
              if (!items.values.any(
                (e) => normalizePathKey(e.show.directory.path) == pathKey,
              )) {
                final result = await PathScanner.scan(path);
                if (result.failedGroups.isNotEmpty) {
                  failedPaths.add(
                    ScanError(
                      l10n.noSubtitlesForSeasons(
                        result.failedGroups.join(', '),
                      ),
                      path,
                    ),
                  );
                }
                _items[_nextId++] = ShowNotifier(
                  result.show,
                  AppData.profiles.items.entries.first.value,
                );
                notifyListeners();
              }
            } catch (e) {
              final reason = e is ScanFailure
                  ? switch (e.kind) {
                      ScanFailureKind.directoryLimit => l10n.scanDirectoryLimit,
                      ScanFailureKind.noVideos => l10n.scanNoVideosFound,
                      ScanFailureKind.noCorrelation => l10n.scanNoCorrelation,
                    }
                  : e.toString();
              failedPaths.add(ScanError(reason, path));
            }
          }
        }
      }
      if (failedPaths.isNotEmpty) {
        await showDialog<void>(
          context: AppData.mainNavigatorKey.currentContext!,
          builder: (context) => ParserResultDialog(failedPaths: failedPaths),
        );
      }
    } else {
      await showDialog<void>(
        context: AppData.mainNavigatorKey.currentContext!,
        builder: (context) => ToolNotExistDialog(
          toolName: 'MediaInfo',
          info: l10n.mediaInfoToolInstruction,
        ),
      );
    }
  }

  void remove(int id) {
    _items.remove(id);
    notifyListeners();
  }

  void removeAll() {
    _items.clear();
    notifyListeners();
  }

  void modifiedProfile(UserProfile profile) {
    final fallbackProfile = AppData.profiles.items.entries.first.value;
    for (var showN in _items.values) {
      if (showN.profile == profile) {
        showN.updateProfile(fallbackProfile);
      }
    }
  }
}
