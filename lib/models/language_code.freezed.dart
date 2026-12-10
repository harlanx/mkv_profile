// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'language_code.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LanguageCode {

 String get name; String get iso6393; String? get iso6392; String? get iso6391;
/// Create a copy of LanguageCode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageCodeCopyWith<LanguageCode> get copyWith => _$LanguageCodeCopyWithImpl<LanguageCode>(this as LanguageCode, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LanguageCode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageCode&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.iso6393, _this.iso6393) || other.iso6393 == _this.iso6393)&&(identical(other.iso6392, _this.iso6392) || other.iso6392 == _this.iso6392)&&(identical(other.iso6391, _this.iso6391) || other.iso6391 == _this.iso6391));
}


@override
int get hashCode {
  final _this = this as LanguageCode;
  return Object.hash(runtimeType,_this.name,_this.iso6393,_this.iso6392,_this.iso6391);
}

@override
String toString() {
  final _this = this as LanguageCode;
  return 'LanguageCode(name: ${_this.name}, iso6393: ${_this.iso6393}, iso6392: ${_this.iso6392}, iso6391: ${_this.iso6391})';
}


}

/// @nodoc
abstract mixin class $LanguageCodeCopyWith<$Res>  {
  factory $LanguageCodeCopyWith(LanguageCode value, $Res Function(LanguageCode) _then) = _$LanguageCodeCopyWithImpl;
@useResult
$Res call({
 String name, String iso6393, String? iso6392, String? iso6391
});




}
/// @nodoc
class _$LanguageCodeCopyWithImpl<$Res>
    implements $LanguageCodeCopyWith<$Res> {
  _$LanguageCodeCopyWithImpl(this._self, this._then);

  final LanguageCode _self;
  final $Res Function(LanguageCode) _then;

/// Create a copy of LanguageCode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? iso6393 = null,Object? iso6392 = freezed,Object? iso6391 = freezed,}) {
  return _then(LanguageCode(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iso6393: null == iso6393 ? _self.iso6393 : iso6393 // ignore: cast_nullable_to_non_nullable
as String,iso6392: freezed == iso6392 ? _self.iso6392 : iso6392 // ignore: cast_nullable_to_non_nullable
as String?,iso6391: freezed == iso6391 ? _self.iso6391 : iso6391 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LanguageCode].
extension LanguageCodePatterns on LanguageCode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LanguageCode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LanguageCode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LanguageCode value)  $default,){
final _that = this;
switch (_that) {
case _LanguageCode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LanguageCode value)?  $default,){
final _that = this;
switch (_that) {
case _LanguageCode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String iso6393,  String? iso6392,  String? iso6391)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LanguageCode() when $default != null:
return $default(_that.name,_that.iso6393,_that.iso6392,_that.iso6391);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String iso6393,  String? iso6392,  String? iso6391)  $default,) {final _that = this;
switch (_that) {
case _LanguageCode():
return $default(_that.name,_that.iso6393,_that.iso6392,_that.iso6391);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String iso6393,  String? iso6392,  String? iso6391)?  $default,) {final _that = this;
switch (_that) {
case _LanguageCode() when $default != null:
return $default(_that.name,_that.iso6393,_that.iso6392,_that.iso6391);case _:
  return null;

}
}

}

/// @nodoc


class _LanguageCode extends LanguageCode {
  const _LanguageCode({required this.name, required this.iso6393, this.iso6392, this.iso6391}): super._();
  

@override final  String name;
@override final  String iso6393;
@override final  String? iso6392;
@override final  String? iso6391;

/// Create a copy of LanguageCode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageCodeCopyWith<_LanguageCode> get copyWith => __$LanguageCodeCopyWithImpl<_LanguageCode>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguageCode&&(identical(other.name, name) || other.name == name)&&(identical(other.iso6393, iso6393) || other.iso6393 == iso6393)&&(identical(other.iso6392, iso6392) || other.iso6392 == iso6392)&&(identical(other.iso6391, iso6391) || other.iso6391 == iso6391));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,iso6393,iso6392,iso6391);
}

@override
String toString() {
    return 'LanguageCode(name: $name, iso6393: $iso6393, iso6392: $iso6392, iso6391: $iso6391)';
}


}

/// @nodoc
abstract mixin class _$LanguageCodeCopyWith<$Res> implements $LanguageCodeCopyWith<$Res> {
  factory _$LanguageCodeCopyWith(_LanguageCode value, $Res Function(_LanguageCode) _then) = __$LanguageCodeCopyWithImpl;
@override @useResult
$Res call({
 String name, String iso6393, String? iso6392, String? iso6391
});




}
/// @nodoc
class __$LanguageCodeCopyWithImpl<$Res>
    implements _$LanguageCodeCopyWith<$Res> {
  __$LanguageCodeCopyWithImpl(this._self, this._then);

  final _LanguageCode _self;
  final $Res Function(_LanguageCode) _then;

/// Create a copy of LanguageCode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? iso6393 = null,Object? iso6392 = freezed,Object? iso6391 = freezed,}) {
  return _then(_LanguageCode(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iso6393: null == iso6393 ? _self.iso6393 : iso6393 // ignore: cast_nullable_to_non_nullable
as String,iso6392: freezed == iso6392 ? _self.iso6392 : iso6392 // ignore: cast_nullable_to_non_nullable
as String?,iso6391: freezed == iso6391 ? _self.iso6391 : iso6391 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
