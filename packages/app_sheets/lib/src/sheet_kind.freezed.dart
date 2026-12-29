// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sheet_kind.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SheetKind {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SheetKind);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SheetKind()';
}


}

/// @nodoc
class $SheetKindCopyWith<$Res>  {
$SheetKindCopyWith(SheetKind _, $Res Function(SheetKind) __);
}


/// Adds pattern-matching-related methods to [SheetKind].
extension SheetKindPatterns on SheetKind {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ResizableSheet value)?  resizable,TResult Function( PageSheet value)?  page,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ResizableSheet() when resizable != null:
return resizable(_that);case PageSheet() when page != null:
return page(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ResizableSheet value)  resizable,required TResult Function( PageSheet value)  page,}){
final _that = this;
switch (_that) {
case ResizableSheet():
return resizable(_that);case PageSheet():
return page(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ResizableSheet value)?  resizable,TResult? Function( PageSheet value)?  page,}){
final _that = this;
switch (_that) {
case ResizableSheet() when resizable != null:
return resizable(_that);case PageSheet() when page != null:
return page(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SheetTexts texts)?  resizable,TResult Function()?  page,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ResizableSheet() when resizable != null:
return resizable(_that.texts);case PageSheet() when page != null:
return page();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SheetTexts texts)  resizable,required TResult Function()  page,}) {final _that = this;
switch (_that) {
case ResizableSheet():
return resizable(_that.texts);case PageSheet():
return page();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SheetTexts texts)?  resizable,TResult? Function()?  page,}) {final _that = this;
switch (_that) {
case ResizableSheet() when resizable != null:
return resizable(_that.texts);case PageSheet() when page != null:
return page();case _:
  return null;

}
}

}

/// @nodoc


class ResizableSheet implements SheetKind {
  const ResizableSheet(this.texts);
  

 final  SheetTexts texts;

/// Create a copy of SheetKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResizableSheetCopyWith<ResizableSheet> get copyWith => _$ResizableSheetCopyWithImpl<ResizableSheet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResizableSheet&&(identical(other.texts, texts) || other.texts == texts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,texts);
}

@override
String toString() {
    return 'SheetKind.resizable(texts: $texts)';
}


}

/// @nodoc
abstract mixin class $ResizableSheetCopyWith<$Res> implements $SheetKindCopyWith<$Res> {
  factory $ResizableSheetCopyWith(ResizableSheet value, $Res Function(ResizableSheet) _then) = _$ResizableSheetCopyWithImpl;
@useResult
$Res call({
 SheetTexts texts
});




}
/// @nodoc
class _$ResizableSheetCopyWithImpl<$Res>
    implements $ResizableSheetCopyWith<$Res> {
  _$ResizableSheetCopyWithImpl(this._self, this._then);

  final ResizableSheet _self;
  final $Res Function(ResizableSheet) _then;

/// Create a copy of SheetKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? texts = null,}) {
  return _then(ResizableSheet(
null == texts ? _self.texts : texts // ignore: cast_nullable_to_non_nullable
as SheetTexts,
  ));
}


}

/// @nodoc


class PageSheet implements SheetKind {
  const PageSheet();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PageSheet);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SheetKind.page()';
}


}




// dart format on
