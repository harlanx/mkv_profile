import 'package:freezed_annotation/freezed_annotation.dart';

part 'scanning_patterns.freezed.dart';
part 'scanning_patterns.g.dart';

@freezed
abstract class ScanningPatterns with _$ScanningPatterns {
  const factory ScanningPatterns({
    required String season,
    required String episode,
  }) = _ScanningPatterns;

  factory ScanningPatterns.fromJson(Map<String, dynamic> json) =>
      _$ScanningPatternsFromJson(json);
}
