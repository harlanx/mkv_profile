import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mkv_profile/utilities/extensions.dart';
import 'package:path/path.dart' as path;

void main() {
  test('normalizes redundant path segments', () {
    final base = Directory.systemTemp.path;
    final first = path.join(base, 'media', '..', 'shows');
    final second = path.join(base, 'shows');

    expect(normalizePathKey(first), normalizePathKey(second));
  });

  test('compares Windows paths without regard to case', () {
    if (!Platform.isWindows) return;

    final first = r'C:\Media\Shows\Example';
    final second = r'c:\media\shows\example';
    expect(normalizePathKey(first), normalizePathKey(second));
  });
}
