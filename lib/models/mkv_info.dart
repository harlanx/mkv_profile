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
    final Map<String, dynamic> json =
        jsonDecode(MkvInfo.preprocessJsonString(str, 16));
    final tracks = json['tracks'] as List;
    final attachments = json['attachments'] as List;

    return MkvInfo(
      fileName: json['file_name'] as String,
      videoInfo: tracks
          .where((item) => item['type'] == 'video')
          .map((item) => MkvTrackInfo.fromJson(item as Map<String, dynamic>))
          .toList(),
      audioInfo: tracks
          .where((item) => item['type'] == 'audio')
          .map((item) => MkvTrackInfo.fromJson(item as Map<String, dynamic>))
          .toList(),
      textInfo: tracks
          .where((item) => item['type'] == 'subtitles')
          .map((item) => MkvTrackInfo.fromJson(item as Map<String, dynamic>))
          .toList(),
      attachmentInfo: attachments
          .map(
            (item) => MkvAttachmentInfo.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  /// Quotes long integer tokens so JSON decoding does not lose their precision.
  static String preprocessJsonString(String jsonString, int maxLength) {
    final numberRegex = RegExp(
      r'(?<![\d."])[+-]?\b\d{' + maxLength.toString() + r',}\b(?![\d."])',
    );
    return jsonString.replaceAllMapped(
      numberRegex,
      (match) => '"${match.group(0)!}"',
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
    final props = json['properties'] as Map<String, dynamic>;
    return MkvTrackInfo(
      id: json['id'] as int,
      uid: props['uid']?.toString() ?? json.hashCode.toString(),
      enabledFlag: props['enabled_track'] as bool? ?? true,
      defaultFlag: props['default_track'] as bool? ?? false,
      originalFlag: props['flag_original'] as bool? ?? false,
      forcedFlag: props['forced_track'] as bool? ?? false,
      commentaryFlag: props['flag_commentary'] as bool? ?? false,
      hearingImpairedFlag: props['flag_hearing_impaired'] as bool? ?? false,
      visualImpairedFlag: props['flag_visual_impaired'] as bool? ?? false,
      textDescriptionFlag: props['flag_text_descriptions'] as bool? ?? false,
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
    final props = json['properties'] as Map<String, dynamic>;
    return MkvAttachmentInfo(
      id: json['id'] as int,
      uid: props['uid'].toString(),
      name: json['file_name'] as String,
      type: json['content_type'] as String,
      size: json['size'] as int,
    );
  }
}
