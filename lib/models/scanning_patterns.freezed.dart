// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scanning_patterns.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScanningPatterns {

 String get season; String get episode;
/// Create a copy of ScanningPatterns
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanningPatternsCopyWith<ScanningPatterns> get copyWith => _$ScanningPatternsCopyWithImpl<ScanningPatterns>(this as ScanningPatterns, _$identity);

  /// Serializes this ScanningPatterns to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScanningPatterns;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanningPatterns&&(identical(other.season, _this.season) || other.season == _this.season)&&(identical(other.episode, _this.episode) || other.episode == _this.episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScanningPatterns;
  return Object.hash(runtimeType,_this.season,_this.episode);
}

@override
String toString() {
  final _this = this as ScanningPatterns;
  return 'ScanningPatterns(season: ${_this.season}, episode: ${_this.episode})';
}


}

/// @nodoc
abstract mixin class $ScanningPatternsCopyWith<$Res>  {
  factory $ScanningPatternsCopyWith(ScanningPatterns value, $Res Function(ScanningPatterns) _then) = _$ScanningPatternsCopyWithImpl;
@useResult
$Res call({
 String season, String episode
});




}
/// @nodoc
class _$ScanningPatternsCopyWithImpl<$Res>
    implements $ScanningPatternsCopyWith<$Res> {
  _$ScanningPatternsCopyWithImpl(this._self, this._then);

  final ScanningPatterns _self;
  final $Res Function(ScanningPatterns) _then;

/// Create a copy of ScanningPatterns
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? season = null,Object? episode = null,}) {
  return _then(ScanningPatterns(
season: null == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String,episode: null == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ScanningPatterns].
extension ScanningPatternsPatterns on ScanningPatterns {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanningPatterns value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanningPatterns() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanningPatterns value)  $default,){
final _that = this;
switch (_that) {
case _ScanningPatterns():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanningPatterns value)?  $default,){
final _that = this;
switch (_that) {
case _ScanningPatterns() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String season,  String episode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanningPatterns() when $default != null:
return $default(_that.season,_that.episode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String season,  String episode)  $default,) {final _that = this;
switch (_that) {
case _ScanningPatterns():
return $default(_that.season,_that.episode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String season,  String episode)?  $default,) {final _that = this;
switch (_that) {
case _ScanningPatterns() when $default != null:
return $default(_that.season,_that.episode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScanningPatterns implements ScanningPatterns {
  const _ScanningPatterns({required this.season, required this.episode});
  factory _ScanningPatterns.fromJson(Map<String, dynamic> json) => _$ScanningPatternsFromJson(json);

@override final  String season;
@override final  String episode;

/// Create a copy of ScanningPatterns
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanningPatternsCopyWith<_ScanningPatterns> get copyWith => __$ScanningPatternsCopyWithImpl<_ScanningPatterns>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScanningPatternsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanningPatterns&&(identical(other.season, season) || other.season == season)&&(identical(other.episode, episode) || other.episode == episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,season,episode);
}

@override
String toString() {
    return 'ScanningPatterns(season: $season, episode: $episode)';
}


}

/// @nodoc
abstract mixin class _$ScanningPatternsCopyWith<$Res> implements $ScanningPatternsCopyWith<$Res> {
  factory _$ScanningPatternsCopyWith(_ScanningPatterns value, $Res Function(_ScanningPatterns) _then) = __$ScanningPatternsCopyWithImpl;
@override @useResult
$Res call({
 String season, String episode
});




}
/// @nodoc
class __$ScanningPatternsCopyWithImpl<$Res>
    implements _$ScanningPatternsCopyWith<$Res> {
  __$ScanningPatternsCopyWithImpl(this._self, this._then);

  final _ScanningPatterns _self;
  final $Res Function(_ScanningPatterns) _then;

/// Create a copy of ScanningPatterns
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? season = null,Object? episode = null,}) {
  return _then(_ScanningPatterns(
season: null == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String,episode: null == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
