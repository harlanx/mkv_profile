import '../data/app_data.dart';
import '../models/models.dart';
import '../services/app_services.dart';
import '../utilities/utilities.dart';

class FileGrouper {
  static Future<GroupingResult> group(PathData pathData) async {
    // Movie
    if (await _isMovie(pathData)) {
      final video = pathData.videos.first;
      return GroupingResult(
        Movie(
          directory: pathData.mainDir,
          video: Video(mainFile: video)
            ..addedSubtitles.addAll(await _fetchSubtitles(pathData.otherFiles))
            ..addedAudios.addAll(await _fetchAudios(pathData.otherFiles))
            ..addedChapters.addAll(await _fetchChapters(pathData.otherFiles))
            ..addedAttachments.addAll(
              await _fetchAttachments(pathData.otherFiles),
            ),
        ),
      );
    }

    // Series
    final Set<String> successGroup = {};
    final Set<String> failGroup = {};
    final Set<int> seasonNumbers = {};
    // Get available seasons through directory names;
    for (var dir in pathData.directories) {
      final season = await _fetchSeason(dir.name);
      if (season != null) {
        seasonNumbers.add(season);
      }
    }
    // Get available seasons through video file names;
    for (var vid in pathData.videos) {
      final season = await _fetchSeason(vid.title);
      if (season != null) {
        seasonNumbers.add(season);
      }
    }

    final List<Season> seasons = [];

    // Assign Season 01 if no seasons found but multiple videos found.
    if (seasonNumbers.isEmpty && pathData.videos.isNotEmpty) {
      const seasonNumber = 1;
      final List<Video> videos = [];
      for (var v in pathData.videos) {
        final detectedEpisode = await _fetchEpisode(v.title);
        final Set<File> relatedFiles = {};
        // Get files with same name as the video
        relatedFiles.addAll(
          pathData.otherFiles.where((file) => file.title == v.title).toSet(),
        );
        // Get files with the same folder name as the video
        relatedFiles.addAll(
          pathData.otherFiles
              .where((file) => file.parent.name == v.title)
              .toSet(),
        );

        // Get files using season number in path and episode number in file title
        for (var otherFile in pathData.otherFiles) {
          final otherFileEpisode = await _fetchEpisode(otherFile.title);
          if (otherFileEpisode != null && detectedEpisode == otherFileEpisode) {
            relatedFiles.add(otherFile);
          }
        }

        videos.add(
          Video(mainFile: v, season: seasonNumber, episode: detectedEpisode)
            ..addedSubtitles.addAll(
              await _fetchSubtitles(relatedFiles.toList()),
            )
            ..addedAudios.addAll(await _fetchAudios(relatedFiles.toList()))
            ..addedChapters.addAll(await _fetchChapters(relatedFiles.toList()))
            ..addedAttachments.addAll(
              await _fetchAttachments(relatedFiles.toList()),
            ),
        );
      }
      // Sort by file name
      videos.sort((a, b) => compareNatural(a.mainFile.name, b.mainFile.name));
      seasons.add(Season(number: seasonNumber, videos: videos));
      successGroup.add('Season 01');
    } else {
      // Group files with detected season numbers
      for (var seasonNumber in seasonNumbers) {
        final List<Video> videos = [];
        for (var v in pathData.videos) {
          final detectedSeason = await _fetchSeason(v.path);
          if (detectedSeason != null && detectedSeason == seasonNumber) {
            final detectedEpisode = await _fetchEpisode(v.title);
            final Set<File> relatedFiles = {};
            // Get files with same name as the video
            relatedFiles.addAll(
              pathData.otherFiles
                  .where((element) => element.title == v.title)
                  .toSet(),
            );
            // Get files with the same folder name as the video
            relatedFiles.addAll(
              pathData.otherFiles
                  .where((element) => element.parent.name == v.title)
                  .toSet(),
            );
            // Get files with the same detected season and episode number
            // Maybe add option to disable this in the future
            for (var otherFile in pathData.otherFiles) {
              final otherFileSeason = await _fetchSeason(otherFile.path);
              final otherFileEpisode = await _fetchEpisode(otherFile.title);
              if (otherFileSeason != null && otherFileEpisode != null) {
                if (detectedSeason == otherFileSeason &&
                    detectedEpisode == otherFileEpisode) {
                  relatedFiles.add(otherFile);
                }
              }
            }

            videos.add(
              Video(mainFile: v, season: seasonNumber, episode: detectedEpisode)
                ..addedSubtitles.addAll(
                  await _fetchSubtitles(relatedFiles.toList()),
                )
                ..addedAudios.addAll(await _fetchAudios(relatedFiles.toList()))
                ..addedChapters.addAll(
                  await _fetchChapters(relatedFiles.toList()),
                )
                ..addedAttachments.addAll(
                  await _fetchAttachments(relatedFiles.toList()),
                ),
            );
          }
        }

        if (videos.isNotEmpty) {
          // Sort by file name
          videos.sort(
            (a, b) => compareNatural(a.mainFile.name, b.mainFile.name),
          );
          seasons.add(Season(number: seasonNumber, videos: videos));
          successGroup.add('Season $seasonNumber');
        } else {
          failGroup.add('Season $seasonNumber');
        }
      }
    }

    if (seasons.isEmpty) {
      throw 'No correlation between files has been detected.';
    }

    return GroupingResult(
      Series(directory: pathData.mainDir, seasons: seasons),
      failedGroups: Set.from(failGroup.difference(successGroup)),
    );
  }

  static Future<int?> _fetchSeason(String text) async {
    // Match explicit season labels; arbitrary numbers may be years or video specs.
    final match = RegExp(
      AppData.appSettings.scanningPatterns.season,
      caseSensitive: false,
    ).firstMatch(text);
    return match == null ? null : _numberFromMatch(match, useLast: false);
  }

  static Future<int?> _fetchEpisode(String text) async {
    final match = RegExp(
      AppData.appSettings.scanningPatterns.episode,
      caseSensitive: false,
    ).firstMatch(text);
    return match == null ? null : _numberFromMatch(match, useLast: true);
  }

  static int? _numberFromMatch(RegExpMatch match, {required bool useLast}) {
    final numbers = <String>[];
    for (var groupIndex = 1; groupIndex <= match.groupCount; groupIndex++) {
      final group = match.group(groupIndex);
      if (group != null) {
        numbers.addAll(RegExp(r'\d+').allMatches(group).map((m) => m[0]!));
      }
    }
    if (numbers.isEmpty) {
      numbers.addAll(RegExp(r'\d+').allMatches(match[0]!).map((m) => m[0]!));
    }
    if (numbers.isEmpty) return null;
    return int.tryParse(useLast ? numbers.last : numbers.first);
  }

  static Future<bool> _isMovie(PathData pathData) async {
    if (pathData.videos.length > 1) return false;
    for (var dir in pathData.directories) {
      if (await _fetchSeason(dir.name) != null) return false;
    }
    for (var vid in pathData.videos) {
      final season = await _fetchSeason(vid.title);
      final episode = await _fetchEpisode(vid.title);
      if (season != null || episode != null) return false;
    }
    return true;
  }

  static Future<List<AddedTrack>> _fetchAudios(List<File> relatedFiles) async {
    return relatedFiles
        .where((element) => AppData.audioFormats.contains(element.extension))
        .map((e) => AddedTrack(file: e))
        .toList();
  }

  static Future<List<AddedTrack>> _fetchSubtitles(
    List<File> relatedFiles,
  ) async {
    return relatedFiles
        .where((element) => AppData.subtitleFormats.contains(element.extension))
        .map((e) => AddedTrack(file: e))
        .toList();
  }

  static Future<List<AddedTrack>> _fetchChapters(
    List<File> relatedFiles,
  ) async {
    return relatedFiles
        .where((element) => AppData.chapterFormats.contains(element.extension))
        .map((e) => AddedTrack(file: e))
        .toList();
  }

  static Future<List<AddedTrack>> _fetchAttachments(
    List<File> relatedFiles,
  ) async {
    return relatedFiles
        .where(
          (element) =>
              AppData.fontFormats.contains(element.extension) ||
              AppData.imageFormats.contains(element.extension),
        )
        .map((e) => AddedTrack(file: e))
        .toList();
  }
}

class GroupingResult {
  Show show;
  Set<String> failedGroups;
  GroupingResult(this.show, {this.failedGroups = const {}});
}
