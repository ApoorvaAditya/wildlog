// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationText {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as NotificationText;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationText&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as NotificationText;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as NotificationText;
  return 'NotificationText(value: ${_this.value})';
}


}





/// @nodoc


class _NotificationText extends NotificationText {
  const _NotificationText(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationText&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'NotificationText._internal(value: $value)';
}


}




/// @nodoc
mixin _$NotificationId {

 int get value;



@override
bool operator ==(Object other) {
  final _this = this as NotificationId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationId&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as NotificationId;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as NotificationId;
  return 'NotificationId(value: ${_this.value})';
}


}





/// @nodoc


class _NotificationId extends NotificationId {
  const _NotificationId(this.value): super._();
  

@override final  int value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'NotificationId._internal(value: $value)';
}


}




/// @nodoc
mixin _$NotificationContent {

 NotificationText get title; NotificationText get body;
/// Create a copy of NotificationContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationContentCopyWith<NotificationContent> get copyWith => _$NotificationContentCopyWithImpl<NotificationContent>(this as NotificationContent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationContent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationContent&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body));
}


@override
int get hashCode {
  final _this = this as NotificationContent;
  return Object.hash(runtimeType,_this.title,_this.body);
}

@override
String toString() {
  final _this = this as NotificationContent;
  return 'NotificationContent(title: ${_this.title}, body: ${_this.body})';
}


}

/// @nodoc
abstract mixin class $NotificationContentCopyWith<$Res>  {
  factory $NotificationContentCopyWith(NotificationContent value, $Res Function(NotificationContent) _then) = _$NotificationContentCopyWithImpl;
@useResult
$Res call({
 NotificationText title, NotificationText body
});




}
/// @nodoc
class _$NotificationContentCopyWithImpl<$Res>
    implements $NotificationContentCopyWith<$Res> {
  _$NotificationContentCopyWithImpl(this._self, this._then);

  final NotificationContent _self;
  final $Res Function(NotificationContent) _then;

/// Create a copy of NotificationContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? body = null,}) {
  return _then(NotificationContent(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as NotificationText,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as NotificationText,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationContent].
extension NotificationContentPatterns on NotificationContent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationContent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationContent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationContent value)  $default,){
final _that = this;
switch (_that) {
case _NotificationContent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationContent value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationContent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NotificationText title,  NotificationText body)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationContent() when $default != null:
return $default(_that.title,_that.body);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NotificationText title,  NotificationText body)  $default,) {final _that = this;
switch (_that) {
case _NotificationContent():
return $default(_that.title,_that.body);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NotificationText title,  NotificationText body)?  $default,) {final _that = this;
switch (_that) {
case _NotificationContent() when $default != null:
return $default(_that.title,_that.body);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationContent implements NotificationContent {
  const _NotificationContent({required this.title, required this.body});
  

@override final  NotificationText title;
@override final  NotificationText body;

/// Create a copy of NotificationContent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationContentCopyWith<_NotificationContent> get copyWith => __$NotificationContentCopyWithImpl<_NotificationContent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationContent&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,body);
}

@override
String toString() {
    return 'NotificationContent(title: $title, body: $body)';
}


}

/// @nodoc
abstract mixin class _$NotificationContentCopyWith<$Res> implements $NotificationContentCopyWith<$Res> {
  factory _$NotificationContentCopyWith(_NotificationContent value, $Res Function(_NotificationContent) _then) = __$NotificationContentCopyWithImpl;
@override @useResult
$Res call({
 NotificationText title, NotificationText body
});




}
/// @nodoc
class __$NotificationContentCopyWithImpl<$Res>
    implements _$NotificationContentCopyWith<$Res> {
  __$NotificationContentCopyWithImpl(this._self, this._then);

  final _NotificationContent _self;
  final $Res Function(_NotificationContent) _then;

/// Create a copy of NotificationContent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? body = null,}) {
  return _then(_NotificationContent(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as NotificationText,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as NotificationText,
  ));
}


}

// dart format on
