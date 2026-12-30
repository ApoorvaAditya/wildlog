// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'share_content.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShareText {

 String get text; Option<String> get subject;



@override
bool operator ==(Object other) {
  final _this = this as ShareText;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareText&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.subject, _this.subject) || other.subject == _this.subject));
}


@override
int get hashCode {
  final _this = this as ShareText;
  return Object.hash(runtimeType,_this.text,_this.subject);
}

@override
String toString() {
  final _this = this as ShareText;
  return 'ShareText(text: ${_this.text}, subject: ${_this.subject})';
}


}





/// @nodoc


class _ShareText extends ShareText {
  const _ShareText(this.text, this.subject): super._();
  

@override final  String text;
@override final  Option<String> subject;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareText&&(identical(other.text, text) || other.text == text)&&(identical(other.subject, subject) || other.subject == subject));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,subject);
}

@override
String toString() {
    return 'ShareText._internal(text: $text, subject: $subject)';
}


}




/// @nodoc
mixin _$ShareLink {

 HttpUrl get url;
/// Create a copy of ShareLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareLinkCopyWith<ShareLink> get copyWith => _$ShareLinkCopyWithImpl<ShareLink>(this as ShareLink, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShareLink;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareLink&&(identical(other.url, _this.url) || other.url == _this.url));
}


@override
int get hashCode {
  final _this = this as ShareLink;
  return Object.hash(runtimeType,_this.url);
}

@override
String toString() {
  final _this = this as ShareLink;
  return 'ShareLink(url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $ShareLinkCopyWith<$Res>  {
  factory $ShareLinkCopyWith(ShareLink value, $Res Function(ShareLink) _then) = _$ShareLinkCopyWithImpl;
@useResult
$Res call({
 HttpUrl url
});




}
/// @nodoc
class _$ShareLinkCopyWithImpl<$Res>
    implements $ShareLinkCopyWith<$Res> {
  _$ShareLinkCopyWithImpl(this._self, this._then);

  final ShareLink _self;
  final $Res Function(ShareLink) _then;

/// Create a copy of ShareLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,}) {
  return _then(ShareLink(
null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as HttpUrl,
  ));
}

}


/// Adds pattern-matching-related methods to [ShareLink].
extension ShareLinkPatterns on ShareLink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShareLink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShareLink() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShareLink value)  $default,){
final _that = this;
switch (_that) {
case _ShareLink():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShareLink value)?  $default,){
final _that = this;
switch (_that) {
case _ShareLink() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HttpUrl url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShareLink() when $default != null:
return $default(_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HttpUrl url)  $default,) {final _that = this;
switch (_that) {
case _ShareLink():
return $default(_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HttpUrl url)?  $default,) {final _that = this;
switch (_that) {
case _ShareLink() when $default != null:
return $default(_that.url);case _:
  return null;

}
}

}

/// @nodoc


class _ShareLink implements ShareLink {
  const _ShareLink(this.url);
  

@override final  HttpUrl url;

/// Create a copy of ShareLink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShareLinkCopyWith<_ShareLink> get copyWith => __$ShareLinkCopyWithImpl<_ShareLink>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareLink&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url);
}

@override
String toString() {
    return 'ShareLink(url: $url)';
}


}

/// @nodoc
abstract mixin class _$ShareLinkCopyWith<$Res> implements $ShareLinkCopyWith<$Res> {
  factory _$ShareLinkCopyWith(_ShareLink value, $Res Function(_ShareLink) _then) = __$ShareLinkCopyWithImpl;
@override @useResult
$Res call({
 HttpUrl url
});




}
/// @nodoc
class __$ShareLinkCopyWithImpl<$Res>
    implements _$ShareLinkCopyWith<$Res> {
  __$ShareLinkCopyWithImpl(this._self, this._then);

  final _ShareLink _self;
  final $Res Function(_ShareLink) _then;

/// Create a copy of ShareLink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,}) {
  return _then(_ShareLink(
null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as HttpUrl,
  ));
}


}

/// @nodoc
mixin _$ShareImage {

 Uint8List get png; String get fileName; Option<ShareText> get text;



@override
bool operator ==(Object other) {
  final _this = this as ShareImage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareImage&&const DeepCollectionEquality().equals(other.png, _this.png)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.text, _this.text) || other.text == _this.text));
}


@override
int get hashCode {
  final _this = this as ShareImage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.png),_this.fileName,_this.text);
}

@override
String toString() {
  final _this = this as ShareImage;
  return 'ShareImage(png: ${_this.png}, fileName: ${_this.fileName}, text: ${_this.text})';
}


}





/// @nodoc


class _ShareImage extends ShareImage {
  const _ShareImage(this.png, this.fileName, this.text): super._();
  

@override final  Uint8List png;
@override final  String fileName;
@override final  Option<ShareText> text;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareImage&&const DeepCollectionEquality().equals(other.png, png)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(png),fileName,text);
}

@override
String toString() {
    return 'ShareImage._internal(png: $png, fileName: $fileName, text: $text)';
}


}




// dart format on
