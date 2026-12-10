// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScanError {

 String get reason; String get path;
/// Create a copy of ScanError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanErrorCopyWith<ScanError> get copyWith => _$ScanErrorCopyWithImpl<ScanError>(this as ScanError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScanError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanError&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.path, _this.path) || other.path == _this.path));
}


@override
int get hashCode {
  final _this = this as ScanError;
  return Object.hash(runtimeType,_this.reason,_this.path);
}

@override
String toString() {
  final _this = this as ScanError;
  return 'ScanError(reason: ${_this.reason}, path: ${_this.path})';
}


}

/// @nodoc
abstract mixin class $ScanErrorCopyWith<$Res>  {
  factory $ScanErrorCopyWith(ScanError value, $Res Function(ScanError) _then) = _$ScanErrorCopyWithImpl;
@useResult
$Res call({
 String reason, String path
});




}
/// @nodoc
class _$ScanErrorCopyWithImpl<$Res>
    implements $ScanErrorCopyWith<$Res> {
  _$ScanErrorCopyWithImpl(this._self, this._then);

  final ScanError _self;
  final $Res Function(ScanError) _then;

/// Create a copy of ScanError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = null,Object? path = null,}) {
  return _then(ScanError(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ScanError].
extension ScanErrorPatterns on ScanError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanError value)  $default,){
final _that = this;
switch (_that) {
case _ScanError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanError value)?  $default,){
final _that = this;
switch (_that) {
case _ScanError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reason,  String path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanError() when $default != null:
return $default(_that.reason,_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reason,  String path)  $default,) {final _that = this;
switch (_that) {
case _ScanError():
return $default(_that.reason,_that.path);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reason,  String path)?  $default,) {final _that = this;
switch (_that) {
case _ScanError() when $default != null:
return $default(_that.reason,_that.path);case _:
  return null;

}
}

}

/// @nodoc


class _ScanError implements ScanError {
  const _ScanError(this.reason, this.path);
  

@override final  String reason;
@override final  String path;

/// Create a copy of ScanError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanErrorCopyWith<_ScanError> get copyWith => __$ScanErrorCopyWithImpl<_ScanError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanError&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason,path);
}

@override
String toString() {
    return 'ScanError(reason: $reason, path: $path)';
}


}

/// @nodoc
abstract mixin class _$ScanErrorCopyWith<$Res> implements $ScanErrorCopyWith<$Res> {
  factory _$ScanErrorCopyWith(_ScanError value, $Res Function(_ScanError) _then) = __$ScanErrorCopyWithImpl;
@override @useResult
$Res call({
 String reason, String path
});




}
/// @nodoc
class __$ScanErrorCopyWithImpl<$Res>
    implements _$ScanErrorCopyWith<$Res> {
  __$ScanErrorCopyWithImpl(this._self, this._then);

  final _ScanError _self;
  final $Res Function(_ScanError) _then;

/// Create a copy of ScanError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? path = null,}) {
  return _then(_ScanError(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
