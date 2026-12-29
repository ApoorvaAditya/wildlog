// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offline_data_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfflineDataEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineDataEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineDataEvent()';
}


}

/// @nodoc
class $OfflineDataEventCopyWith<$Res>  {
$OfflineDataEventCopyWith(OfflineDataEvent _, $Res Function(OfflineDataEvent) __);
}


/// Adds pattern-matching-related methods to [OfflineDataEvent].
extension OfflineDataEventPatterns on OfflineDataEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OfflineDataClearPressed value)?  clearPressed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OfflineDataClearPressed() when clearPressed != null:
return clearPressed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OfflineDataClearPressed value)  clearPressed,}){
final _that = this;
switch (_that) {
case OfflineDataClearPressed():
return clearPressed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OfflineDataClearPressed value)?  clearPressed,}){
final _that = this;
switch (_that) {
case OfflineDataClearPressed() when clearPressed != null:
return clearPressed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  clearPressed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OfflineDataClearPressed() when clearPressed != null:
return clearPressed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  clearPressed,}) {final _that = this;
switch (_that) {
case OfflineDataClearPressed():
return clearPressed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  clearPressed,}) {final _that = this;
switch (_that) {
case OfflineDataClearPressed() when clearPressed != null:
return clearPressed();case _:
  return null;

}
}

}

/// @nodoc


class OfflineDataClearPressed implements OfflineDataEvent {
  const OfflineDataClearPressed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineDataClearPressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineDataEvent.clearPressed()';
}


}




/// @nodoc
mixin _$OfflineDataState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineDataState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineDataState()';
}


}

/// @nodoc
class $OfflineDataStateCopyWith<$Res>  {
$OfflineDataStateCopyWith(OfflineDataState _, $Res Function(OfflineDataState) __);
}


/// Adds pattern-matching-related methods to [OfflineDataState].
extension OfflineDataStatePatterns on OfflineDataState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OfflineDataIdle value)?  idle,TResult Function( OfflineDataClearing value)?  clearing,TResult Function( OfflineDataCleared value)?  cleared,TResult Function( OfflineDataFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OfflineDataIdle() when idle != null:
return idle(_that);case OfflineDataClearing() when clearing != null:
return clearing(_that);case OfflineDataCleared() when cleared != null:
return cleared(_that);case OfflineDataFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OfflineDataIdle value)  idle,required TResult Function( OfflineDataClearing value)  clearing,required TResult Function( OfflineDataCleared value)  cleared,required TResult Function( OfflineDataFailed value)  failed,}){
final _that = this;
switch (_that) {
case OfflineDataIdle():
return idle(_that);case OfflineDataClearing():
return clearing(_that);case OfflineDataCleared():
return cleared(_that);case OfflineDataFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OfflineDataIdle value)?  idle,TResult? Function( OfflineDataClearing value)?  clearing,TResult? Function( OfflineDataCleared value)?  cleared,TResult? Function( OfflineDataFailed value)?  failed,}){
final _that = this;
switch (_that) {
case OfflineDataIdle() when idle != null:
return idle(_that);case OfflineDataClearing() when clearing != null:
return clearing(_that);case OfflineDataCleared() when cleared != null:
return cleared(_that);case OfflineDataFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  clearing,TResult Function()?  cleared,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OfflineDataIdle() when idle != null:
return idle();case OfflineDataClearing() when clearing != null:
return clearing();case OfflineDataCleared() when cleared != null:
return cleared();case OfflineDataFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  clearing,required TResult Function()  cleared,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case OfflineDataIdle():
return idle();case OfflineDataClearing():
return clearing();case OfflineDataCleared():
return cleared();case OfflineDataFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  clearing,TResult? Function()?  cleared,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case OfflineDataIdle() when idle != null:
return idle();case OfflineDataClearing() when clearing != null:
return clearing();case OfflineDataCleared() when cleared != null:
return cleared();case OfflineDataFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class OfflineDataIdle implements OfflineDataState {
  const OfflineDataIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineDataIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineDataState.idle()';
}


}




/// @nodoc


class OfflineDataClearing implements OfflineDataState {
  const OfflineDataClearing();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineDataClearing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineDataState.clearing()';
}


}




/// @nodoc


class OfflineDataCleared implements OfflineDataState {
  const OfflineDataCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineDataCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineDataState.cleared()';
}


}




/// @nodoc


class OfflineDataFailed implements OfflineDataState {
  const OfflineDataFailed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineDataFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineDataState.failed()';
}


}




// dart format on
