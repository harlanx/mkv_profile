// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => UserProfile(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  isDefault: json['isDefault'] as bool,
  showTitleFormat: json['showTitleFormat'] as String? ?? '',
  videoTitleFormat: json['videoTitleFormat'] as String? ?? '',
  audioTitleFormat: json['audioTitleFormat'] as String? ?? '',
  subtitleTitleFormat: json['subtitleTitleFormat'] as String? ?? '',
  videoExtraOptions: json['videoExtraOptions'] as String? ?? '',
  audioExtraOptions: json['audioExtraOptions'] as String? ?? '',
  subtitleExtraOptions: json['subtitleExtraOptions'] as String? ?? '',
  attachmentExtraOptions: json['attachmentExtraOptions'] as String? ?? '',
  defaultAudioLanguage: json['defaultAudioLanguage'] as String? ?? '',
  audioLanguages:
      (json['audioLanguages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  defaultSubtitleLanguage: json['defaultSubtitleLanguage'] as String? ?? '',
  subtitleLanguages:
      (json['subtitleLanguages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  defaultFlagOrder:
      (json['defaultFlagOrder'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  modifiers:
      (json['modifiers'] as List<dynamic>?)
          ?.map((e) => TextModifier.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  useFolderName: json['useFolderName'] as bool? ?? true,
  aiProvider: json['aiProvider'] as String? ?? '',
);

Map<String, dynamic> _$UserProfileToJson(UserProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isDefault': instance.isDefault,
      'showTitleFormat': instance.showTitleFormat,
      'videoTitleFormat': instance.videoTitleFormat,
      'audioTitleFormat': instance.audioTitleFormat,
      'subtitleTitleFormat': instance.subtitleTitleFormat,
      'videoExtraOptions': instance.videoExtraOptions,
      'audioExtraOptions': instance.audioExtraOptions,
      'subtitleExtraOptions': instance.subtitleExtraOptions,
      'attachmentExtraOptions': instance.attachmentExtraOptions,
      'defaultAudioLanguage': instance.defaultAudioLanguage,
      'audioLanguages': instance.audioLanguages,
      'defaultSubtitleLanguage': instance.defaultSubtitleLanguage,
      'subtitleLanguages': instance.subtitleLanguages,
      'defaultFlagOrder': instance.defaultFlagOrder,
      'modifiers': instance.modifiers,
      'useFolderName': instance.useFolderName,
      'aiProvider': instance.aiProvider,
    };

TextModifier _$TextModifierFromJson(Map<String, dynamic> json) => TextModifier(
  id: (json['id'] as num).toInt(),
  replacement: json['replacement'] as String,
  replaceables: (json['replaceables'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  caseSensitive: json['caseSensitive'] as bool? ?? false,
);

Map<String, dynamic> _$TextModifierToJson(TextModifier instance) =>
    <String, dynamic>{
      'id': instance.id,
      'replacement': instance.replacement,
      'replaceables': instance.replaceables,
    };
