import 'package:freezed_annotation/freezed_annotation.dart';

part 'scan_error.freezed.dart';

@freezed
abstract class ScanError with _$ScanError implements Exception {
  const factory ScanError(String reason, String path) = _ScanError;
}
