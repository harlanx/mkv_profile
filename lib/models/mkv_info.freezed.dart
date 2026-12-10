// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mkv_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MkvInfo {

 String get fileName; List<MkvTrackInfo> get videoInfo; List<MkvTrackInfo> get audioInfo; List<MkvTrackInfo> get textInfo; List<MkvAttachmentInfo> get attachmentInfo;
/// Create a copy of MkvInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MkvInfoCopyWith<MkvInfo> get copyWith => _$MkvInfoCopyWithImpl<MkvInfo>(this as MkvInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MkvInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MkvInfo&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&const DeepCollectionEquality().equals(other.videoInfo, _this.videoInfo)&&const DeepCollectionEquality().equals(other.audioInfo, _this.audioInfo)&&const DeepCollectionEquality().equals(other.textInfo, _this.textInfo)&&const DeepCollectionEquality().equals(other.attachmentInfo, _this.attachmentInfo));
}


@override
int get hashCode {
  final _this = this as MkvInfo;
  return Object.hash(runtimeType,_this.fileName,const DeepCollectionEquality().hash(_this.videoInfo),const DeepCollectionEquality().hash(_this.audioInfo),const DeepCollectionEquality().hash(_this.textInfo),const DeepCollectionEquality().hash(_this.attachmentInfo));
}

@override
String toString() {
  final _this = this as MkvInfo;
  return 'MkvInfo(fileName: ${_this.fileName}, videoInfo: ${_this.videoInfo}, audioInfo: ${_this.audioInfo}, textInfo: ${_this.textInfo}, attachmentInfo: ${_this.attachmentInfo})';
}


}

/// @nodoc
abstract mixin class $MkvInfoCopyWith<$Res>  {
  factory $MkvInfoCopyWith(MkvInfo value, $Res Function(MkvInfo) _then) = _$MkvInfoCopyWithImpl;
@useResult
$Res call({
 String fileName, List<MkvTrackInfo> videoInfo, List<MkvTrackInfo> audioInfo, List<MkvTrackInfo> textInfo, List<MkvAttachmentInfo> attachmentInfo
});




}
/// @nodoc
class _$MkvInfoCopyWithImpl<$Res>
    implements $MkvInfoCopyWith<$Res> {
  _$MkvInfoCopyWithImpl(this._self, this._then);

  final MkvInfo _self;
  final $Res Function(MkvInfo) _then;

/// Create a copy of MkvInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fileName = null,Object? videoInfo = null,Object? audioInfo = null,Object? textInfo = null,Object? attachmentInfo = null,}) {
  return _then(MkvInfo(
fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,videoInfo: null == videoInfo ? _self.videoInfo : videoInfo // ignore: cast_nullable_to_non_nullable
as List<MkvTrackInfo>,audioInfo: null == audioInfo ? _self.audioInfo : audioInfo // ignore: cast_nullable_to_non_nullable
as List<MkvTrackInfo>,textInfo: null == textInfo ? _self.textInfo : textInfo // ignore: cast_nullable_to_non_nullable
as List<MkvTrackInfo>,attachmentInfo: null == attachmentInfo ? _self.attachmentInfo : attachmentInfo // ignore: cast_nullable_to_non_nullable
as List<MkvAttachmentInfo>,
  ));
}

}


/// Adds pattern-matching-related methods to [MkvInfo].
extension MkvInfoPatterns on MkvInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MkvInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MkvInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MkvInfo value)  $default,){
final _that = this;
switch (_that) {
case _MkvInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MkvInfo value)?  $default,){
final _that = this;
switch (_that) {
case _MkvInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fileName,  List<MkvTrackInfo> videoInfo,  List<MkvTrackInfo> audioInfo,  List<MkvTrackInfo> textInfo,  List<MkvAttachmentInfo> attachmentInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MkvInfo() when $default != null:
return $default(_that.fileName,_that.videoInfo,_that.audioInfo,_that.textInfo,_that.attachmentInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fileName,  List<MkvTrackInfo> videoInfo,  List<MkvTrackInfo> audioInfo,  List<MkvTrackInfo> textInfo,  List<MkvAttachmentInfo> attachmentInfo)  $default,) {final _that = this;
switch (_that) {
case _MkvInfo():
return $default(_that.fileName,_that.videoInfo,_that.audioInfo,_that.textInfo,_that.attachmentInfo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fileName,  List<MkvTrackInfo> videoInfo,  List<MkvTrackInfo> audioInfo,  List<MkvTrackInfo> textInfo,  List<MkvAttachmentInfo> attachmentInfo)?  $default,) {final _that = this;
switch (_that) {
case _MkvInfo() when $default != null:
return $default(_that.fileName,_that.videoInfo,_that.audioInfo,_that.textInfo,_that.attachmentInfo);case _:
  return null;

}
}

}

/// @nodoc


class _MkvInfo implements MkvInfo {
  const _MkvInfo({required this.fileName, required  List<MkvTrackInfo> videoInfo, required  List<MkvTrackInfo> audioInfo, required  List<MkvTrackInfo> textInfo, required  List<MkvAttachmentInfo> attachmentInfo}): _videoInfo = videoInfo,_audioInfo = audioInfo,_textInfo = textInfo,_attachmentInfo = attachmentInfo;
  

@override final  String fileName;
 final  List<MkvTrackInfo> _videoInfo;
@override List<MkvTrackInfo> get videoInfo {
  if (_videoInfo is EqualUnmodifiableListView) return _videoInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videoInfo);
}

 final  List<MkvTrackInfo> _audioInfo;
@override List<MkvTrackInfo> get audioInfo {
  if (_audioInfo is EqualUnmodifiableListView) return _audioInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audioInfo);
}

 final  List<MkvTrackInfo> _textInfo;
@override List<MkvTrackInfo> get textInfo {
  if (_textInfo is EqualUnmodifiableListView) return _textInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_textInfo);
}

 final  List<MkvAttachmentInfo> _attachmentInfo;
@override List<MkvAttachmentInfo> get attachmentInfo {
  if (_attachmentInfo is EqualUnmodifiableListView) return _attachmentInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachmentInfo);
}


/// Create a copy of MkvInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MkvInfoCopyWith<_MkvInfo> get copyWith => __$MkvInfoCopyWithImpl<_MkvInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MkvInfo&&(identical(other.fileName, fileName) || other.fileName == fileName)&&const DeepCollectionEquality().equals(other.videoInfo, _videoInfo)&&const DeepCollectionEquality().equals(other.audioInfo, _audioInfo)&&const DeepCollectionEquality().equals(other.textInfo, _textInfo)&&const DeepCollectionEquality().equals(other.attachmentInfo, _attachmentInfo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fileName,const DeepCollectionEquality().hash(_videoInfo),const DeepCollectionEquality().hash(_audioInfo),const DeepCollectionEquality().hash(_textInfo),const DeepCollectionEquality().hash(_attachmentInfo));
}

@override
String toString() {
    return 'MkvInfo(fileName: $fileName, videoInfo: $videoInfo, audioInfo: $audioInfo, textInfo: $textInfo, attachmentInfo: $attachmentInfo)';
}


}

/// @nodoc
abstract mixin class _$MkvInfoCopyWith<$Res> implements $MkvInfoCopyWith<$Res> {
  factory _$MkvInfoCopyWith(_MkvInfo value, $Res Function(_MkvInfo) _then) = __$MkvInfoCopyWithImpl;
@override @useResult
$Res call({
 String fileName, List<MkvTrackInfo> videoInfo, List<MkvTrackInfo> audioInfo, List<MkvTrackInfo> textInfo, List<MkvAttachmentInfo> attachmentInfo
});




}
/// @nodoc
class __$MkvInfoCopyWithImpl<$Res>
    implements _$MkvInfoCopyWith<$Res> {
  __$MkvInfoCopyWithImpl(this._self, this._then);

  final _MkvInfo _self;
  final $Res Function(_MkvInfo) _then;

/// Create a copy of MkvInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fileName = null,Object? videoInfo = null,Object? audioInfo = null,Object? textInfo = null,Object? attachmentInfo = null,}) {
  return _then(_MkvInfo(
fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,videoInfo: null == videoInfo ? _self._videoInfo : videoInfo // ignore: cast_nullable_to_non_nullable
as List<MkvTrackInfo>,audioInfo: null == audioInfo ? _self._audioInfo : audioInfo // ignore: cast_nullable_to_non_nullable
as List<MkvTrackInfo>,textInfo: null == textInfo ? _self._textInfo : textInfo // ignore: cast_nullable_to_non_nullable
as List<MkvTrackInfo>,attachmentInfo: null == attachmentInfo ? _self._attachmentInfo : attachmentInfo // ignore: cast_nullable_to_non_nullable
as List<MkvAttachmentInfo>,
  ));
}


}

/// @nodoc
mixin _$MkvTrackInfo {

 int get id; String get uid; bool get enabledFlag; bool get defaultFlag; bool get originalFlag; bool get forcedFlag; bool get commentaryFlag; bool get hearingImpairedFlag; bool get visualImpairedFlag; bool get textDescriptionFlag;
/// Create a copy of MkvTrackInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MkvTrackInfoCopyWith<MkvTrackInfo> get copyWith => _$MkvTrackInfoCopyWithImpl<MkvTrackInfo>(this as MkvTrackInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MkvTrackInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MkvTrackInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.enabledFlag, _this.enabledFlag) || other.enabledFlag == _this.enabledFlag)&&(identical(other.defaultFlag, _this.defaultFlag) || other.defaultFlag == _this.defaultFlag)&&(identical(other.originalFlag, _this.originalFlag) || other.originalFlag == _this.originalFlag)&&(identical(other.forcedFlag, _this.forcedFlag) || other.forcedFlag == _this.forcedFlag)&&(identical(other.commentaryFlag, _this.commentaryFlag) || other.commentaryFlag == _this.commentaryFlag)&&(identical(other.hearingImpairedFlag, _this.hearingImpairedFlag) || other.hearingImpairedFlag == _this.hearingImpairedFlag)&&(identical(other.visualImpairedFlag, _this.visualImpairedFlag) || other.visualImpairedFlag == _this.visualImpairedFlag)&&(identical(other.textDescriptionFlag, _this.textDescriptionFlag) || other.textDescriptionFlag == _this.textDescriptionFlag));
}


@override
int get hashCode {
  final _this = this as MkvTrackInfo;
  return Object.hash(runtimeType,_this.id,_this.uid,_this.enabledFlag,_this.defaultFlag,_this.originalFlag,_this.forcedFlag,_this.commentaryFlag,_this.hearingImpairedFlag,_this.visualImpairedFlag,_this.textDescriptionFlag);
}

@override
String toString() {
  final _this = this as MkvTrackInfo;
  return 'MkvTrackInfo(id: ${_this.id}, uid: ${_this.uid}, enabledFlag: ${_this.enabledFlag}, defaultFlag: ${_this.defaultFlag}, originalFlag: ${_this.originalFlag}, forcedFlag: ${_this.forcedFlag}, commentaryFlag: ${_this.commentaryFlag}, hearingImpairedFlag: ${_this.hearingImpairedFlag}, visualImpairedFlag: ${_this.visualImpairedFlag}, textDescriptionFlag: ${_this.textDescriptionFlag})';
}


}

/// @nodoc
abstract mixin class $MkvTrackInfoCopyWith<$Res>  {
  factory $MkvTrackInfoCopyWith(MkvTrackInfo value, $Res Function(MkvTrackInfo) _then) = _$MkvTrackInfoCopyWithImpl;
@useResult
$Res call({
 int id, String uid, bool enabledFlag, bool defaultFlag, bool originalFlag, bool forcedFlag, bool commentaryFlag, bool hearingImpairedFlag, bool visualImpairedFlag, bool textDescriptionFlag
});




}
/// @nodoc
class _$MkvTrackInfoCopyWithImpl<$Res>
    implements $MkvTrackInfoCopyWith<$Res> {
  _$MkvTrackInfoCopyWithImpl(this._self, this._then);

  final MkvTrackInfo _self;
  final $Res Function(MkvTrackInfo) _then;

/// Create a copy of MkvTrackInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? uid = null,Object? enabledFlag = null,Object? defaultFlag = null,Object? originalFlag = null,Object? forcedFlag = null,Object? commentaryFlag = null,Object? hearingImpairedFlag = null,Object? visualImpairedFlag = null,Object? textDescriptionFlag = null,}) {
  return _then(MkvTrackInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,enabledFlag: null == enabledFlag ? _self.enabledFlag : enabledFlag // ignore: cast_nullable_to_non_nullable
as bool,defaultFlag: null == defaultFlag ? _self.defaultFlag : defaultFlag // ignore: cast_nullable_to_non_nullable
as bool,originalFlag: null == originalFlag ? _self.originalFlag : originalFlag // ignore: cast_nullable_to_non_nullable
as bool,forcedFlag: null == forcedFlag ? _self.forcedFlag : forcedFlag // ignore: cast_nullable_to_non_nullable
as bool,commentaryFlag: null == commentaryFlag ? _self.commentaryFlag : commentaryFlag // ignore: cast_nullable_to_non_nullable
as bool,hearingImpairedFlag: null == hearingImpairedFlag ? _self.hearingImpairedFlag : hearingImpairedFlag // ignore: cast_nullable_to_non_nullable
as bool,visualImpairedFlag: null == visualImpairedFlag ? _self.visualImpairedFlag : visualImpairedFlag // ignore: cast_nullable_to_non_nullable
as bool,textDescriptionFlag: null == textDescriptionFlag ? _self.textDescriptionFlag : textDescriptionFlag // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MkvTrackInfo].
extension MkvTrackInfoPatterns on MkvTrackInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MkvTrackInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MkvTrackInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MkvTrackInfo value)  $default,){
final _that = this;
switch (_that) {
case _MkvTrackInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MkvTrackInfo value)?  $default,){
final _that = this;
switch (_that) {
case _MkvTrackInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String uid,  bool enabledFlag,  bool defaultFlag,  bool originalFlag,  bool forcedFlag,  bool commentaryFlag,  bool hearingImpairedFlag,  bool visualImpairedFlag,  bool textDescriptionFlag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MkvTrackInfo() when $default != null:
return $default(_that.id,_that.uid,_that.enabledFlag,_that.defaultFlag,_that.originalFlag,_that.forcedFlag,_that.commentaryFlag,_that.hearingImpairedFlag,_that.visualImpairedFlag,_that.textDescriptionFlag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String uid,  bool enabledFlag,  bool defaultFlag,  bool originalFlag,  bool forcedFlag,  bool commentaryFlag,  bool hearingImpairedFlag,  bool visualImpairedFlag,  bool textDescriptionFlag)  $default,) {final _that = this;
switch (_that) {
case _MkvTrackInfo():
return $default(_that.id,_that.uid,_that.enabledFlag,_that.defaultFlag,_that.originalFlag,_that.forcedFlag,_that.commentaryFlag,_that.hearingImpairedFlag,_that.visualImpairedFlag,_that.textDescriptionFlag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String uid,  bool enabledFlag,  bool defaultFlag,  bool originalFlag,  bool forcedFlag,  bool commentaryFlag,  bool hearingImpairedFlag,  bool visualImpairedFlag,  bool textDescriptionFlag)?  $default,) {final _that = this;
switch (_that) {
case _MkvTrackInfo() when $default != null:
return $default(_that.id,_that.uid,_that.enabledFlag,_that.defaultFlag,_that.originalFlag,_that.forcedFlag,_that.commentaryFlag,_that.hearingImpairedFlag,_that.visualImpairedFlag,_that.textDescriptionFlag);case _:
  return null;

}
}

}

/// @nodoc


class _MkvTrackInfo implements MkvTrackInfo {
  const _MkvTrackInfo({required this.id, required this.uid, required this.enabledFlag, required this.defaultFlag, required this.originalFlag, required this.forcedFlag, required this.commentaryFlag, required this.hearingImpairedFlag, required this.visualImpairedFlag, required this.textDescriptionFlag});
  

@override final  int id;
@override final  String uid;
@override final  bool enabledFlag;
@override final  bool defaultFlag;
@override final  bool originalFlag;
@override final  bool forcedFlag;
@override final  bool commentaryFlag;
@override final  bool hearingImpairedFlag;
@override final  bool visualImpairedFlag;
@override final  bool textDescriptionFlag;

/// Create a copy of MkvTrackInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MkvTrackInfoCopyWith<_MkvTrackInfo> get copyWith => __$MkvTrackInfoCopyWithImpl<_MkvTrackInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MkvTrackInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.enabledFlag, enabledFlag) || other.enabledFlag == enabledFlag)&&(identical(other.defaultFlag, defaultFlag) || other.defaultFlag == defaultFlag)&&(identical(other.originalFlag, originalFlag) || other.originalFlag == originalFlag)&&(identical(other.forcedFlag, forcedFlag) || other.forcedFlag == forcedFlag)&&(identical(other.commentaryFlag, commentaryFlag) || other.commentaryFlag == commentaryFlag)&&(identical(other.hearingImpairedFlag, hearingImpairedFlag) || other.hearingImpairedFlag == hearingImpairedFlag)&&(identical(other.visualImpairedFlag, visualImpairedFlag) || other.visualImpairedFlag == visualImpairedFlag)&&(identical(other.textDescriptionFlag, textDescriptionFlag) || other.textDescriptionFlag == textDescriptionFlag));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,uid,enabledFlag,defaultFlag,originalFlag,forcedFlag,commentaryFlag,hearingImpairedFlag,visualImpairedFlag,textDescriptionFlag);
}

@override
String toString() {
    return 'MkvTrackInfo(id: $id, uid: $uid, enabledFlag: $enabledFlag, defaultFlag: $defaultFlag, originalFlag: $originalFlag, forcedFlag: $forcedFlag, commentaryFlag: $commentaryFlag, hearingImpairedFlag: $hearingImpairedFlag, visualImpairedFlag: $visualImpairedFlag, textDescriptionFlag: $textDescriptionFlag)';
}


}

/// @nodoc
abstract mixin class _$MkvTrackInfoCopyWith<$Res> implements $MkvTrackInfoCopyWith<$Res> {
  factory _$MkvTrackInfoCopyWith(_MkvTrackInfo value, $Res Function(_MkvTrackInfo) _then) = __$MkvTrackInfoCopyWithImpl;
@override @useResult
$Res call({
 int id, String uid, bool enabledFlag, bool defaultFlag, bool originalFlag, bool forcedFlag, bool commentaryFlag, bool hearingImpairedFlag, bool visualImpairedFlag, bool textDescriptionFlag
});




}
/// @nodoc
class __$MkvTrackInfoCopyWithImpl<$Res>
    implements _$MkvTrackInfoCopyWith<$Res> {
  __$MkvTrackInfoCopyWithImpl(this._self, this._then);

  final _MkvTrackInfo _self;
  final $Res Function(_MkvTrackInfo) _then;

/// Create a copy of MkvTrackInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? uid = null,Object? enabledFlag = null,Object? defaultFlag = null,Object? originalFlag = null,Object? forcedFlag = null,Object? commentaryFlag = null,Object? hearingImpairedFlag = null,Object? visualImpairedFlag = null,Object? textDescriptionFlag = null,}) {
  return _then(_MkvTrackInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,enabledFlag: null == enabledFlag ? _self.enabledFlag : enabledFlag // ignore: cast_nullable_to_non_nullable
as bool,defaultFlag: null == defaultFlag ? _self.defaultFlag : defaultFlag // ignore: cast_nullable_to_non_nullable
as bool,originalFlag: null == originalFlag ? _self.originalFlag : originalFlag // ignore: cast_nullable_to_non_nullable
as bool,forcedFlag: null == forcedFlag ? _self.forcedFlag : forcedFlag // ignore: cast_nullable_to_non_nullable
as bool,commentaryFlag: null == commentaryFlag ? _self.commentaryFlag : commentaryFlag // ignore: cast_nullable_to_non_nullable
as bool,hearingImpairedFlag: null == hearingImpairedFlag ? _self.hearingImpairedFlag : hearingImpairedFlag // ignore: cast_nullable_to_non_nullable
as bool,visualImpairedFlag: null == visualImpairedFlag ? _self.visualImpairedFlag : visualImpairedFlag // ignore: cast_nullable_to_non_nullable
as bool,textDescriptionFlag: null == textDescriptionFlag ? _self.textDescriptionFlag : textDescriptionFlag // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$MkvAttachmentInfo {

 int get id; String get uid; String get name; String get type; int get size;
/// Create a copy of MkvAttachmentInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MkvAttachmentInfoCopyWith<MkvAttachmentInfo> get copyWith => _$MkvAttachmentInfoCopyWithImpl<MkvAttachmentInfo>(this as MkvAttachmentInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MkvAttachmentInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MkvAttachmentInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.size, _this.size) || other.size == _this.size));
}


@override
int get hashCode {
  final _this = this as MkvAttachmentInfo;
  return Object.hash(runtimeType,_this.id,_this.uid,_this.name,_this.type,_this.size);
}

@override
String toString() {
  final _this = this as MkvAttachmentInfo;
  return 'MkvAttachmentInfo(id: ${_this.id}, uid: ${_this.uid}, name: ${_this.name}, type: ${_this.type}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $MkvAttachmentInfoCopyWith<$Res>  {
  factory $MkvAttachmentInfoCopyWith(MkvAttachmentInfo value, $Res Function(MkvAttachmentInfo) _then) = _$MkvAttachmentInfoCopyWithImpl;
@useResult
$Res call({
 int id, String uid, String name, String type, int size
});




}
/// @nodoc
class _$MkvAttachmentInfoCopyWithImpl<$Res>
    implements $MkvAttachmentInfoCopyWith<$Res> {
  _$MkvAttachmentInfoCopyWithImpl(this._self, this._then);

  final MkvAttachmentInfo _self;
  final $Res Function(MkvAttachmentInfo) _then;

/// Create a copy of MkvAttachmentInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? uid = null,Object? name = null,Object? type = null,Object? size = null,}) {
  return _then(MkvAttachmentInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MkvAttachmentInfo].
extension MkvAttachmentInfoPatterns on MkvAttachmentInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MkvAttachmentInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MkvAttachmentInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MkvAttachmentInfo value)  $default,){
final _that = this;
switch (_that) {
case _MkvAttachmentInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MkvAttachmentInfo value)?  $default,){
final _that = this;
switch (_that) {
case _MkvAttachmentInfo() when $default != null:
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
case _MkvAttachmentInfo() when $default != null:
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
case _MkvAttachmentInfo():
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
case _MkvAttachmentInfo() when $default != null:
return $default(_that.id,_that.uid,_that.name,_that.type,_that.size);case _:
  return null;

}
}

}

/// @nodoc


class _MkvAttachmentInfo implements MkvAttachmentInfo {
  const _MkvAttachmentInfo({required this.id, required this.uid, required this.name, required this.type, required this.size});
  

@override final  int id;
@override final  String uid;
@override final  String name;
@override final  String type;
@override final  int size;

/// Create a copy of MkvAttachmentInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MkvAttachmentInfoCopyWith<_MkvAttachmentInfo> get copyWith => __$MkvAttachmentInfoCopyWithImpl<_MkvAttachmentInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MkvAttachmentInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.size, size) || other.size == size));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,uid,name,type,size);
}

@override
String toString() {
    return 'MkvAttachmentInfo(id: $id, uid: $uid, name: $name, type: $type, size: $size)';
}


}

/// @nodoc
abstract mixin class _$MkvAttachmentInfoCopyWith<$Res> implements $MkvAttachmentInfoCopyWith<$Res> {
  factory _$MkvAttachmentInfoCopyWith(_MkvAttachmentInfo value, $Res Function(_MkvAttachmentInfo) _then) = __$MkvAttachmentInfoCopyWithImpl;
@override @useResult
$Res call({
 int id, String uid, String name, String type, int size
});




}
/// @nodoc
class __$MkvAttachmentInfoCopyWithImpl<$Res>
    implements _$MkvAttachmentInfoCopyWith<$Res> {
  __$MkvAttachmentInfoCopyWithImpl(this._self, this._then);

  final _MkvAttachmentInfo _self;
  final $Res Function(_MkvAttachmentInfo) _then;

/// Create a copy of MkvAttachmentInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? uid = null,Object? name = null,Object? type = null,Object? size = null,}) {
  return _then(_MkvAttachmentInfo(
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
