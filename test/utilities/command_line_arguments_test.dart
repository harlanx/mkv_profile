import 'package:flutter_test/flutter_test.dart';
import 'package:mkv_profile/utilities/extensions.dart';

void main() {
  group('parseCommandLineArguments', () {
    test('splits options and preserves quoted values with spaces', () {
      expect(parseCommandLineArguments('--track-name 0:"English commentary"'), [
        '--track-name',
        '0:English commentary',
      ]);
    });

    test('preserves empty quoted arguments and escaped whitespace', () {
      expect(parseCommandLineArguments('--title "" --output My\\ File.mkv'), [
        '--title',
        '',
        '--output',
        'My File.mkv',
      ]);
    });

    test('preserves ordinary Windows path separators', () {
      expect(
        parseCommandLineArguments(r'--attachment "C:\Media Files\font.ttf"'),
        ['--attachment', r'C:\Media Files\font.ttf'],
      );
    });

    test('reports an unmatched quote', () {
      expect(
        () => parseCommandLineArguments('--title "English commentary'),
        throwsFormatException,
      );
    });
  });
}
