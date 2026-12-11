import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'mkv_info.freezed.dart';

@freezed
abstract class MkvInfo with _$MkvInfo {
  const factory MkvInfo({
    required String fileName,
    required List<MkvTrackInfo> videoInfo,
    required List<MkvTrackInfo> audioInfo,
    required List<MkvTrackInfo> textInfo,
    required List<MkvAttachmentInfo> attachmentInfo,
  }) = _MkvInfo;

  factory MkvInfo.fromJson(String str) {
    final decoded = str.trim().isEmpty
        ? const <String, dynamic>{}
        : jsonDecode(preprocessJsonString(str, 16));
    final json = _asMap(decoded);
    final tracks = _asMapList(json['tracks']);
    final attachments = _asMapList(json['attachments']);

    return MkvInfo(
      fileName: _string(json['file_name']),
      videoInfo: tracks
          .where((track) => track['type'] == 'video')
          .map(MkvTrackInfo.fromJson)
          .toList(),
      audioInfo: tracks
          .where((track) => track['type'] == 'audio')
          .map(MkvTrackInfo.fromJson)
          .toList(),
      textInfo: tracks
          .where((track) => track['type'] == 'subtitles')
          .map(MkvTrackInfo.fromJson)
          .toList(),
      attachmentInfo: attachments.map(MkvAttachmentInfo.fromJson).toList(),
    );
  }

  /// Quotes long integer tokens so JSON decoding does not lose their precision.
  static String preprocessJsonString(String jsonString, int maxLength) {
    if (jsonString.isEmpty || maxLength <= 0) return jsonString;
    final numberRegex = RegExp(
      r'(?<![\d."])[+-]?\b\d{' + maxLength.toString() + r',}\b(?![\d."])',
    );
    return jsonString.replaceAllMapped(
      numberRegex,
      (match) => '"${match.group(0) ?? ''}"',
    );
  }
}

@freezed
abstract class MkvTrackInfo with _$MkvTrackInfo {
  const factory MkvTrackInfo({
    required int id,
    required String uid,
    required bool enabledFlag,
    required bool defaultFlag,
    required bool originalFlag,
    required bool forcedFlag,
    required bool commentaryFlag,
    required bool hearingImpairedFlag,
    required bool visualImpairedFlag,
    required bool textDescriptionFlag,
  }) = _MkvTrackInfo;

  factory MkvTrackInfo.fromJson(Map<String, dynamic> json) {
    final props = _asMap(json['properties']);
    final id = _integer(json['id']);
    return MkvTrackInfo(
      id: id,
      uid: _string(props['uid'], fallback: id.toString()),
      enabledFlag: _boolean(props['enabled_track'], fallback: true),
      defaultFlag: _boolean(props['default_track']),
      originalFlag: _boolean(props['flag_original']),
      forcedFlag: _boolean(props['forced_track']),
      commentaryFlag: _boolean(props['flag_commentary']),
      hearingImpairedFlag: _boolean(props['flag_hearing_impaired']),
      visualImpairedFlag: _boolean(props['flag_visual_impaired']),
      textDescriptionFlag: _boolean(props['flag_text_descriptions']),
    );
  }
}

@freezed
abstract class MkvAttachmentInfo with _$MkvAttachmentInfo {
  const factory MkvAttachmentInfo({
    required int id,
    required String uid,
    required String name,
    required String type,
    required int size,
  }) = _MkvAttachmentInfo;

  factory MkvAttachmentInfo.fromJson(Map<String, dynamic> json) {
    final props = _asMap(json['properties']);
    final id = _integer(json['id']);
    return MkvAttachmentInfo(
      id: id,
      uid: _string(props['uid'], fallback: id.toString()),
      name: _string(json['file_name']),
      type: _string(props['content_type']),
      size: _integer(props['size']),
    );
  }
}

Map<String, dynamic> _asMap(Object? value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  return const <String, dynamic>{};
}

List<Map<String, dynamic>> _asMapList(Object? value) {
  if (value is! List) return const [];
  return value.whereType<Map>().map(_asMap).toList();
}

String _string(Object? value, {String fallback = ''}) {
  if (value == null) return fallback;
  final result = value.toString().trim();
  return result.isEmpty ? fallback : result;
}

int _integer(Object? value, {int fallback = 0}) {
  if (value is int) return value;
  if (value is num) return value.isFinite ? value.toInt() : fallback;
  return int.tryParse(value?.toString().trim() ?? '') ?? fallback;
}

bool _boolean(Object? value, {bool fallback = false}) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  switch (value?.toString().trim().toLowerCase()) {
    case 'true':
    case 'yes':
    case '1':
      return true;
    case 'false':
    case 'no':
    case '0':
      return false;
    default:
      return fallback;
  }
}
