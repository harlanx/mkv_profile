import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mkv_profile/data/app_data.dart';
import 'package:mkv_profile/models/models.dart';
import 'package:mkv_profile/services/file_grouper.dart';
import 'package:mkv_profile/services/path_scanner.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await AppData.languageCodes.load();
  });

  group('FileGrouper', () {
    late Directory root;
    late ScanningPatterns originalPatterns;

    setUp(() async {
      root = await Directory.systemTemp.createTemp('mkv_profile_group_');
      originalPatterns = AppData.appSettings.scanningPatterns;
      AppData.appSettings.updateScanningPatterns(
        const ScanningPatterns(
          season: r'Season[_ ]+(\d+)',
          episode: r'Ep(\d+)',
        ),
      );
    });

    tearDown(() async {
      AppData.appSettings.updateScanningPatterns(originalPatterns);
      if (await root.exists()) await root.delete(recursive: true);
    });

    test('uses configured season and episode regular expressions', () async {
      final seasonDirectory = Directory(
        '${root.path}${Platform.pathSeparator}Season_03',
      );
      await seasonDirectory.create();
      final video = File(
        '${seasonDirectory.path}${Platform.pathSeparator}Example Ep04.mkv',
      );
      final result = await FileGrouper.group(
        PathData(directories: [root, seasonDirectory], files: [video]),
      );

      expect(result.show, isA<Series>());
      final series = result.show as Series;
      expect(series.seasons.single.number, 3);
      expect(series.allVideos.single.episode, 4);
    });
  });
}
