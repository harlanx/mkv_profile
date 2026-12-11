import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/app_data.dart';
import '../models/models.dart';

part 'media_info.freezed.dart';

@freezed
abstract class MediaInfo with _$MediaInfo {
  const factory MediaInfo({
    required String ref,
    required GeneralInfo generalInfo,
    required List<VideoInfo> videoInfo,
    required List<AudioInfo> audioInfo,
    required List<TextInfo> textInfo,
    required List<MenuInfo> menuInfo,
    required List<AttachmentInfo> attachmentInfo,
  }) = _MediaInfo;

  factory MediaInfo.fromJson(String str, MkvInfo? mkvInfo) {
    final decoded = str.trim().isEmpty
        ? const <String, dynamic>{}
        : jsonDecode(str);
    final root = _asMap(decoded);
    final media = _asMap(root['media']);
    final tracks = _asMapList(media['track']);
    final general = tracks.firstWhere(
      (track) => track['@type'] == 'General',
      orElse: () => const <String, dynamic>{},
    );

    return MediaInfo(
      ref: _string(media['@ref']),
      generalInfo: GeneralInfo.fromJson(general),
      videoInfo: tracks
          .where((track) => track['@type'] == 'Video')
          .map((track) => VideoInfo.fromJson(track, mkvInfo))
          .toList(),
      audioInfo: tracks
          .where((track) => track['@type'] == 'Audio')
          .map((track) => AudioInfo.fromJson(track, mkvInfo))
          .toList(),
      textInfo: tracks
          .where((track) => track['@type'] == 'Text')
          .map((track) => TextInfo.fromJson(track, mkvInfo))
          .toList(),
      menuInfo: tracks
          .where((track) => track['@type'] == 'Menu')
          .map(MenuInfo.fromJson)
          .toList(),
      attachmentInfo:
          mkvInfo?.attachmentInfo.map(AttachmentInfo.fromMkvInfo).toList() ??
          const [],
    );
  }
}

@freezed
abstract class GeneralInfo with _$GeneralInfo {
  const factory GeneralInfo({
    String? title,
    required String fileExtension,
    required String format,
    required int fileSize,
  }) = _GeneralInfo;

  factory GeneralInfo.fromJson(Map<String, dynamic> json) {
    return GeneralInfo(
      title: _optionalString(json['Title']),
      fileExtension: _string(json['FileExtension']),
      format: _string(json['Format']),
      fileSize: _integer(json['FileSize']),
    );
  }
}

class VideoInfo extends TrackProperties {
  VideoInfo({
    required this.id,
    this.uid,
    required this.format,
    required this.duration,
    required this.width,
    required this.height,
    required this.frameRate,
    required this.streamSize,
    required this.encoding,
    super.title,
    super.include,
  });

  final int id;
  String? uid;
  final String format;
  final double duration;
  final int width;
  final int height;
  final String frameRate;
  final int? streamSize;
  final String encoding;

  factory VideoInfo.fromJson(Map<String, dynamic> json, MkvInfo? mkvInfo) {
    final id = _integer(json['StreamOrder']);
    final mkvVideoInfo = _findTrack(mkvInfo?.videoInfo, id);
    final format = _string(json['Format']);

    return VideoInfo(
        id: id,
        uid: mkvVideoInfo?.uid ?? id.toString(),
        format: format,
        duration: _decimal(json['Duration']),
        width: _integer(json['Width']),
        height: _integer(json['Height']),
        frameRate: _string(
          json['FrameRate'] ??
              json['FrameRate_Original'] ??
              json['FrameRate_Mode'],
        ),
        streamSize: _optionalInteger(json['StreamSize']),
        encoding: _string(
          json['Encoded_Library_Name'] ?? json['Format_Commercial'],
          fallback: format,
        ),
        title: _optionalString(json['Title']),
      )
      ..language = _language(json)
      ..update(
        isEnabled: mkvVideoInfo?.enabledFlag ?? true,
        isDefault: mkvVideoInfo?.defaultFlag ?? false,
        isOriginal: mkvVideoInfo?.originalFlag ?? false,
        isForced: mkvVideoInfo?.forcedFlag ?? false,
        isCommentary: mkvVideoInfo?.commentaryFlag ?? false,
        isHearingImpaired: mkvVideoInfo?.hearingImpairedFlag ?? false,
        isVisualImpaired: mkvVideoInfo?.visualImpairedFlag ?? false,
        isTextDescription: mkvVideoInfo?.textDescriptionFlag ?? false,
      );
  }
}

class AudioInfo extends TrackProperties {
  AudioInfo({
    required this.id,
    this.uid,
    required this.format,
    required this.duration,
    required this.bitRate,
    required this.channels,
    required this.samplingRate,
    super.title,
    super.include,
  });

  final int id;
  String? uid;
  final String format;
  final double duration;
  final int? bitRate;
  final int channels;
  final int samplingRate;

  factory AudioInfo.fromJson(Map<String, dynamic> json, MkvInfo? mkvInfo) {
    final id = _integer(json['StreamOrder'] ?? json['StreamKindID']);
    final mkvAudioInfo = _findTrack(mkvInfo?.audioInfo, id);

    return AudioInfo(
        id: id,
        uid: mkvAudioInfo?.uid ?? id.toString(),
        format: _string(json['Format']),
        duration: _decimal(json['Duration']),
        bitRate: _optionalInteger(json['BitRate']),
        channels: _integer(json['Channels']),
        samplingRate: _integer(json['SamplingRate']),
        title: _optionalString(json['Title']),
      )
      ..language = _language(json)
      ..update(
        isEnabled: mkvAudioInfo?.enabledFlag ?? true,
        isDefault: mkvAudioInfo?.defaultFlag ?? false,
        isOriginal: mkvAudioInfo?.originalFlag ?? false,
        isForced: mkvAudioInfo?.forcedFlag ?? false,
        isCommentary: mkvAudioInfo?.commentaryFlag ?? false,
        isHearingImpaired: mkvAudioInfo?.hearingImpairedFlag ?? false,
        isVisualImpaired: mkvAudioInfo?.visualImpairedFlag ?? false,
        isTextDescription: mkvAudioInfo?.textDescriptionFlag ?? false,
      );
  }
}

class TextInfo extends TrackProperties {
  TextInfo({
    required this.id,
    this.uid,
    required this.format,
    super.title,
    super.include,
  });

  final int id;
  String? uid;
  final String format;

  factory TextInfo.fromJson(Map<String, dynamic> json, MkvInfo? mkvInfo) {
    final id = _integer(json['StreamOrder'] ?? json['StreamKindID']);
    final mkvTextInfo = _findTrack(mkvInfo?.textInfo, id);

    return TextInfo(
        id: id,
        uid: mkvTextInfo?.uid ?? id.toString(),
        format: _string(json['Format']),
        title: _optionalString(json['Title']),
      )
      ..language = _language(json)
      ..update(
        isEnabled: mkvTextInfo?.enabledFlag ?? true,
        isDefault: mkvTextInfo?.defaultFlag ?? false,
        isOriginal: mkvTextInfo?.originalFlag ?? false,
        isForced: mkvTextInfo?.forcedFlag ?? false,
        isCommentary: mkvTextInfo?.commentaryFlag ?? false,
        isHearingImpaired: mkvTextInfo?.hearingImpairedFlag ?? false,
        isVisualImpaired: mkvTextInfo?.visualImpairedFlag ?? false,
        isTextDescription: mkvTextInfo?.textDescriptionFlag ?? false,
      );
  }
}

@freezed
abstract class MenuInfo with _$MenuInfo {
  const factory MenuInfo({
    required int id,
    required String uid,
    required int count,
    required List<ChapterInfo> chapters,
  }) = _MenuInfo;

  factory MenuInfo.fromJson(Map<String, dynamic> json) {
    final rawChapters = _asMap(json['extra']);
    final chapters = rawChapters.entries
        .where((entry) => _chapterDurationPattern.hasMatch(entry.key))
        .map(ChapterInfo.fromJson)
        .toList();
    final id = _integer(json['StreamOrder'] ?? json['StreamKindID']);

    return MenuInfo(
      id: id,
      uid: id.toString(),
      count: _integer(json['Count'], fallback: chapters.length),
      chapters: chapters,
    );
  }
}

@freezed
abstract class ChapterInfo with _$ChapterInfo {
  const factory ChapterInfo({
    required String title,
    required Duration startsStamp,
  }) = _ChapterInfo;

  factory ChapterInfo.fromJson(MapEntry<String, dynamic> jsonEntry) {
    return ChapterInfo(
      title: _string(jsonEntry.value),
      startsStamp: _parseDurationString(jsonEntry.key),
    );
  }

  static Duration _parseDurationString(String inputString) {
    final match = _chapterDurationPattern.firstMatch(inputString);
    if (match == null) return Duration.zero;
    return Duration(
      hours: int.tryParse(match.group(1)!) ?? 0,
      minutes: int.tryParse(match.group(2)!) ?? 0,
      seconds: int.tryParse(match.group(3)!) ?? 0,
      milliseconds: int.tryParse(match.group(4)!) ?? 0,
    );
  }
}

@freezed
abstract class AttachmentInfo with _$AttachmentInfo {
  const factory AttachmentInfo({
    required int id,
    required String uid,
    required String name,
    required String type,
    required int size,
  }) = _AttachmentInfo;

  factory AttachmentInfo.fromMkvInfo(MkvAttachmentInfo attachmentInfo) {
    return AttachmentInfo(
      id: attachmentInfo.id,
      uid: attachmentInfo.uid,
      name: attachmentInfo.name,
      type: attachmentInfo.type,
      size: attachmentInfo.size,
    );
  }
}

final _chapterDurationPattern = RegExp(r'(\d{2})_(\d{2})_(\d{2})_(\d{3})$');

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

String? _optionalString(Object? value) {
  final result = _string(value);
  return result.isEmpty ? null : result;
}

int _integer(Object? value, {int fallback = 0}) =>
    _optionalInteger(value) ?? fallback;

int? _optionalInteger(Object? value) {
  if (value is int) return value;
  if (value is num) return value.isFinite ? value.toInt() : null;
  return int.tryParse(value?.toString().trim() ?? '');
}

double _decimal(Object? value, {double fallback = 0}) {
  if (value is num) return value.isFinite ? value.toDouble() : fallback;
  final parsed = double.tryParse(value?.toString().trim() ?? '');
  return parsed != null && parsed.isFinite ? parsed : fallback;
}

MkvTrackInfo? _findTrack(List<MkvTrackInfo>? tracks, int id) {
  if (tracks == null) return null;
  for (final track in tracks) {
    if (track.id == id) return track;
  }
  return null;
}

LanguageCode _language(Map<String, dynamic> json) =>
    AppData.languageCodes.identifyByCode(
      _optionalString(json['Language_String3']),
      _optionalString(json['Language']),
    );
