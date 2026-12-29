// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PushToken {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as PushToken;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushToken&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as PushToken;
  return Object.hash(runtimeType,_this.value);
}



}





/// @nodoc


class _PushToken extends PushToken {
  const _PushToken(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushToken&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}



}




/// @nodoc
mixin _$PushDevice {

 PushPlatform get platform;
/// Create a copy of PushDevice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushDeviceCopyWith<PushDevice> get copyWith => _$PushDeviceCopyWithImpl<PushDevice>(this as PushDevice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushDevice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushDevice&&(identical(other.platform, _this.platform) || other.platform == _this.platform));
}


@override
int get hashCode {
  final _this = this as PushDevice;
  return Object.hash(runtimeType,_this.platform);
}

@override
String toString() {
  final _this = this as PushDevice;
  return 'PushDevice(platform: ${_this.platform})';
}


}

/// @nodoc
abstract mixin class $PushDeviceCopyWith<$Res>  {
  factory $PushDeviceCopyWith(PushDevice value, $Res Function(PushDevice) _then) = _$PushDeviceCopyWithImpl;
@useResult
$Res call({
 PushPlatform platform
});




}
/// @nodoc
class _$PushDeviceCopyWithImpl<$Res>
    implements $PushDeviceCopyWith<$Res> {
  _$PushDeviceCopyWithImpl(this._self, this._then);

  final PushDevice _self;
  final $Res Function(PushDevice) _then;

/// Create a copy of PushDevice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platform = null,}) {
  return _then(PushDevice(
null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as PushPlatform,
  ));
}

}


/// Adds pattern-matching-related methods to [PushDevice].
extension PushDevicePatterns on PushDevice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushDevice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushDevice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushDevice value)  $default,){
final _that = this;
switch (_that) {
case _PushDevice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushDevice value)?  $default,){
final _that = this;
switch (_that) {
case _PushDevice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PushPlatform platform)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushDevice() when $default != null:
return $default(_that.platform);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PushPlatform platform)  $default,) {final _that = this;
switch (_that) {
case _PushDevice():
return $default(_that.platform);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PushPlatform platform)?  $default,) {final _that = this;
switch (_that) {
case _PushDevice() when $default != null:
return $default(_that.platform);case _:
  return null;

}
}

}

/// @nodoc


class _PushDevice implements PushDevice {
  const _PushDevice(this.platform);
  

@override final  PushPlatform platform;

/// Create a copy of PushDevice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushDeviceCopyWith<_PushDevice> get copyWith => __$PushDeviceCopyWithImpl<_PushDevice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushDevice&&(identical(other.platform, platform) || other.platform == platform));
}


@override
int get hashCode {
    return Object.hash(runtimeType,platform);
}

@override
String toString() {
    return 'PushDevice(platform: $platform)';
}


}

/// @nodoc
abstract mixin class _$PushDeviceCopyWith<$Res> implements $PushDeviceCopyWith<$Res> {
  factory _$PushDeviceCopyWith(_PushDevice value, $Res Function(_PushDevice) _then) = __$PushDeviceCopyWithImpl;
@override @useResult
$Res call({
 PushPlatform platform
});




}
/// @nodoc
class __$PushDeviceCopyWithImpl<$Res>
    implements _$PushDeviceCopyWith<$Res> {
  __$PushDeviceCopyWithImpl(this._self, this._then);

  final _PushDevice _self;
  final $Res Function(_PushDevice) _then;

/// Create a copy of PushDevice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platform = null,}) {
  return _then(_PushDevice(
null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as PushPlatform,
  ));
}


}

/// @nodoc
mixin _$PushMessage {

 Option<String> get id; Option<String> get title; Option<String> get body; Map<String, String> get data;
/// Create a copy of PushMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushMessageCopyWith<PushMessage> get copyWith => _$PushMessageCopyWithImpl<PushMessage>(this as PushMessage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushMessage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushMessage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&const DeepCollectionEquality().equals(other.data, _this.data));
}


@override
int get hashCode {
  final _this = this as PushMessage;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as PushMessage;
  return 'PushMessage(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $PushMessageCopyWith<$Res>  {
  factory $PushMessageCopyWith(PushMessage value, $Res Function(PushMessage) _then) = _$PushMessageCopyWithImpl;
@useResult
$Res call({
 Option<String> id, Option<String> title, Option<String> body, Map<String, String> data
});




}
/// @nodoc
class _$PushMessageCopyWithImpl<$Res>
    implements $PushMessageCopyWith<$Res> {
  _$PushMessageCopyWithImpl(this._self, this._then);

  final PushMessage _self;
  final $Res Function(PushMessage) _then;

/// Create a copy of PushMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? data = null,}) {
  return _then(PushMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as Option<String>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as Option<String>,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as Option<String>,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PushMessage].
extension PushMessagePatterns on PushMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushMessage value)  $default,){
final _that = this;
switch (_that) {
case _PushMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushMessage value)?  $default,){
final _that = this;
switch (_that) {
case _PushMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Option<String> id,  Option<String> title,  Option<String> body,  Map<String, String> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushMessage() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Option<String> id,  Option<String> title,  Option<String> body,  Map<String, String> data)  $default,) {final _that = this;
switch (_that) {
case _PushMessage():
return $default(_that.id,_that.title,_that.body,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Option<String> id,  Option<String> title,  Option<String> body,  Map<String, String> data)?  $default,) {final _that = this;
switch (_that) {
case _PushMessage() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class _PushMessage implements PushMessage {
  const _PushMessage({required this.id, required this.title, required this.body, required  Map<String, String> data}): _data = data;
  

@override final  Option<String> id;
@override final  Option<String> title;
@override final  Option<String> body;
 final  Map<String, String> _data;
@override Map<String, String> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of PushMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushMessageCopyWith<_PushMessage> get copyWith => __$PushMessageCopyWithImpl<_PushMessage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&const DeepCollectionEquality().equals(other.data, _data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'PushMessage(id: $id, title: $title, body: $body, data: $data)';
}


}

/// @nodoc
abstract mixin class _$PushMessageCopyWith<$Res> implements $PushMessageCopyWith<$Res> {
  factory _$PushMessageCopyWith(_PushMessage value, $Res Function(_PushMessage) _then) = __$PushMessageCopyWithImpl;
@override @useResult
$Res call({
 Option<String> id, Option<String> title, Option<String> body, Map<String, String> data
});




}
/// @nodoc
class __$PushMessageCopyWithImpl<$Res>
    implements _$PushMessageCopyWith<$Res> {
  __$PushMessageCopyWithImpl(this._self, this._then);

  final _PushMessage _self;
  final $Res Function(_PushMessage) _then;

/// Create a copy of PushMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? data = null,}) {
  return _then(_PushMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as Option<String>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as Option<String>,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as Option<String>,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc
mixin _$PushFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PushFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PushFailure()';
}


}

/// @nodoc
class $PushFailureCopyWith<$Res>  {
$PushFailureCopyWith(PushFailure _, $Res Function(PushFailure) __);
}


/// Adds pattern-matching-related methods to [PushFailure].
extension PushFailurePatterns on PushFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PushPermissionDenied value)?  permissionDenied,TResult Function( PushUnavailable value)?  unavailable,TResult Function( PushFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PushPermissionDenied() when permissionDenied != null:
return permissionDenied(_that);case PushUnavailable() when unavailable != null:
return unavailable(_that);case PushFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PushPermissionDenied value)  permissionDenied,required TResult Function( PushUnavailable value)  unavailable,required TResult Function( PushFailed value)  failed,}){
final _that = this;
switch (_that) {
case PushPermissionDenied():
return permissionDenied(_that);case PushUnavailable():
return unavailable(_that);case PushFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PushPermissionDenied value)?  permissionDenied,TResult? Function( PushUnavailable value)?  unavailable,TResult? Function( PushFailed value)?  failed,}){
final _that = this;
switch (_that) {
case PushPermissionDenied() when permissionDenied != null:
return permissionDenied(_that);case PushUnavailable() when unavailable != null:
return unavailable(_that);case PushFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  permissionDenied,TResult Function()?  unavailable,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PushPermissionDenied() when permissionDenied != null:
return permissionDenied();case PushUnavailable() when unavailable != null:
return unavailable();case PushFailed() when failed != null:
return failed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  permissionDenied,required TResult Function()  unavailable,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case PushPermissionDenied():
return permissionDenied();case PushUnavailable():
return unavailable();case PushFailed():
return failed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  permissionDenied,TResult? Function()?  unavailable,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case PushPermissionDenied() when permissionDenied != null:
return permissionDenied();case PushUnavailable() when unavailable != null:
return unavailable();case PushFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class PushPermissionDenied implements PushFailure {
  const PushPermissionDenied();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PushPermissionDenied);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PushFailure.permissionDenied()';
}


}




/// @nodoc


class PushUnavailable implements PushFailure {
  const PushUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PushUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PushFailure.unavailable()';
}


}




/// @nodoc


class PushFailed implements PushFailure {
  const PushFailed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PushFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PushFailure.failed()';
}


}




// dart format on
