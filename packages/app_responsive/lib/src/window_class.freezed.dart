// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'window_class.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WindowClass {

 WindowWidthClass get width; WindowHeightClass get height;
/// Create a copy of WindowClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WindowClassCopyWith<WindowClass> get copyWith => _$WindowClassCopyWithImpl<WindowClass>(this as WindowClass, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WindowClass;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WindowClass&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height));
}


@override
int get hashCode {
  final _this = this as WindowClass;
  return Object.hash(runtimeType,_this.width,_this.height);
}

@override
String toString() {
  final _this = this as WindowClass;
  return 'WindowClass(width: ${_this.width}, height: ${_this.height})';
}


}

/// @nodoc
abstract mixin class $WindowClassCopyWith<$Res>  {
  factory $WindowClassCopyWith(WindowClass value, $Res Function(WindowClass) _then) = _$WindowClassCopyWithImpl;
@useResult
$Res call({
 WindowWidthClass width, WindowHeightClass height
});




}
/// @nodoc
class _$WindowClassCopyWithImpl<$Res>
    implements $WindowClassCopyWith<$Res> {
  _$WindowClassCopyWithImpl(this._self, this._then);

  final WindowClass _self;
  final $Res Function(WindowClass) _then;

/// Create a copy of WindowClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? width = null,Object? height = null,}) {
  return _then(WindowClass(
width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as WindowWidthClass,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as WindowHeightClass,
  ));
}

}


/// Adds pattern-matching-related methods to [WindowClass].
extension WindowClassPatterns on WindowClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WindowClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WindowClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WindowClass value)  $default,){
final _that = this;
switch (_that) {
case _WindowClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WindowClass value)?  $default,){
final _that = this;
switch (_that) {
case _WindowClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WindowWidthClass width,  WindowHeightClass height)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WindowClass() when $default != null:
return $default(_that.width,_that.height);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WindowWidthClass width,  WindowHeightClass height)  $default,) {final _that = this;
switch (_that) {
case _WindowClass():
return $default(_that.width,_that.height);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WindowWidthClass width,  WindowHeightClass height)?  $default,) {final _that = this;
switch (_that) {
case _WindowClass() when $default != null:
return $default(_that.width,_that.height);case _:
  return null;

}
}

}

/// @nodoc


class _WindowClass implements WindowClass {
  const _WindowClass({required this.width, required this.height});
  

@override final  WindowWidthClass width;
@override final  WindowHeightClass height;

/// Create a copy of WindowClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WindowClassCopyWith<_WindowClass> get copyWith => __$WindowClassCopyWithImpl<_WindowClass>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WindowClass&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height));
}


@override
int get hashCode {
    return Object.hash(runtimeType,width,height);
}

@override
String toString() {
    return 'WindowClass(width: $width, height: $height)';
}


}

/// @nodoc
abstract mixin class _$WindowClassCopyWith<$Res> implements $WindowClassCopyWith<$Res> {
  factory _$WindowClassCopyWith(_WindowClass value, $Res Function(_WindowClass) _then) = __$WindowClassCopyWithImpl;
@override @useResult
$Res call({
 WindowWidthClass width, WindowHeightClass height
});




}
/// @nodoc
class __$WindowClassCopyWithImpl<$Res>
    implements _$WindowClassCopyWith<$Res> {
  __$WindowClassCopyWithImpl(this._self, this._then);

  final _WindowClass _self;
  final $Res Function(_WindowClass) _then;

/// Create a copy of WindowClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? width = null,Object? height = null,}) {
  return _then(_WindowClass(
width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as WindowWidthClass,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as WindowHeightClass,
  ));
}


}

// dart format on
