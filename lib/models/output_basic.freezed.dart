// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'output_basic.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OutputInfo {

 TaskStatus get taskStatus; String get outputPath;@JsonKey(name: 'info') String get log;
/// Create a copy of OutputInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutputInfoCopyWith<OutputInfo> get copyWith => _$OutputInfoCopyWithImpl<OutputInfo>(this as OutputInfo, _$identity);

  /// Serializes this OutputInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OutputInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutputInfo&&(identical(other.taskStatus, _this.taskStatus) || other.taskStatus == _this.taskStatus)&&(identical(other.outputPath, _this.outputPath) || other.outputPath == _this.outputPath)&&(identical(other.log, _this.log) || other.log == _this.log));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OutputInfo;
  return Object.hash(runtimeType,_this.taskStatus,_this.outputPath,_this.log);
}

@override
String toString() {
  final _this = this as OutputInfo;
  return 'OutputInfo(taskStatus: ${_this.taskStatus}, outputPath: ${_this.outputPath}, log: ${_this.log})';
}


}

/// @nodoc
abstract mixin class $OutputInfoCopyWith<$Res>  {
  factory $OutputInfoCopyWith(OutputInfo value, $Res Function(OutputInfo) _then) = _$OutputInfoCopyWithImpl;
@useResult
$Res call({
 TaskStatus taskStatus, String outputPath,@JsonKey(name: 'info') String log
});




}
/// @nodoc
class _$OutputInfoCopyWithImpl<$Res>
    implements $OutputInfoCopyWith<$Res> {
  _$OutputInfoCopyWithImpl(this._self, this._then);

  final OutputInfo _self;
  final $Res Function(OutputInfo) _then;

/// Create a copy of OutputInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskStatus = null,Object? outputPath = null,Object? log = null,}) {
  return _then(OutputInfo(
taskStatus: null == taskStatus ? _self.taskStatus : taskStatus // ignore: cast_nullable_to_non_nullable
as TaskStatus,outputPath: null == outputPath ? _self.outputPath : outputPath // ignore: cast_nullable_to_non_nullable
as String,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OutputInfo].
extension OutputInfoPatterns on OutputInfo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutputInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutputInfo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutputInfo value)  $default,){
final _that = this;
switch (_that) {
case _OutputInfo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutputInfo value)?  $default,){
final _that = this;
switch (_that) {
case _OutputInfo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TaskStatus taskStatus,  String outputPath, @JsonKey(name: 'info')  String log)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutputInfo() when $default != null:
return $default(_that.taskStatus,_that.outputPath,_that.log);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TaskStatus taskStatus,  String outputPath, @JsonKey(name: 'info')  String log)  $default,) {final _that = this;
switch (_that) {
case _OutputInfo():
return $default(_that.taskStatus,_that.outputPath,_that.log);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TaskStatus taskStatus,  String outputPath, @JsonKey(name: 'info')  String log)?  $default,) {final _that = this;
switch (_that) {
case _OutputInfo() when $default != null:
return $default(_that.taskStatus,_that.outputPath,_that.log);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OutputInfo implements OutputInfo {
  const _OutputInfo({required this.taskStatus, required this.outputPath, @JsonKey(name: 'info') required this.log});
  factory _OutputInfo.fromJson(Map<String, dynamic> json) => _$OutputInfoFromJson(json);

@override final  TaskStatus taskStatus;
@override final  String outputPath;
@override@JsonKey(name: 'info') final  String log;

/// Create a copy of OutputInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutputInfoCopyWith<_OutputInfo> get copyWith => __$OutputInfoCopyWithImpl<_OutputInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OutputInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutputInfo&&(identical(other.taskStatus, taskStatus) || other.taskStatus == taskStatus)&&(identical(other.outputPath, outputPath) || other.outputPath == outputPath)&&(identical(other.log, log) || other.log == log));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,taskStatus,outputPath,log);
}

@override
String toString() {
    return 'OutputInfo(taskStatus: $taskStatus, outputPath: $outputPath, log: $log)';
}


}

/// @nodoc
abstract mixin class _$OutputInfoCopyWith<$Res> implements $OutputInfoCopyWith<$Res> {
  factory _$OutputInfoCopyWith(_OutputInfo value, $Res Function(_OutputInfo) _then) = __$OutputInfoCopyWithImpl;
@override @useResult
$Res call({
 TaskStatus taskStatus, String outputPath,@JsonKey(name: 'info') String log
});




}
/// @nodoc
class __$OutputInfoCopyWithImpl<$Res>
    implements _$OutputInfoCopyWith<$Res> {
  __$OutputInfoCopyWithImpl(this._self, this._then);

  final _OutputInfo _self;
  final $Res Function(_OutputInfo) _then;

/// Create a copy of OutputInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskStatus = null,Object? outputPath = null,Object? log = null,}) {
  return _then(_OutputInfo(
taskStatus: null == taskStatus ? _self.taskStatus : taskStatus // ignore: cast_nullable_to_non_nullable
as TaskStatus,outputPath: null == outputPath ? _self.outputPath : outputPath // ignore: cast_nullable_to_non_nullable
as String,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OutputBasic {

 String get title; String get path; String get profile; OutputInfo get info;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get dateTime;@JsonKey(fromJson: _durationFromJson, toJson: _durationToJson) Duration get duration;
/// Create a copy of OutputBasic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutputBasicCopyWith<OutputBasic> get copyWith => _$OutputBasicCopyWithImpl<OutputBasic>(this as OutputBasic, _$identity);

  /// Serializes this OutputBasic to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OutputBasic;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutputBasic&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&(identical(other.info, _this.info) || other.info == _this.info)&&(identical(other.dateTime, _this.dateTime) || other.dateTime == _this.dateTime)&&(identical(other.duration, _this.duration) || other.duration == _this.duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OutputBasic;
  return Object.hash(runtimeType,_this.title,_this.path,_this.profile,_this.info,_this.dateTime,_this.duration);
}

@override
String toString() {
  final _this = this as OutputBasic;
  return 'OutputBasic(title: ${_this.title}, path: ${_this.path}, profile: ${_this.profile}, info: ${_this.info}, dateTime: ${_this.dateTime}, duration: ${_this.duration})';
}


}

/// @nodoc
abstract mixin class $OutputBasicCopyWith<$Res>  {
  factory $OutputBasicCopyWith(OutputBasic value, $Res Function(OutputBasic) _then) = _$OutputBasicCopyWithImpl;
@useResult
$Res call({
 String title, String path, String profile, OutputInfo info,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime dateTime,@JsonKey(fromJson: _durationFromJson, toJson: _durationToJson) Duration duration
});


$OutputInfoCopyWith<$Res> get info;

}
/// @nodoc
class _$OutputBasicCopyWithImpl<$Res>
    implements $OutputBasicCopyWith<$Res> {
  _$OutputBasicCopyWithImpl(this._self, this._then);

  final OutputBasic _self;
  final $Res Function(OutputBasic) _then;

/// Create a copy of OutputBasic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? path = null,Object? profile = null,Object? info = null,Object? dateTime = null,Object? duration = null,}) {
  return _then(OutputBasic(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as String,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as OutputInfo,dateTime: null == dateTime ? _self.dateTime : dateTime // ignore: cast_nullable_to_non_nullable
as DateTime,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}
/// Create a copy of OutputBasic
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OutputInfoCopyWith<$Res> get info {
  
  return $OutputInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [OutputBasic].
extension OutputBasicPatterns on OutputBasic {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutputBasic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutputBasic() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutputBasic value)  $default,){
final _that = this;
switch (_that) {
case _OutputBasic():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutputBasic value)?  $default,){
final _that = this;
switch (_that) {
case _OutputBasic() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String path,  String profile,  OutputInfo info, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dateTime, @JsonKey(fromJson: _durationFromJson, toJson: _durationToJson)  Duration duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutputBasic() when $default != null:
return $default(_that.title,_that.path,_that.profile,_that.info,_that.dateTime,_that.duration);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String path,  String profile,  OutputInfo info, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dateTime, @JsonKey(fromJson: _durationFromJson, toJson: _durationToJson)  Duration duration)  $default,) {final _that = this;
switch (_that) {
case _OutputBasic():
return $default(_that.title,_that.path,_that.profile,_that.info,_that.dateTime,_that.duration);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String path,  String profile,  OutputInfo info, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dateTime, @JsonKey(fromJson: _durationFromJson, toJson: _durationToJson)  Duration duration)?  $default,) {final _that = this;
switch (_that) {
case _OutputBasic() when $default != null:
return $default(_that.title,_that.path,_that.profile,_that.info,_that.dateTime,_that.duration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OutputBasic implements OutputBasic {
  const _OutputBasic({required this.title, required this.path, required this.profile, required this.info, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.dateTime, @JsonKey(fromJson: _durationFromJson, toJson: _durationToJson) required this.duration});
  factory _OutputBasic.fromJson(Map<String, dynamic> json) => _$OutputBasicFromJson(json);

@override final  String title;
@override final  String path;
@override final  String profile;
@override final  OutputInfo info;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime dateTime;
@override@JsonKey(fromJson: _durationFromJson, toJson: _durationToJson) final  Duration duration;

/// Create a copy of OutputBasic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutputBasicCopyWith<_OutputBasic> get copyWith => __$OutputBasicCopyWithImpl<_OutputBasic>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OutputBasicToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutputBasic&&(identical(other.title, title) || other.title == title)&&(identical(other.path, path) || other.path == path)&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.info, info) || other.info == info)&&(identical(other.dateTime, dateTime) || other.dateTime == dateTime)&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,path,profile,info,dateTime,duration);
}

@override
String toString() {
    return 'OutputBasic(title: $title, path: $path, profile: $profile, info: $info, dateTime: $dateTime, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$OutputBasicCopyWith<$Res> implements $OutputBasicCopyWith<$Res> {
  factory _$OutputBasicCopyWith(_OutputBasic value, $Res Function(_OutputBasic) _then) = __$OutputBasicCopyWithImpl;
@override @useResult
$Res call({
 String title, String path, String profile, OutputInfo info,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime dateTime,@JsonKey(fromJson: _durationFromJson, toJson: _durationToJson) Duration duration
});


@override $OutputInfoCopyWith<$Res> get info;

}
/// @nodoc
class __$OutputBasicCopyWithImpl<$Res>
    implements _$OutputBasicCopyWith<$Res> {
  __$OutputBasicCopyWithImpl(this._self, this._then);

  final _OutputBasic _self;
  final $Res Function(_OutputBasic) _then;

/// Create a copy of OutputBasic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? path = null,Object? profile = null,Object? info = null,Object? dateTime = null,Object? duration = null,}) {
  return _then(_OutputBasic(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as String,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as OutputInfo,dateTime: null == dateTime ? _self.dateTime : dateTime // ignore: cast_nullable_to_non_nullable
as DateTime,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

/// Create a copy of OutputBasic
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OutputInfoCopyWith<$Res> get info {
  
  return $OutputInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}

// dart format on
