// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photo_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhotoRef {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoRef);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PhotoRef()';
}


}

/// @nodoc
class $PhotoRefCopyWith<$Res>  {
$PhotoRefCopyWith(PhotoRef _, $Res Function(PhotoRef) __);
}


/// Adds pattern-matching-related methods to [PhotoRef].
extension PhotoRefPatterns on PhotoRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DevicePhotoRef value)?  device,TResult Function( GooglePhotosAlbumRef value)?  googlePhotosAlbum,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DevicePhotoRef() when device != null:
return device(_that);case GooglePhotosAlbumRef() when googlePhotosAlbum != null:
return googlePhotosAlbum(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DevicePhotoRef value)  device,required TResult Function( GooglePhotosAlbumRef value)  googlePhotosAlbum,}){
final _that = this;
switch (_that) {
case DevicePhotoRef():
return device(_that);case GooglePhotosAlbumRef():
return googlePhotosAlbum(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DevicePhotoRef value)?  device,TResult? Function( GooglePhotosAlbumRef value)?  googlePhotosAlbum,}){
final _that = this;
switch (_that) {
case DevicePhotoRef() when device != null:
return device(_that);case GooglePhotosAlbumRef() when googlePhotosAlbum != null:
return googlePhotosAlbum(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DevicePhotoId id)?  device,TResult Function( GooglePhotosAlbumUrl url)?  googlePhotosAlbum,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DevicePhotoRef() when device != null:
return device(_that.id);case GooglePhotosAlbumRef() when googlePhotosAlbum != null:
return googlePhotosAlbum(_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DevicePhotoId id)  device,required TResult Function( GooglePhotosAlbumUrl url)  googlePhotosAlbum,}) {final _that = this;
switch (_that) {
case DevicePhotoRef():
return device(_that.id);case GooglePhotosAlbumRef():
return googlePhotosAlbum(_that.url);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DevicePhotoId id)?  device,TResult? Function( GooglePhotosAlbumUrl url)?  googlePhotosAlbum,}) {final _that = this;
switch (_that) {
case DevicePhotoRef() when device != null:
return device(_that.id);case GooglePhotosAlbumRef() when googlePhotosAlbum != null:
return googlePhotosAlbum(_that.url);case _:
  return null;

}
}

}

/// @nodoc


class DevicePhotoRef implements PhotoRef {
  const DevicePhotoRef(this.id);
  

 final  DevicePhotoId id;

/// Create a copy of PhotoRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DevicePhotoRefCopyWith<DevicePhotoRef> get copyWith => _$DevicePhotoRefCopyWithImpl<DevicePhotoRef>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DevicePhotoRef&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'PhotoRef.device(id: $id)';
}


}

/// @nodoc
abstract mixin class $DevicePhotoRefCopyWith<$Res> implements $PhotoRefCopyWith<$Res> {
  factory $DevicePhotoRefCopyWith(DevicePhotoRef value, $Res Function(DevicePhotoRef) _then) = _$DevicePhotoRefCopyWithImpl;
@useResult
$Res call({
 DevicePhotoId id
});




}
/// @nodoc
class _$DevicePhotoRefCopyWithImpl<$Res>
    implements $DevicePhotoRefCopyWith<$Res> {
  _$DevicePhotoRefCopyWithImpl(this._self, this._then);

  final DevicePhotoRef _self;
  final $Res Function(DevicePhotoRef) _then;

/// Create a copy of PhotoRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DevicePhotoRef(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as DevicePhotoId,
  ));
}


}

/// @nodoc


class GooglePhotosAlbumRef implements PhotoRef {
  const GooglePhotosAlbumRef(this.url);
  

 final  GooglePhotosAlbumUrl url;

/// Create a copy of PhotoRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GooglePhotosAlbumRefCopyWith<GooglePhotosAlbumRef> get copyWith => _$GooglePhotosAlbumRefCopyWithImpl<GooglePhotosAlbumRef>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GooglePhotosAlbumRef&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url);
}

@override
String toString() {
    return 'PhotoRef.googlePhotosAlbum(url: $url)';
}


}

/// @nodoc
abstract mixin class $GooglePhotosAlbumRefCopyWith<$Res> implements $PhotoRefCopyWith<$Res> {
  factory $GooglePhotosAlbumRefCopyWith(GooglePhotosAlbumRef value, $Res Function(GooglePhotosAlbumRef) _then) = _$GooglePhotosAlbumRefCopyWithImpl;
@useResult
$Res call({
 GooglePhotosAlbumUrl url
});




}
/// @nodoc
class _$GooglePhotosAlbumRefCopyWithImpl<$Res>
    implements $GooglePhotosAlbumRefCopyWith<$Res> {
  _$GooglePhotosAlbumRefCopyWithImpl(this._self, this._then);

  final GooglePhotosAlbumRef _self;
  final $Res Function(GooglePhotosAlbumRef) _then;

/// Create a copy of PhotoRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? url = null,}) {
  return _then(GooglePhotosAlbumRef(
null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as GooglePhotosAlbumUrl,
  ));
}


}

// dart format on
