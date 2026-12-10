// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'output_basic.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OutputInfo _$OutputInfoFromJson(Map<String, dynamic> json) => _OutputInfo(
  taskStatus: $enumDecode(_$TaskStatusEnumMap, json['taskStatus']),
  outputPath: json['outputPath'] as String,
  log: json['info'] as String,
);

Map<String, dynamic> _$OutputInfoToJson(_OutputInfo instance) =>
    <String, dynamic>{
      'taskStatus': _$TaskStatusEnumMap[instance.taskStatus]!,
      'outputPath': instance.outputPath,
      'info': instance.log,
    };

const _$TaskStatusEnumMap = {
  TaskStatus.processing: 'processing',
  TaskStatus.completed: 'completed',
  TaskStatus.canceled: 'canceled',
  TaskStatus.error: 'error',
};

_OutputBasic _$OutputBasicFromJson(Map<String, dynamic> json) => _OutputBasic(
  title: json['title'] as String,
  path: json['path'] as String,
  profile: json['profile'] as String,
  info: OutputInfo.fromJson(json['info'] as Map<String, dynamic>),
  dateTime: _dateTimeFromJson((json['dateTime'] as num).toInt()),
  duration: _durationFromJson((json['duration'] as num).toInt()),
);

Map<String, dynamic> _$OutputBasicToJson(_OutputBasic instance) =>
    <String, dynamic>{
      'title': instance.title,
      'path': instance.path,
      'profile': instance.profile,
      'info': instance.info,
      'dateTime': _dateTimeToJson(instance.dateTime),
      'duration': _durationToJson(instance.duration),
    };
