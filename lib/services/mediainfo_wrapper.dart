import 'dart:ffi';

import 'package:ffi/ffi.dart';

typedef MediaInfoNewNative = Pointer<Void> Function();
typedef MediaInfoNewDart = Pointer<Void> Function();

typedef MediaInfoNewQuickNative = Pointer<Void> Function(
  Pointer<Utf16>,
  Pointer<Utf16>,
);
typedef MediaInfoNewQuickDart = Pointer<Void> Function(
  Pointer<Utf16>,
  Pointer<Utf16>,
);

typedef MediaInfoDeleteNative = Void Function(Pointer<Void>);
typedef MediaInfoDeleteDart = void Function(Pointer<Void>);

typedef MediaInfoOpenNative = Size Function(Pointer<Void>, Pointer<Utf16>);
typedef MediaInfoOpenDart = int Function(Pointer<Void>, Pointer<Utf16>);

typedef MediaInfoOptionNative = Pointer<Utf16> Function(
  Pointer<Void>,
  Pointer<Utf16>,
  Pointer<Utf16>,
);
typedef MediaInfoOptionDart = Pointer<Utf16> Function(
  Pointer<Void>,
  Pointer<Utf16>,
  Pointer<Utf16>,
);

typedef MediaInfoInformNative = Pointer<Utf16> Function(Pointer<Void>, Uint32);
typedef MediaInfoInformDart = Pointer<Utf16> Function(Pointer<Void>, int);

typedef MediaInfoCloseNative = Void Function(Pointer<Void>);
typedef MediaInfoCloseDart = void Function(Pointer<Void>);

/// A small, synchronous wrapper around the MediaInfo C interface.
///
/// This wrapper owns the MediaInfo handle it creates. Call [close] when the
/// wrapper is no longer needed; [getJsonInfo] also closes its per-file handle
/// automatically, including when an operation throws.
class MediaInfoWrapper {
  MediaInfoWrapper({required this.dllPath})
    : library = DynamicLibrary.open(dllPath) {
    _new = library.lookupFunction<MediaInfoNewNative, MediaInfoNewDart>(
      'MediaInfo_New',
    );
    _newQuick = library
        .lookupFunction<MediaInfoNewQuickNative, MediaInfoNewQuickDart>(
          'MediaInfo_New_Quick',
        );
    _delete = library
        .lookupFunction<MediaInfoDeleteNative, MediaInfoDeleteDart>(
          'MediaInfo_Delete',
        );
    _open = library.lookupFunction<MediaInfoOpenNative, MediaInfoOpenDart>(
      'MediaInfo_Open',
    );
    _option = library
        .lookupFunction<MediaInfoOptionNative, MediaInfoOptionDart>(
          'MediaInfo_Option',
        );
    _inform = library
        .lookupFunction<MediaInfoInformNative, MediaInfoInformDart>(
          'MediaInfo_Inform',
        );
    _close = library.lookupFunction<MediaInfoCloseNative, MediaInfoCloseDart>(
      'MediaInfo_Close',
    );
  }

  final String dllPath;
  final DynamicLibrary library;

  late final MediaInfoNewDart _new;
  late final MediaInfoNewQuickDart _newQuick;
  late final MediaInfoDeleteDart _delete;
  late final MediaInfoOpenDart _open;
  late final MediaInfoOptionDart _option;
  late final MediaInfoInformDart _inform;
  late final MediaInfoCloseDart _close;

  Pointer<Void>? _handle;

  /// Opens [filePath], replacing and releasing any previously opened handle.
  void open(String filePath) {
    _releaseHandle();
    final handle = _new();
    if (handle == nullptr) {
      throw StateError('MediaInfo_New returned a null handle.');
    }
    _handle = handle;

    final path = filePath.toNativeUtf16();
    try {
      _open(handle, path);
    } finally {
      calloc.free(path);
    }
  }

  /// Opens [filePath] with MediaInfo's quick constructor.
  void quickOpen(String filePath, {String options = ''}) {
    _releaseHandle();
    final path = filePath.toNativeUtf16();
    final nativeOptions = options.toNativeUtf16();
    try {
      final handle = _newQuick(path, nativeOptions);
      if (handle == nullptr) {
        throw StateError('MediaInfo_New_Quick returned a null handle.');
      }
      _handle = handle;
    } finally {
      calloc
        ..free(path)
        ..free(nativeOptions);
    }
  }

  /// Gets or sets a MediaInfo option. A null handle uses global options.
  String option(String option, {String value = ''}) {
    final optionName = option.toNativeUtf16();
    final optionValue = value.toNativeUtf16();
    try {
      final result = _option(_handle ?? nullptr, optionName, optionValue);
      return result == nullptr ? '' : result.toDartString();
    } finally {
      calloc
        ..free(optionName)
        ..free(optionValue);
    }
  }

  /// Returns the current handle's inform string, or null when MediaInfo gives
  /// no result.
  String? get inform {
    final handle = _handle;
    if (handle == null || handle == nullptr) {
      throw StateError('Open a MediaInfo file before requesting inform.');
    }
    final info = _inform(handle, 0);
    return info == nullptr ? null : info.toDartString();
  }

  /// Reads complete JSON metadata for a file and releases its handle.
  String? getJsonInfo(String filePath) {
    try {
      // Language must be set before opening the file. See:
      // https://sourceforge.net/p/mediainfo/discussion/297610/thread/07967637/
      option('Language', value: 'raw');
      open(filePath);
      option('Complete', value: '1');
      option('output', value: 'JSON');
      return inform;
    } finally {
      close();
    }
  }

  /// Closes and deletes the current MediaInfo handle. Safe to call repeatedly.
  void close() => _releaseHandle();

  void _releaseHandle() {
    final handle = _handle;
    _handle = null;
    if (handle == null || handle == nullptr) return;

    try {
      _close(handle);
    } finally {
      _delete(handle);
    }
  }
}
