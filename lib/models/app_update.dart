import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_update.freezed.dart';

@freezed
abstract class AppUpdate with _$AppUpdate {
  const factory AppUpdate({
    required bool isOutdated,
    required Map<String, dynamic> info,
    required bool isModifiersOutdated,
    required String modifiersInfo,
    required bool isPatternsOutdated,
    required String patternsInfo,
  }) = _AppUpdate;
}
