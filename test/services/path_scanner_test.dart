import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mkv_profile/data/app_data.dart';
import 'package:mkv_profile/models/models.dart';
import 'package:mkv_profile/services/path_scanner.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await AppData.languageCodes.load();
  });

  test('rejects an empty path with a useful argument error', () async {
    await expectLater(PathScanner.scan(''), throwsArgumentError);
  });

  test('reports a missing path as a filesystem error', () async {
    final missingPath =
        '${Directory.systemTemp.path}${Platform.pathSeparator}'
        'mkv_profile_missing_${DateTime.now().microsecondsSinceEpoch}';
    await expectLater(
      PathScanner.scan(missingPath),
      throwsA(isA<FileSystemException>()),
    );
  });

  test('accepts a video file path by scanning its parent directory', () async {
    final directory = await Directory.systemTemp.createTemp(
      'mkv_profile_file_',
    );
    addTearDown(() => directory.delete(recursive: true));
    final video = File('${directory.path}${Platform.pathSeparator}Film.mkv');
    await video.create();

    final result = await PathScanner.scan(video.path);

    expect(result.show, isA<Movie>());
    expect(result.show.directory.path, directory.path);
  });
}
