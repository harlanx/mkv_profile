// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppUpdate {

 bool get isOutdated; Map<String, dynamic> get info; bool get isModifiersOutdated; String get modifiersInfo; bool get isPatternsOutdated; String get patternsInfo;
/// Create a copy of AppUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUpdateCopyWith<AppUpdate> get copyWith => _$AppUpdateCopyWithImpl<AppUpdate>(this as AppUpdate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUpdate&&(identical(other.isOutdated, _this.isOutdated) || other.isOutdated == _this.isOutdated)&&const DeepCollectionEquality().equals(other.info, _this.info)&&(identical(other.isModifiersOutdated, _this.isModifiersOutdated) || other.isModifiersOutdated == _this.isModifiersOutdated)&&(identical(other.modifiersInfo, _this.modifiersInfo) || other.modifiersInfo == _this.modifiersInfo)&&(identical(other.isPatternsOutdated, _this.isPatternsOutdated) || other.isPatternsOutdated == _this.isPatternsOutdated)&&(identical(other.patternsInfo, _this.patternsInfo) || other.patternsInfo == _this.patternsInfo));
}


@override
int get hashCode {
  final _this = this as AppUpdate;
  return Object.hash(runtimeType,_this.isOutdated,const DeepCollectionEquality().hash(_this.info),_this.isModifiersOutdated,_this.modifiersInfo,_this.isPatternsOutdated,_this.patternsInfo);
}

@override
String toString() {
  final _this = this as AppUpdate;
  return 'AppUpdate(isOutdated: ${_this.isOutdated}, info: ${_this.info}, isModifiersOutdated: ${_this.isModifiersOutdated}, modifiersInfo: ${_this.modifiersInfo}, isPatternsOutdated: ${_this.isPatternsOutdated}, patternsInfo: ${_this.patternsInfo})';
}


}

/// @nodoc
abstract mixin class $AppUpdateCopyWith<$Res>  {
  factory $AppUpdateCopyWith(AppUpdate value, $Res Function(AppUpdate) _then) = _$AppUpdateCopyWithImpl;
@useResult
$Res call({
 bool isOutdated, Map<String, dynamic> info, bool isModifiersOutdated, String modifiersInfo, bool isPatternsOutdated, String patternsInfo
});




}
/// @nodoc
class _$AppUpdateCopyWithImpl<$Res>
    implements $AppUpdateCopyWith<$Res> {
  _$AppUpdateCopyWithImpl(this._self, this._then);

  final AppUpdate _self;
  final $Res Function(AppUpdate) _then;

/// Create a copy of AppUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isOutdated = null,Object? info = null,Object? isModifiersOutdated = null,Object? modifiersInfo = null,Object? isPatternsOutdated = null,Object? patternsInfo = null,}) {
  return _then(AppUpdate(
isOutdated: null == isOutdated ? _self.isOutdated : isOutdated // ignore: cast_nullable_to_non_nullable
as bool,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,isModifiersOutdated: null == isModifiersOutdated ? _self.isModifiersOutdated : isModifiersOutdated // ignore: cast_nullable_to_non_nullable
as bool,modifiersInfo: null == modifiersInfo ? _self.modifiersInfo : modifiersInfo // ignore: cast_nullable_to_non_nullable
as String,isPatternsOutdated: null == isPatternsOutdated ? _self.isPatternsOutdated : isPatternsOutdated // ignore: cast_nullable_to_non_nullable
as bool,patternsInfo: null == patternsInfo ? _self.patternsInfo : patternsInfo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUpdate].
extension AppUpdatePatterns on AppUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUpdate value)  $default,){
final _that = this;
switch (_that) {
case _AppUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _AppUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isOutdated,  Map<String, dynamic> info,  bool isModifiersOutdated,  String modifiersInfo,  bool isPatternsOutdated,  String patternsInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUpdate() when $default != null:
return $default(_that.isOutdated,_that.info,_that.isModifiersOutdated,_that.modifiersInfo,_that.isPatternsOutdated,_that.patternsInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isOutdated,  Map<String, dynamic> info,  bool isModifiersOutdated,  String modifiersInfo,  bool isPatternsOutdated,  String patternsInfo)  $default,) {final _that = this;
switch (_that) {
case _AppUpdate():
return $default(_that.isOutdated,_that.info,_that.isModifiersOutdated,_that.modifiersInfo,_that.isPatternsOutdated,_that.patternsInfo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isOutdated,  Map<String, dynamic> info,  bool isModifiersOutdated,  String modifiersInfo,  bool isPatternsOutdated,  String patternsInfo)?  $default,) {final _that = this;
switch (_that) {
case _AppUpdate() when $default != null:
return $default(_that.isOutdated,_that.info,_that.isModifiersOutdated,_that.modifiersInfo,_that.isPatternsOutdated,_that.patternsInfo);case _:
  return null;

}
}

}

/// @nodoc


class _AppUpdate implements AppUpdate {
  const _AppUpdate({required this.isOutdated, required  Map<String, dynamic> info, required this.isModifiersOutdated, required this.modifiersInfo, required this.isPatternsOutdated, required this.patternsInfo}): _info = info;
  

@override final  bool isOutdated;
 final  Map<String, dynamic> _info;
@override Map<String, dynamic> get info {
  if (_info is EqualUnmodifiableMapView) return _info;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_info);
}

@override final  bool isModifiersOutdated;
@override final  String modifiersInfo;
@override final  bool isPatternsOutdated;
@override final  String patternsInfo;

/// Create a copy of AppUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUpdateCopyWith<_AppUpdate> get copyWith => __$AppUpdateCopyWithImpl<_AppUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUpdate&&(identical(other.isOutdated, isOutdated) || other.isOutdated == isOutdated)&&const DeepCollectionEquality().equals(other.info, _info)&&(identical(other.isModifiersOutdated, isModifiersOutdated) || other.isModifiersOutdated == isModifiersOutdated)&&(identical(other.modifiersInfo, modifiersInfo) || other.modifiersInfo == modifiersInfo)&&(identical(other.isPatternsOutdated, isPatternsOutdated) || other.isPatternsOutdated == isPatternsOutdated)&&(identical(other.patternsInfo, patternsInfo) || other.patternsInfo == patternsInfo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isOutdated,const DeepCollectionEquality().hash(_info),isModifiersOutdated,modifiersInfo,isPatternsOutdated,patternsInfo);
}

@override
String toString() {
    return 'AppUpdate(isOutdated: $isOutdated, info: $info, isModifiersOutdated: $isModifiersOutdated, modifiersInfo: $modifiersInfo, isPatternsOutdated: $isPatternsOutdated, patternsInfo: $patternsInfo)';
}


}

/// @nodoc
abstract mixin class _$AppUpdateCopyWith<$Res> implements $AppUpdateCopyWith<$Res> {
  factory _$AppUpdateCopyWith(_AppUpdate value, $Res Function(_AppUpdate) _then) = __$AppUpdateCopyWithImpl;
@override @useResult
$Res call({
 bool isOutdated, Map<String, dynamic> info, bool isModifiersOutdated, String modifiersInfo, bool isPatternsOutdated, String patternsInfo
});




}
/// @nodoc
class __$AppUpdateCopyWithImpl<$Res>
    implements _$AppUpdateCopyWith<$Res> {
  __$AppUpdateCopyWithImpl(this._self, this._then);

  final _AppUpdate _self;
  final $Res Function(_AppUpdate) _then;

/// Create a copy of AppUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isOutdated = null,Object? info = null,Object? isModifiersOutdated = null,Object? modifiersInfo = null,Object? isPatternsOutdated = null,Object? patternsInfo = null,}) {
  return _then(_AppUpdate(
isOutdated: null == isOutdated ? _self.isOutdated : isOutdated // ignore: cast_nullable_to_non_nullable
as bool,info: null == info ? _self._info : info // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,isModifiersOutdated: null == isModifiersOutdated ? _self.isModifiersOutdated : isModifiersOutdated // ignore: cast_nullable_to_non_nullable
as bool,modifiersInfo: null == modifiersInfo ? _self.modifiersInfo : modifiersInfo // ignore: cast_nullable_to_non_nullable
as String,isPatternsOutdated: null == isPatternsOutdated ? _self.isPatternsOutdated : isPatternsOutdated // ignore: cast_nullable_to_non_nullable
as bool,patternsInfo: null == patternsInfo ? _self.patternsInfo : patternsInfo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
