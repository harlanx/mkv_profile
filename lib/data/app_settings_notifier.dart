import 'package:fluent_ui/fluent_ui.dart';

import 'package:system_theme/system_theme.dart';

import 'windows_accent_palette.dart';

import '../data/app_data.dart';
import '../models/models.dart';
import '../utilities/utilities.dart';

enum AccentMode { system, custom }

class AppSettingsNotifier extends ChangeNotifier {
  AppSettingsNotifier({
    this.recursiveLimit = 20,
    this.maximumProcess = 1,
    this.textMatchingAlgorithm = MatchingAlgorithm.jaroWrinkler,
    this.themeMode = ThemeMode.system,
    this.accentMode = AccentMode.custom,
    this.customAccent = const Color(0xff468600),
    this.locale = const Locale('en'),
    this.windowSize = const Size(1280, 720),
    this.isMaximized = false,
    this.folderPanelWidth = 300,
    this.infoPanelWidth = 500,
  }) : mediaInfoPath =
           '${AppData.exeDir.path}\\data\\flutter_assets\\assets\\mediainfo\\MediaInfo.dll',
       mkvMergePath =
           '${AppData.exeDir.path}\\data\\flutter_assets\\assets\\mkvmerge\\mkvmerge.exe',
       scanningPatterns = ScanningPatterns(
         season: r'\b(?:Season|S)[ ._-]?\d{1,3}(?=\b|e)',
         episode: r'\bS\d{1,3}\s*E\s*\d{1,4}\b|\b\d{1,3}x\d{1,4}\b|\bE\s*\d{1,4}\b|\b(?:Episode|Ep)[ ._-]?\d{1,4}\b',
       );

  int recursiveLimit;
  int maximumProcess;
  MatchingAlgorithm textMatchingAlgorithm;
  ThemeMode themeMode;
  AccentMode accentMode;
  Color customAccent;
  Locale locale;
  Size windowSize;
  bool isMaximized;

  // Width sizes
  double folderPanelWidth;
  double infoPanelWidth;

  // Tools path
  String mediaInfoPath;
  String mkvMergePath;

  // Scanning patterns;
  ScanningPatterns scanningPatterns;

  AppSettingsNotifier fromJson(Map<String, dynamic> json) {
    final rawWindowSize = json['windowSize'];
    final windowSize = rawWindowSize is Map
        ? rawWindowSize
        : const <String, dynamic>{};
    final rawPatterns = json['scanningPatterns'];
    var patterns = scanningPatterns;
    if (rawPatterns is Map) {
      try {
        final restoredPatterns = ScanningPatterns.fromJson(
          Map<String, dynamic>.from(rawPatterns),
        );
        _validateScanningPatterns(restoredPatterns);
        patterns = restoredPatterns;
      } on Object catch (error) {
        debugPrint('Ignoring invalid scanning patterns: $error');
      }
    }

    final restoredRecursiveLimit = _readInt(
      json['recursiveLimit'],
      recursiveLimit,
    );
    final restoredMaximumProcess = _readInt(
      json['maximumProcess'],
      maximumProcess,
    );

    return AppSettingsNotifier(
        recursiveLimit: restoredRecursiveLimit > 0
            ? restoredRecursiveLimit
            : recursiveLimit,
        maximumProcess: restoredMaximumProcess > 0
            ? restoredMaximumProcess
            : maximumProcess,
        textMatchingAlgorithm: _readEnum(
          MatchingAlgorithm.values,
          json['textMatchingAlgorithm'],
          textMatchingAlgorithm,
        ),
        themeMode: _readEnum(ThemeMode.values, json['themeMode'], themeMode),
        accentMode: _readEnum(
          AccentMode.values,
          json['accentMode'],
          accentMode,
        ),
        customAccent: Color(
          _readInt(json['customAccent'], customAccent.toARGB32()),
        ),
        locale: Locale(_readString(json['locale'], locale.languageCode)),
        windowSize: Size(
          _readPositiveDouble(windowSize['width'], this.windowSize.width),
          _readPositiveDouble(windowSize['height'], this.windowSize.height),
        ),
        isMaximized: _readBool(json['isMaximized'], isMaximized),
        folderPanelWidth: _readPositiveDouble(
          json['folderPanelWidth'],
          folderPanelWidth,
        ),
        infoPanelWidth: _readPositiveDouble(
          json['infoPanelWidth'],
          infoPanelWidth,
        ),
      )
      ..mediaInfoPath = _readString(json['mediaInfoPath'], mediaInfoPath)
      ..mkvMergePath = _readString(json['mkvMergePath'], mkvMergePath)
      ..scanningPatterns = patterns;
  }

  int _readInt(Object? value, int fallback) =>
      value is num ? value.toInt() : fallback;

  double _readPositiveDouble(Object? value, double fallback) =>
      value is num && value.isFinite && value > 0 ? value.toDouble() : fallback;

  bool _readBool(Object? value, bool fallback) =>
      value is bool ? value : fallback;

  String _readString(Object? value, String fallback) =>
      value is String && value.isNotEmpty ? value : fallback;

  T _readEnum<T extends Enum>(List<T> values, Object? name, T fallback) {
    for (final value in values) {
      if (value.name == name) return value;
    }
    return fallback;
  }

  void _validateScanningPatterns(ScanningPatterns patterns) {
    if (patterns.season.trim().isEmpty || patterns.episode.trim().isEmpty) {
      throw const FormatException('Scanning patterns cannot be empty.');
    }
    RegExp(patterns.season);
    RegExp(patterns.episode);
  }

  Map<String, dynamic> toJson() => {
    'recursiveLimit': recursiveLimit,
    'maximumProcess': maximumProcess,
    'textMatchingAlgorithm': textMatchingAlgorithm.name,
    'themeMode': themeMode.name,
    'accentMode': accentMode.name,
    'customAccent': customAccent.toARGB32(),
    'locale': locale.languageCode,
    'windowSize': {'width': windowSize.width, 'height': windowSize.height},
    'isMaximized': isMaximized,
    'folderPanelWidth': folderPanelWidth,
    'infoPanelWidth': infoPanelWidth,
    'mediaInfoPath': mediaInfoPath,
    'mkvMergePath': mkvMergePath,
    'scanningPatterns': scanningPatterns,
  };

  void load() {
    final appSettingsJson = AppDatabase.getString('AppSettings');

    if (appSettingsJson != null) {
      try {
        final decoded = jsonDecode(appSettingsJson);
        if (decoded is! Map) {
          throw const FormatException('Settings must be a JSON object.');
        }
        final data = fromJson(Map<String, dynamic>.from(decoded));
        recursiveLimit = data.recursiveLimit;
        maximumProcess = data.maximumProcess;
        textMatchingAlgorithm = data.textMatchingAlgorithm;
        themeMode = data.themeMode;
        accentMode = data.accentMode;
        customAccent = data.customAccent;
        locale = data.locale;
        windowSize = data.windowSize;
        isMaximized = data.isMaximized;
        folderPanelWidth = data.folderPanelWidth;
        infoPanelWidth = data.infoPanelWidth;
        mediaInfoPath = data.mediaInfoPath;
        mkvMergePath = data.mkvMergePath;
        scanningPatterns = data.scanningPatterns;
      } on Object catch (error) {
        debugPrint('Ignoring invalid saved app settings: $error');
      }
    }
  }

  Future<void> save() async {
    final toBeSaved = jsonEncode(this);
    await AppDatabase.setString('AppSettings', toBeSaved);
  }

  void setRecursiveLimit(int limit) {
    recursiveLimit = limit;
    notifyListeners();
  }

  void setMaximumProcess(int limit) {
    maximumProcess = limit;
    notifyListeners();
  }

  void setTextAlgorithm(MatchingAlgorithm algorithm) {
    textMatchingAlgorithm = algorithm;
    notifyListeners();
  }

  void setThemeMode(ThemeMode themeMode) {
    this.themeMode = themeMode;
    notifyListeners();
  }

  void setAccentMode(AccentMode accentMode) {
    this.accentMode = accentMode;
    notifyListeners();
  }

  void setAccentColor(Color customAccent) {
    this.customAccent = customAccent;
    notifyListeners();
  }

  void setLocale(Locale locale) {
    this.locale = locale;
    notifyListeners();
  }

  Future<void> updateMediaInfoPath(String path) async {
    mediaInfoPath = path;
    await AppData.checkMediaInfo();
    notifyListeners();
  }

  Future<void> updateMkvMergePath(String path) async {
    mkvMergePath = path;
    await AppData.checkMkvMerge();
    notifyListeners();
  }

  void updateScanningPatterns(ScanningPatterns scanningPatterns) {
    try {
      _validateScanningPatterns(scanningPatterns);
    } on Object catch (error) {
      debugPrint('Ignoring invalid scanning patterns: $error');
      return;
    }
    this.scanningPatterns = scanningPatterns;
    notifyListeners();
  }

  /// Returns the selected custom color as a Windows-style accent ramp.
  AccentColor get accentColor {
    if (accentMode == AccentMode.system) {
      return _systemAccent;
    }
    return _customAccentFor();
  }

  late AccentColor _systemAccent;

  set currentSystemAccent(SystemAccentColor systemAccent) {
    _systemAccent = AccentColor.swatch({
      'darkest': systemAccent.darkest,
      'darker': systemAccent.darker,
      'dark': systemAccent.dark,
      'normal': systemAccent.accent,
      'light': systemAccent.light,
      'lighter': systemAccent.lighter,
      'lightest': systemAccent.lightest,
    });
  }

  AccentColor _customAccentFor() {
    return WindowsAccentPalette.fromColor(customAccent).toFluentAccentColor();
  }

  FluentThemeData get lightTheme => _buildTheme(Brightness.light);

  FluentThemeData get darkTheme => _buildTheme(Brightness.dark);

  FluentThemeData _buildTheme(Brightness brightness) {
    final theme = FluentThemeData(
      brightness: brightness,
      accentColor: accentMode == AccentMode.system
          ? accentColor
          : _customAccentFor(),
      visualDensity: VisualDensity.standard,
      tooltipTheme: const TooltipThemeData(
        padding: EdgeInsets.all(8),
        showDuration: Duration.zero,
        waitDuration: Duration(milliseconds: 300),
      ),
    );

    return theme.copyWith(
      infoBarTheme: InfoBarThemeData(
        decoration: (severity) {
          final color = switch (severity) {
            InfoBarSeverity.info => theme.menuColor,
            InfoBarSeverity.warning =>
              theme.resources.systemFillColorCautionBackground,
            InfoBarSeverity.success =>
              theme.resources.systemFillColorSuccessBackground,
            InfoBarSeverity.error =>
              theme.resources.systemFillColorCriticalBackground,
          };
          return BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: theme.resources.cardStrokeColorDefault),
          );
        },
      ),
    );
  }
}
