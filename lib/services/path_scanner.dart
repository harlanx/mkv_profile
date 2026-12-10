import '../data/app_data.dart';
import '../models/scan_error.dart';
import '../services/app_services.dart';
import '../utilities/utilities.dart';

class PathScanner {
  static Future<GroupingResult> scan(String path) async {
    final inputPath = path.trim();
    if (inputPath.isEmpty) {
      throw ArgumentError.value(path, 'path', 'A path is required.');
    }

    final entityType = await FileSystemEntity.type(
      inputPath,
      followLinks: true,
    );
    final dir = switch (entityType) {
      FileSystemEntityType.directory => Directory(inputPath),
      FileSystemEntityType.file => File(inputPath).parent,
      _ => throw FileSystemException('Path does not exist.', inputPath),
    };
    final dirContents = await _recursiveScan(dir);
    _isForGrouping(dirContents);
    return await FileGrouper.group(dirContents);
  }

  static Future<PathData> _recursiveScan(Directory dir) async {
    final dirMain = dir.list(recursive: true);
    final List<File> files = [];
    final dirs = [dir];
    await for (final FileSystemEntity entity in dirMain) {
      if (entity is File) {
        files.add(entity);
      } else if (entity is Directory) {
        if (dirs.length > AppData.appSettings.recursiveLimit) {
          throw const ScanFailure(ScanFailureKind.directoryLimit);
        } else {
          dirs.add(entity);
        }
      }
    }
    return PathData(directories: dirs, files: files);
  }

  static void _isForGrouping(PathData data) {
    if (data.videos.isEmpty) {
      throw const ScanFailure(ScanFailureKind.noVideos);
    }
  }
}

class PathData {
  final List<Directory> directories;
  final List<File> files;
  late final Directory mainDir;
  late final List<File> videos;
  late final List<File> otherFiles;

  PathData({required this.directories, required this.files}) {
    mainDir = directories.first;
    videos = files
        .where((item) => AppData.videoFormats.contains(item.extension))
        .toList();
    otherFiles = files
        .where((item) => !AppData.videoFormats.contains(item.extension))
        .toList();
  }
}
