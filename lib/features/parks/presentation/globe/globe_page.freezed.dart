// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'globe_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GlobePage {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobePage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GlobePage()';
}


}

/// @nodoc
class $GlobePageCopyWith<$Res>  {
$GlobePageCopyWith(GlobePage _, $Res Function(GlobePage) __);
}


/// Adds pattern-matching-related methods to [GlobePage].
extension GlobePagePatterns on GlobePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GlobePageLoading value)?  loading,TResult Function( GlobePageRunning value)?  running,TResult Function( GlobePageFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GlobePageLoading() when loading != null:
return loading(_that);case GlobePageRunning() when running != null:
return running(_that);case GlobePageFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GlobePageLoading value)  loading,required TResult Function( GlobePageRunning value)  running,required TResult Function( GlobePageFailed value)  failed,}){
final _that = this;
switch (_that) {
case GlobePageLoading():
return loading(_that);case GlobePageRunning():
return running(_that);case GlobePageFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GlobePageLoading value)?  loading,TResult? Function( GlobePageRunning value)?  running,TResult? Function( GlobePageFailed value)?  failed,}){
final _that = this;
switch (_that) {
case GlobePageLoading() when loading != null:
return loading(_that);case GlobePageRunning() when running != null:
return running(_that);case GlobePageFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( int load,  bool isShown)?  running,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GlobePageLoading() when loading != null:
return loading();case GlobePageRunning() when running != null:
return running(_that.load,_that.isShown);case GlobePageFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( int load,  bool isShown)  running,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case GlobePageLoading():
return loading();case GlobePageRunning():
return running(_that.load,_that.isShown);case GlobePageFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( int load,  bool isShown)?  running,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case GlobePageLoading() when loading != null:
return loading();case GlobePageRunning() when running != null:
return running(_that.load,_that.isShown);case GlobePageFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class GlobePageLoading extends GlobePage {
  const GlobePageLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobePageLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GlobePage.loading()';
}


}




/// @nodoc


class GlobePageRunning extends GlobePage {
  const GlobePageRunning({required this.load, required this.isShown}): super._();
  

 final  int load;
 final  bool isShown;

/// Create a copy of GlobePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GlobePageRunningCopyWith<GlobePageRunning> get copyWith => _$GlobePageRunningCopyWithImpl<GlobePageRunning>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobePageRunning&&(identical(other.load, load) || other.load == load)&&(identical(other.isShown, isShown) || other.isShown == isShown));
}


@override
int get hashCode {
    return Object.hash(runtimeType,load,isShown);
}

@override
String toString() {
    return 'GlobePage.running(load: $load, isShown: $isShown)';
}


}

/// @nodoc
abstract mixin class $GlobePageRunningCopyWith<$Res> implements $GlobePageCopyWith<$Res> {
  factory $GlobePageRunningCopyWith(GlobePageRunning value, $Res Function(GlobePageRunning) _then) = _$GlobePageRunningCopyWithImpl;
@useResult
$Res call({
 int load, bool isShown
});




}
/// @nodoc
class _$GlobePageRunningCopyWithImpl<$Res>
    implements $GlobePageRunningCopyWith<$Res> {
  _$GlobePageRunningCopyWithImpl(this._self, this._then);

  final GlobePageRunning _self;
  final $Res Function(GlobePageRunning) _then;

/// Create a copy of GlobePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? load = null,Object? isShown = null,}) {
  return _then(GlobePageRunning(
load: null == load ? _self.load : load // ignore: cast_nullable_to_non_nullable
as int,isShown: null == isShown ? _self.isShown : isShown // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class GlobePageFailed extends GlobePage {
  const GlobePageFailed(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobePageFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GlobePage.failed()';
}


}




// dart format on
