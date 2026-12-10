// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MediaInfo {

 String get ref; GeneralInfo get generalInfo; List<VideoInfo> get videoInfo; List<AudioInfo> get audioInfo; List<TextInfo> get textInfo; List<MenuInfo> get menuInfo; List<AttachmentInfo> get attachmentInfo;
/// Create a copy of MediaInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaInfoCopyWith<MediaInfo> get copyWith => _$MediaInfoCopyWithImpl<MediaInfo>(this as MediaInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MediaInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaInfo&&(identical(other.ref, _this.ref) || other.ref == _this.ref)&&(identical(other.generalInfo, _this.generalInfo) || other.generalInfo == _this.generalInfo)&&const DeepCollectionEquality().equals(other.videoInfo, _this.videoInfo)&&const DeepCollectionEquality().equals(other.audioInfo, _this.audioInfo)&&const DeepCollectionEquality().equals(other.textInfo, _this.textInfo)&&const DeepCollectionEquality().equals(other.menuInfo, _this.menuInfo)&&const DeepCollectionEquality().equals(other.attachmentInfo, _this.attachmentInfo));
}


@override
int get hashCode {
  final _this = this as MediaInfo;
  return Object.hash(runtimeType,_this.ref,_this.generalInfo,const DeepCollectionEquality().hash(_this.videoInfo),const DeepCollectionEquality().hash(_this.audioInfo),const DeepCollectionEquality().hash(_this.textInfo),const DeepCollectionEquality().hash(_this.menuInfo),const DeepCollectionEquality().hash(_this.attachmentInfo));
}

@override
String toString() {
  final _this = this as MediaInfo;
  return 'MediaInfo(ref: ${_this.ref}, generalInfo: ${_this.generalInfo}, videoInfo: ${_this.videoInfo}, audioInfo: ${_this.audioInfo}, textInfo: ${_this.textInfo}, menuInfo: ${_this.menuInfo}, attachmentInfo: ${_this.attachmentInfo})';
}


}

/// @nodoc
abstract mixin class $MediaInfoCopyWith<$Res>  {
  factory $MediaInfoCopyWith(MediaInfo value, $Res Function(MediaInfo) _then) = _$MediaInfoCopyWithImpl;
@useResult
$Res call({
 String ref, GeneralInfo generalInfo, List<VideoInfo> videoInfo, List<AudioInfo> audioInfo, List<TextInfo> textInfo, List<MenuInfo> menuInfo, List<AttachmentInfo> attachmentInfo
});


$GeneralInfoCopyWith<$Res> get generalInfo;

}
/// @nodoc
class _$MediaInfoCopyWithImpl<$Res>
    implements $MediaInfoCopyWith<$Res> {
  _$MediaInfoCopyWithImpl(this._self, this._then);

  final MediaInfo _self;
  final $Res Function(MediaInfo) _then;

/// Create a copy of MediaInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ref = null,Object? generalInfo = null,Object? videoInfo = null,Object? audioInfo = null,Object? textInfo = null,Object? menuInfo = null,Object? attachmentInfo = null,}) {
  return _then(MediaInfo(
ref: null == ref ? _self.ref : ref // ignore: cast_nullable_to_non_nullable
as String,generalInfo: null == generalInfo ? _self.generalInfo : generalInfo // ignore: cast_nullable_to_non_nullable
as GeneralInfo,videoInfo: null == videoInfo ? _self.videoInfo : videoInfo // ignore: cast_nullable_to_non_nullable
as List<VideoInfo>,audioInfo: null == audioInfo ? _self.audioInfo : audioInfo // ignore: cast_nullable_to_non_nullable
as List<AudioInfo>,textInfo: null == textInfo ? _self.textInfo : textInfo // ignore: cast_nullable_to_non_nullable
as List<TextInfo>,menuInfo: null == menuInfo ? _self.menuInfo : menuInfo // ignore: cast_nullable_to_non_nullable
as List<MenuInfo>,attachmentInfo: null == attachmentInfo ? _self.attachmentInfo : attachmentInfo // ignore: cast_nullable_to_non_nullable
as List<AttachmentInfo>,
  ));
}
/// Create a copy of MediaInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeneralInfoCopyWith<$Res> get generalInfo {
  
  return $GeneralInfoCopyWith<$Res>(_self.generalInfo, (value) {
    return _then(_self.copyWith(generalInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [MediaInfo].
extension MediaInfoPatterns on MediaInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaInfo value)  $default,){
final _that = this;
switch (_that) {
case _MediaInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaInfo value)?  $default,){
final _that = this;
switch (_that) {
case _MediaInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ref,  GeneralInfo generalInfo,  List<VideoInfo> videoInfo,  List<AudioInfo> audioInfo,  List<TextInfo> textInfo,  List<MenuInfo> menuInfo,  List<AttachmentInfo> attachmentInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaInfo() when $default != null:
return $default(_that.ref,_that.generalInfo,_that.videoInfo,_that.audioInfo,_that.textInfo,_that.menuInfo,_that.attachmentInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ref,  GeneralInfo generalInfo,  List<VideoInfo> videoInfo,  List<AudioInfo> audioInfo,  List<TextInfo> textInfo,  List<MenuInfo> menuInfo,  List<AttachmentInfo> attachmentInfo)  $default,) {final _that = this;
switch (_that) {
case _MediaInfo():
return $default(_that.ref,_that.generalInfo,_that.videoInfo,_that.audioInfo,_that.textInfo,_that.menuInfo,_that.attachmentInfo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ref,  GeneralInfo generalInfo,  List<VideoInfo> videoInfo,  List<AudioInfo> audioInfo,  List<TextInfo> textInfo,  List<MenuInfo> menuInfo,  List<AttachmentInfo> attachmentInfo)?  $default,) {final _that = this;
switch (_that) {
case _MediaInfo() when $default != null:
return $default(_that.ref,_that.generalInfo,_that.videoInfo,_that.audioInfo,_that.textInfo,_that.menuInfo,_that.attachmentInfo);case _:
  return null;

}
}

}

/// @nodoc


class _MediaInfo implements MediaInfo {
  const _MediaInfo({required this.ref, required this.generalInfo, required  List<VideoInfo> videoInfo, required  List<AudioInfo> audioInfo, required  List<TextInfo> textInfo, required  List<MenuInfo> menuInfo, required  List<AttachmentInfo> attachmentInfo}): _videoInfo = videoInfo,_audioInfo = audioInfo,_textInfo = textInfo,_menuInfo = menuInfo,_attachmentInfo = attachmentInfo;
  

@override final  String ref;
@override final  GeneralInfo generalInfo;
 final  List<VideoInfo> _videoInfo;
@override List<VideoInfo> get videoInfo {
  if (_videoInfo is EqualUnmodifiableListView) return _videoInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videoInfo);
}

 final  List<AudioInfo> _audioInfo;
@override List<AudioInfo> get audioInfo {
  if (_audioInfo is EqualUnmodifiableListView) return _audioInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audioInfo);
}

 final  List<TextInfo> _textInfo;
@override List<TextInfo> get textInfo {
  if (_textInfo is EqualUnmodifiableListView) return _textInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_textInfo);
}

 final  List<MenuInfo> _menuInfo;
@override List<MenuInfo> get menuInfo {
  if (_menuInfo is EqualUnmodifiableListView) return _menuInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_menuInfo);
}

 final  List<AttachmentInfo> _attachmentInfo;
@override List<AttachmentInfo> get attachmentInfo {
  if (_attachmentInfo is EqualUnmodifiableListView) return _attachmentInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachmentInfo);
}


/// Create a copy of MediaInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaInfoCopyWith<_MediaInfo> get copyWith => __$MediaInfoCopyWithImpl<_MediaInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaInfo&&(identical(other.ref, ref) || other.ref == ref)&&(identical(other.generalInfo, generalInfo) || other.generalInfo == generalInfo)&&const DeepCollectionEquality().equals(other.videoInfo, _videoInfo)&&const DeepCollectionEquality().equals(other.audioInfo, _audioInfo)&&const DeepCollectionEquality().equals(other.textInfo, _textInfo)&&const DeepCollectionEquality().equals(other.menuInfo, _menuInfo)&&const DeepCollectionEquality().equals(other.attachmentInfo, _attachmentInfo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ref,generalInfo,const DeepCollectionEquality().hash(_videoInfo),const DeepCollectionEquality().hash(_audioInfo),const DeepCollectionEquality().hash(_textInfo),const DeepCollectionEquality().hash(_menuInfo),const DeepCollectionEquality().hash(_attachmentInfo));
}

@override
String toString() {
    return 'MediaInfo(ref: $ref, generalInfo: $generalInfo, videoInfo: $videoInfo, audioInfo: $audioInfo, textInfo: $textInfo, menuInfo: $menuInfo, attachmentInfo: $attachmentInfo)';
}


}

/// @nodoc
abstract mixin class _$MediaInfoCopyWith<$Res> implements $MediaInfoCopyWith<$Res> {
  factory _$MediaInfoCopyWith(_MediaInfo value, $Res Function(_MediaInfo) _then) = __$MediaInfoCopyWithImpl;
@override @useResult
$Res call({
 String ref, GeneralInfo generalInfo, List<VideoInfo> videoInfo, List<AudioInfo> audioInfo, List<TextInfo> textInfo, List<MenuInfo> menuInfo, List<AttachmentInfo> attachmentInfo
});


@override $GeneralInfoCopyWith<$Res> get generalInfo;

}
/// @nodoc
class __$MediaInfoCopyWithImpl<$Res>
    implements _$MediaInfoCopyWith<$Res> {
  __$MediaInfoCopyWithImpl(this._self, this._then);

  final _MediaInfo _self;
  final $Res Function(_MediaInfo) _then;

/// Create a copy of MediaInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ref = null,Object? generalInfo = null,Object? videoInfo = null,Object? audioInfo = null,Object? textInfo = null,Object? menuInfo = null,Object? attachmentInfo = null,}) {
  return _then(_MediaInfo(
ref: null == ref ? _self.ref : ref // ignore: cast_nullable_to_non_nullable
as String,generalInfo: null == generalInfo ? _self.generalInfo : generalInfo // ignore: cast_nullable_to_non_nullable
as GeneralInfo,videoInfo: null == videoInfo ? _self._videoInfo : videoInfo // ignore: cast_nullable_to_non_nullable
as List<VideoInfo>,audioInfo: null == audioInfo ? _self._audioInfo : audioInfo // ignore: cast_nullable_to_non_nullable
as List<AudioInfo>,textInfo: null == textInfo ? _self._textInfo : textInfo // ignore: cast_nullable_to_non_nullable
as List<TextInfo>,menuInfo: null == menuInfo ? _self._menuInfo : menuInfo // ignore: cast_nullable_to_non_nullable
as List<MenuInfo>,attachmentInfo: null == attachmentInfo ? _self._attachmentInfo : attachmentInfo // ignore: cast_nullable_to_non_nullable
as List<AttachmentInfo>,
  ));
}

/// Create a copy of MediaInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeneralInfoCopyWith<$Res> get generalInfo {
  
  return $GeneralInfoCopyWith<$Res>(_self.generalInfo, (value) {
    return _then(_self.copyWith(generalInfo: value));
  });
}
}

/// @nodoc
mixin _$GeneralInfo {

 String? get title; String get fileExtension; String get format; int get fileSize;
/// Create a copy of GeneralInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeneralInfoCopyWith<GeneralInfo> get copyWith => _$GeneralInfoCopyWithImpl<GeneralInfo>(this as GeneralInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GeneralInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeneralInfo&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.fileExtension, _this.fileExtension) || other.fileExtension == _this.fileExtension)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.fileSize, _this.fileSize) || other.fileSize == _this.fileSize));
}


@override
int get hashCode {
  final _this = this as GeneralInfo;
  return Object.hash(runtimeType,_this.title,_this.fileExtension,_this.format,_this.fileSize);
}

@override
String toString() {
  final _this = this as GeneralInfo;
  return 'GeneralInfo(title: ${_this.title}, fileExtension: ${_this.fileExtension}, format: ${_this.format}, fileSize: ${_this.fileSize})';
}


}

/// @nodoc
abstract mixin class $GeneralInfoCopyWith<$Res>  {
  factory $GeneralInfoCopyWith(GeneralInfo value, $Res Function(GeneralInfo) _then) = _$GeneralInfoCopyWithImpl;
@useResult
$Res call({
 String? title, String fileExtension, String format, int fileSize
});




}
/// @nodoc
class _$GeneralInfoCopyWithImpl<$Res>
    implements $GeneralInfoCopyWith<$Res> {
  _$GeneralInfoCopyWithImpl(this._self, this._then);

  final GeneralInfo _self;
  final $Res Function(GeneralInfo) _then;

/// Create a copy of GeneralInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? fileExtension = null,Object? format = null,Object? fileSize = null,}) {
  return _then(GeneralInfo(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,fileExtension: null == fileExtension ? _self.fileExtension : fileExtension // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GeneralInfo].
extension GeneralInfoPatterns on GeneralInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeneralInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeneralInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeneralInfo value)  $default,){
final _that = this;
switch (_that) {
case _GeneralInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeneralInfo value)?  $default,){
final _that = this;
switch (_that) {
case _GeneralInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String fileExtension,  String format,  int fileSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GeneralInfo() when $default != null:
return $default(_that.title,_that.fileExtension,_that.format,_that.fileSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String fileExtension,  String format,  int fileSize)  $default,) {final _that = this;
switch (_that) {
case _GeneralInfo():
return $default(_that.title,_that.fileExtension,_that.format,_that.fileSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String fileExtension,  String format,  int fileSize)?  $default,) {final _that = this;
switch (_that) {
case _GeneralInfo() when $default != null:
return $default(_that.title,_that.fileExtension,_that.format,_that.fileSize);case _:
  return null;

}
}

}

/// @nodoc


class _GeneralInfo implements GeneralInfo {
  const _GeneralInfo({this.title, required this.fileExtension, required this.format, required this.fileSize});
  

@override final  String? title;
@override final  String fileExtension;
@override final  String format;
@override final  int fileSize;

/// Create a copy of GeneralInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeneralInfoCopyWith<_GeneralInfo> get copyWith => __$GeneralInfoCopyWithImpl<_GeneralInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeneralInfo&&(identical(other.title, title) || other.title == title)&&(identical(other.fileExtension, fileExtension) || other.fileExtension == fileExtension)&&(identical(other.format, format) || other.format == format)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,fileExtension,format,fileSize);
}

@override
String toString() {
    return 'GeneralInfo(title: $title, fileExtension: $fileExtension, format: $format, fileSize: $fileSize)';
}


}

/// @nodoc
abstract mixin class _$GeneralInfoCopyWith<$Res> implements $GeneralInfoCopyWith<$Res> {
  factory _$GeneralInfoCopyWith(_GeneralInfo value, $Res Function(_GeneralInfo) _then) = __$GeneralInfoCopyWithImpl;
@override @useResult
$Res call({
 String? title, String fileExtension, String format, int fileSize
});




}
/// @nodoc
class __$GeneralInfoCopyWithImpl<$Res>
    implements _$GeneralInfoCopyWith<$Res> {
  __$GeneralInfoCopyWithImpl(this._self, this._then);

  final _GeneralInfo _self;
  final $Res Function(_GeneralInfo) _then;

/// Create a copy of GeneralInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? fileExtension = null,Object? format = null,Object? fileSize = null,}) {
  return _then(_GeneralInfo(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,fileExtension: null == fileExtension ? _self.fileExtension : fileExtension // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$MenuInfo {

 int get id; String get uid; int get count; List<ChapterInfo> get chapters;
/// Create a copy of MenuInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuInfoCopyWith<MenuInfo> get copyWith => _$MenuInfoCopyWithImpl<MenuInfo>(this as MenuInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MenuInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters));
}


@override
int get hashCode {
  final _this = this as MenuInfo;
  return Object.hash(runtimeType,_this.id,_this.uid,_this.count,const DeepCollectionEquality().hash(_this.chapters));
}

@override
String toString() {
  final _this = this as MenuInfo;
  return 'MenuInfo(id: ${_this.id}, uid: ${_this.uid}, count: ${_this.count}, chapters: ${_this.chapters})';
}


}

/// @nodoc
abstract mixin class $MenuInfoCopyWith<$Res>  {
  factory $MenuInfoCopyWith(MenuInfo value, $Res Function(MenuInfo) _then) = _$MenuInfoCopyWithImpl;
@useResult
$Res call({
 int id, String uid, int count, List<ChapterInfo> chapters
});




}
/// @nodoc
class _$MenuInfoCopyWithImpl<$Res>
    implements $MenuInfoCopyWith<$Res> {
  _$MenuInfoCopyWithImpl(this._self, this._then);

  final MenuInfo _self;
  final $Res Function(MenuInfo) _then;

/// Create a copy of MenuInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? uid = null,Object? count = null,Object? chapters = null,}) {
  return _then(MenuInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<ChapterInfo>,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuInfo].
extension MenuInfoPatterns on MenuInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuInfo value)  $default,){
final _that = this;
switch (_that) {
case _MenuInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuInfo value)?  $default,){
final _that = this;
switch (_that) {
case _MenuInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String uid,  int count,  List<ChapterInfo> chapters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuInfo() when $default != null:
return $default(_that.id,_that.uid,_that.count,_that.chapters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String uid,  int count,  List<ChapterInfo> chapters)  $default,) {final _that = this;
switch (_that) {
case _MenuInfo():
return $default(_that.id,_that.uid,_that.count,_that.chapters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String uid,  int count,  List<ChapterInfo> chapters)?  $default,) {final _that = this;
switch (_that) {
case _MenuInfo() when $default != null:
return $default(_that.id,_that.uid,_that.count,_that.chapters);case _:
  return null;

}
}

}

/// @nodoc


class _MenuInfo implements MenuInfo {
  const _MenuInfo({required this.id, required this.uid, required this.count, required  List<ChapterInfo> chapters}): _chapters = chapters;
  

@override final  int id;
@override final  String uid;
@override final  int count;
 final  List<ChapterInfo> _chapters;
@override List<ChapterInfo> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}


/// Create a copy of MenuInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuInfoCopyWith<_MenuInfo> get copyWith => __$MenuInfoCopyWithImpl<_MenuInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.chapters, _chapters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,uid,count,const DeepCollectionEquality().hash(_chapters));
}

@override
String toString() {
    return 'MenuInfo(id: $id, uid: $uid, count: $count, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class _$MenuInfoCopyWith<$Res> implements $MenuInfoCopyWith<$Res> {
  factory _$MenuInfoCopyWith(_MenuInfo value, $Res Function(_MenuInfo) _then) = __$MenuInfoCopyWithImpl;
@override @useResult
$Res call({
 int id, String uid, int count, List<ChapterInfo> chapters
});




}
/// @nodoc
class __$MenuInfoCopyWithImpl<$Res>
    implements _$MenuInfoCopyWith<$Res> {
  __$MenuInfoCopyWithImpl(this._self, this._then);

  final _MenuInfo _self;
  final $Res Function(_MenuInfo) _then;

/// Create a copy of MenuInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? uid = null,Object? count = null,Object? chapters = null,}) {
  return _then(_MenuInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<ChapterInfo>,
  ));
}


}

/// @nodoc
mixin _$ChapterInfo {

 String get title; Duration get startsStamp;
/// Create a copy of ChapterInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChapterInfoCopyWith<ChapterInfo> get copyWith => _$ChapterInfoCopyWithImpl<ChapterInfo>(this as ChapterInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChapterInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChapterInfo&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.startsStamp, _this.startsStamp) || other.startsStamp == _this.startsStamp));
}


@override
int get hashCode {
  final _this = this as ChapterInfo;
  return Object.hash(runtimeType,_this.title,_this.startsStamp);
}

@override
String toString() {
  final _this = this as ChapterInfo;
  return 'ChapterInfo(title: ${_this.title}, startsStamp: ${_this.startsStamp})';
}


}

/// @nodoc
abstract mixin class $ChapterInfoCopyWith<$Res>  {
  factory $ChapterInfoCopyWith(ChapterInfo value, $Res Function(ChapterInfo) _then) = _$ChapterInfoCopyWithImpl;
@useResult
$Res call({
 String title, Duration startsStamp
});




}
/// @nodoc
class _$ChapterInfoCopyWithImpl<$Res>
    implements $ChapterInfoCopyWith<$Res> {
  _$ChapterInfoCopyWithImpl(this._self, this._then);

  final ChapterInfo _self;
  final $Res Function(ChapterInfo) _then;

/// Create a copy of ChapterInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? startsStamp = null,}) {
  return _then(ChapterInfo(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsStamp: null == startsStamp ? _self.startsStamp : startsStamp // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [ChapterInfo].
extension ChapterInfoPatterns on ChapterInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChapterInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChapterInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChapterInfo value)  $default,){
final _that = this;
switch (_that) {
case _ChapterInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChapterInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ChapterInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  Duration startsStamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChapterInfo() when $default != null:
return $default(_that.title,_that.startsStamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  Duration startsStamp)  $default,) {final _that = this;
switch (_that) {
case _ChapterInfo():
return $default(_that.title,_that.startsStamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  Duration startsStamp)?  $default,) {final _that = this;
switch (_that) {
case _ChapterInfo() when $default != null:
return $default(_that.title,_that.startsStamp);case _:
  return null;

}
}

}

/// @nodoc


class _ChapterInfo implements ChapterInfo {
  const _ChapterInfo({required this.title, required this.startsStamp});
  

@override final  String title;
@override final  Duration startsStamp;

/// Create a copy of ChapterInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChapterInfoCopyWith<_ChapterInfo> get copyWith => __$ChapterInfoCopyWithImpl<_ChapterInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChapterInfo&&(identical(other.title, title) || other.title == title)&&(identical(other.startsStamp, startsStamp) || other.startsStamp == startsStamp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,startsStamp);
}

@override
String toString() {
    return 'ChapterInfo(title: $title, startsStamp: $startsStamp)';
}


}

/// @nodoc
abstract mixin class _$ChapterInfoCopyWith<$Res> implements $ChapterInfoCopyWith<$Res> {
  factory _$ChapterInfoCopyWith(_ChapterInfo value, $Res Function(_ChapterInfo) _then) = __$ChapterInfoCopyWithImpl;
@override @useResult
$Res call({
 String title, Duration startsStamp
});




}
/// @nodoc
class __$ChapterInfoCopyWithImpl<$Res>
    implements _$ChapterInfoCopyWith<$Res> {
  __$ChapterInfoCopyWithImpl(this._self, this._then);

  final _ChapterInfo _self;
  final $Res Function(_ChapterInfo) _then;

/// Create a copy of ChapterInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? startsStamp = null,}) {
  return _then(_ChapterInfo(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsStamp: null == startsStamp ? _self.startsStamp : startsStamp // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc
mixin _$AttachmentInfo {

 int get id; String get uid; String get name; String get type; int get size;
/// Create a copy of AttachmentInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttachmentInfoCopyWith<AttachmentInfo> get copyWith => _$AttachmentInfoCopyWithImpl<AttachmentInfo>(this as AttachmentInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AttachmentInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttachmentInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.size, _this.size) || other.size == _this.size));
}


@override
int get hashCode {
  final _this = this as AttachmentInfo;
  return Object.hash(runtimeType,_this.id,_this.uid,_this.name,_this.type,_this.size);
}

@override
String toString() {
  final _this = this as AttachmentInfo;
  return 'AttachmentInfo(id: ${_this.id}, uid: ${_this.uid}, name: ${_this.name}, type: ${_this.type}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $AttachmentInfoCopyWith<$Res>  {
  factory $AttachmentInfoCopyWith(AttachmentInfo value, $Res Function(AttachmentInfo) _then) = _$AttachmentInfoCopyWithImpl;
@useResult
$Res call({
 int id, String uid, String name, String type, int size
});




}
/// @nodoc
class _$AttachmentInfoCopyWithImpl<$Res>
    implements $AttachmentInfoCopyWith<$Res> {
  _$AttachmentInfoCopyWithImpl(this._self, this._then);

  final AttachmentInfo _self;
  final $Res Function(AttachmentInfo) _then;

/// Create a copy of AttachmentInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? uid = null,Object? name = null,Object? type = null,Object? size = null,}) {
  return _then(AttachmentInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AttachmentInfo].
extension AttachmentInfoPatterns on AttachmentInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttachmentInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttachmentInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttachmentInfo value)  $default,){
final _that = this;
switch (_that) {
case _AttachmentInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttachmentInfo value)?  $default,){
final _that = this;
switch (_that) {
case _AttachmentInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String uid,  String name,  String type,  int size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttachmentInfo() when $default != null:
return $default(_that.id,_that.uid,_that.name,_that.type,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String uid,  String name,  String type,  int size)  $default,) {final _that = this;
switch (_that) {
case _AttachmentInfo():
return $default(_that.id,_that.uid,_that.name,_that.type,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String uid,  String name,  String type,  int size)?  $default,) {final _that = this;
switch (_that) {
case _AttachmentInfo() when $default != null:
return $default(_that.id,_that.uid,_that.name,_that.type,_that.size);case _:
  return null;

}
}

}

/// @nodoc


class _AttachmentInfo implements AttachmentInfo {
  const _AttachmentInfo({required this.id, required this.uid, required this.name, required this.type, required this.size});
  

@override final  int id;
@override final  String uid;
@override final  String name;
@override final  String type;
@override final  int size;

/// Create a copy of AttachmentInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttachmentInfoCopyWith<_AttachmentInfo> get copyWith => __$AttachmentInfoCopyWithImpl<_AttachmentInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttachmentInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.size, size) || other.size == size));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,uid,name,type,size);
}

@override
String toString() {
    return 'AttachmentInfo(id: $id, uid: $uid, name: $name, type: $type, size: $size)';
}


}

/// @nodoc
abstract mixin class _$AttachmentInfoCopyWith<$Res> implements $AttachmentInfoCopyWith<$Res> {
  factory _$AttachmentInfoCopyWith(_AttachmentInfo value, $Res Function(_AttachmentInfo) _then) = __$AttachmentInfoCopyWithImpl;
@override @useResult
$Res call({
 int id, String uid, String name, String type, int size
});




}
/// @nodoc
class __$AttachmentInfoCopyWithImpl<$Res>
    implements _$AttachmentInfoCopyWith<$Res> {
  __$AttachmentInfoCopyWithImpl(this._self, this._then);

  final _AttachmentInfo _self;
  final $Res Function(_AttachmentInfo) _then;

/// Create a copy of AttachmentInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? uid = null,Object? name = null,Object? type = null,Object? size = null,}) {
  return _then(_AttachmentInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
