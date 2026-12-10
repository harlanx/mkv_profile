import 'package:flutter_test/flutter_test.dart';
import 'package:mkv_profile/data/app_settings_notifier.dart';
import 'package:mkv_profile/models/models.dart';

void main() {
  test('settings restore tolerates missing and invalid values', () {
    final defaults = AppSettingsNotifier();
    final restored = defaults.fromJson({
      'recursiveLimit': -1,
      'maximumProcess': 'invalid',
      'textMatchingAlgorithm': 'removedAlgorithm',
      'themeMode': 'removedTheme',
      'accentMode': 'removedAccentMode',
      'customAccent': 'not a color',
      'windowSize': {'width': 0},
      'scanningPatterns': {'season': r'Season (\d+)'},
    });

    expect(restored.recursiveLimit, defaults.recursiveLimit);
    expect(restored.maximumProcess, defaults.maximumProcess);
    expect(restored.textMatchingAlgorithm, defaults.textMatchingAlgorithm);
    expect(restored.themeMode, defaults.themeMode);
    expect(restored.accentMode, defaults.accentMode);
    expect(restored.customAccent, defaults.customAccent);
    expect(restored.windowSize.width, defaults.windowSize.width);
    expect(restored.windowSize.height, defaults.windowSize.height);
    expect(restored.scanningPatterns, defaults.scanningPatterns);
  });

  test('settings restore valid custom scanning patterns', () {
    final defaults = AppSettingsNotifier();
    final restored = defaults.fromJson({
      'scanningPatterns': {'season': r'Season (\d+)', 'episode': r'Ep(\d+)'},
    });

    expect(
      restored.scanningPatterns,
      const ScanningPatterns(season: r'Season (\d+)', episode: r'Ep(\d+)'),
    );
  });
}
