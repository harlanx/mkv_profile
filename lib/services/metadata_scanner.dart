import 'package:flutter/foundation.dart';

import '../data/app_data.dart';
import '../models/models.dart';
import '../services/app_services.dart';
import '../utilities/utilities.dart';

class MetadataScanner {
  static final String _mediaInfoDebug =
      '${AppData.exeDir.path}\\data\\flutter_assets\\assets\\mediainfo\\MediaInfo.exe';

  static bool active = false;
  static MediaInfoWrapper? _miw;

  /// Loads the native MediaInfo library when available.
  ///
  /// The command-line executable remains available as a fallback if the
  /// library cannot be loaded.
  static void load() {
    if (_miw != null) return;

    try {
      _miw = MediaInfoWrapper(dllPath: AppData.appSettings.mediaInfoPath);
    } catch (_) {
      // The command-line version can still be used by [_readMediaInfoJson].
      _miw = null;
    }
  }

  /// Releases the native library. Safe to call more than once.
  static void unload() {
    final mediaInfo = _miw;
    _miw = null;
    if (mediaInfo == null) return;

    try {
      mediaInfo.close();
    } finally {
      mediaInfo.library.close();
    }
  }

  static Future<MediaInfo> video(File file) async {
    _validateFilePath(file);
    final mkvInfoJson = await Process.run(AppData.appSettings.mkvMergePath, [
      '-J',
      file.path,
    ]);
    final mkvOutput = _processOutput(
      mkvInfoJson,
      toolName: 'mkvmerge',
      file: file,
    );

    final MkvInfo mkvInfo;
    try {
      mkvInfo = MkvInfo.fromJson(mkvOutput);
    } catch (error) {
      throw FormatException(
        'mkvmerge returned invalid metadata for "${file.path}": $error',
      );
    }

    final mediaInfoJson = await _readMediaInfoJson(file);
    final MediaInfo result;
    try {
      result = MediaInfo.fromJson(mediaInfoJson, mkvInfo);
    } catch (error) {
      throw FormatException(
        'MediaInfo returned invalid metadata for "${file.path}": $error',
      );
    }
    if (result.videoInfo.isEmpty) {
      throw StateError('No video track was found in "${file.path}".');
    }
    return result;
  }

  static Future<AudioInfo> audio(File file) async {
    _validateFilePath(file);
    final result = await _readMediaInfo(file);
    if (result.audioInfo.isEmpty) {
      throw StateError('No audio track was found in "${file.path}".');
    }
    return result.audioInfo.first;
  }

  static Future<TextInfo> subtitle(File file) async {
    _validateFilePath(file);
    final result = await _readMediaInfo(file);
    if (result.textInfo.isEmpty) {
      throw StateError('No subtitle track was found in "${file.path}".');
    }
    return result.textInfo.first;
  }

  static Future<MediaInfo> _readMediaInfo(File file) async {
    final json = await _readMediaInfoJson(file);
    try {
      return MediaInfo.fromJson(json, null);
    } catch (error) {
      throw FormatException(
        'MediaInfo returned invalid metadata for "${file.path}": $error',
      );
    }
  }

  static Future<String> _readMediaInfoJson(File file) async {
    Object? libraryError;
    if (kReleaseMode) {
      try {
        final json = _miw?.getJsonInfo(file.path);
        if (json != null && json.trim().isNotEmpty) return json;
      } catch (error) {
        libraryError = error;
      }
    }

    try {
      final result = await Process.run(_mediaInfoDebug, [
        '--Language=raw',
        '--Complete',
        '--output=JSON',
        file.path,
      ], stdoutEncoding: const Utf8Codec());
      final output = _processOutput(result, toolName: 'MediaInfo', file: file);
      if (output.trim().isNotEmpty) return output;
      throw StateError('MediaInfo returned empty output.');
    } catch (error) {
      final libraryDetail = libraryError == null
          ? ''
          : ' The native library also failed: $libraryError.';
      throw StateError(
        'Unable to read metadata for "${file.path}" using MediaInfo: '
        '$error.$libraryDetail',
      );
    }
  }

  static String _processOutput(
    ProcessResult result, {
    required String toolName,
    required File file,
  }) {
    final output = result.stdout?.toString() ?? '';
    if (result.exitCode != 0) {
      final error = result.stderr?.toString().trim();
      throw ProcessException(
        toolName,
        [file.path],
        error == null || error.isEmpty
            ? 'Process exited with code ${result.exitCode}.'
            : error,
        result.exitCode,
      );
    }
    if (output.trim().isEmpty) {
      throw FormatException(
        '$toolName returned empty output for "${file.path}".',
      );
    }
    return output;
  }

  static void _validateFilePath(File file) {
    if (file.path.trim().isEmpty) {
      throw ArgumentError.value(file.path, 'file.path', 'Must not be empty.');
    }
  }
}
