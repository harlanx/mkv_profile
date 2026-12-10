import 'package:freezed_annotation/freezed_annotation.dart';

part 'output_basic.freezed.dart';
part 'output_basic.g.dart';

enum TaskStatus { processing, completed, canceled, error }

DateTime _dateTimeFromJson(int value) =>
    DateTime.fromMillisecondsSinceEpoch(value);
int _dateTimeToJson(DateTime value) => value.millisecondsSinceEpoch;
Duration _durationFromJson(int value) => Duration(seconds: value);
int _durationToJson(Duration value) => value.inSeconds;

@freezed
abstract class OutputInfo with _$OutputInfo {
  const factory OutputInfo({
    required TaskStatus taskStatus,
    required String outputPath,
    @JsonKey(name: 'info') required String log,
  }) = _OutputInfo;

  factory OutputInfo.fromJson(Map<String, dynamic> json) =>
      _$OutputInfoFromJson(json);
}

@freezed
abstract class OutputBasic with _$OutputBasic {
  const factory OutputBasic({
    required String title,
    required String path,
    required String profile,
    required OutputInfo info,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime dateTime,
    @JsonKey(fromJson: _durationFromJson, toJson: _durationToJson)
    required Duration duration,
  }) = _OutputBasic;

  factory OutputBasic.fromJson(Map<String, dynamic> json) =>
      _$OutputBasicFromJson(json);
}
