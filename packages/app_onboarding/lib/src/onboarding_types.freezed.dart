// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingStepId {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as OnboardingStepId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingStepId&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as OnboardingStepId;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as OnboardingStepId;
  return 'OnboardingStepId(value: ${_this.value})';
}


}





/// @nodoc


class _OnboardingStepId extends OnboardingStepId {
  const _OnboardingStepId(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingStepId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'OnboardingStepId._internal(value: $value)';
}


}




/// @nodoc
mixin _$OnboardingFlow {

 NonEmptyList<OnboardingStepId> get steps;



@override
bool operator ==(Object other) {
  final _this = this as OnboardingFlow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingFlow&&(identical(other.steps, _this.steps) || other.steps == _this.steps));
}


@override
int get hashCode {
  final _this = this as OnboardingFlow;
  return Object.hash(runtimeType,_this.steps);
}

@override
String toString() {
  final _this = this as OnboardingFlow;
  return 'OnboardingFlow(steps: ${_this.steps})';
}


}





/// @nodoc


class _OnboardingFlow extends OnboardingFlow {
  const _OnboardingFlow(this.steps): super._();
  

@override final  NonEmptyList<OnboardingStepId> steps;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingFlow&&(identical(other.steps, steps) || other.steps == steps));
}


@override
int get hashCode {
    return Object.hash(runtimeType,steps);
}

@override
String toString() {
    return 'OnboardingFlow._internal(steps: $steps)';
}


}




/// @nodoc
mixin _$OnboardingStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OnboardingStatus()';
}


}

/// @nodoc
class $OnboardingStatusCopyWith<$Res>  {
$OnboardingStatusCopyWith(OnboardingStatus _, $Res Function(OnboardingStatus) __);
}


/// Adds pattern-matching-related methods to [OnboardingStatus].
extension OnboardingStatusPatterns on OnboardingStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OnboardingPending value)?  pending,TResult Function( OnboardingComplete value)?  complete,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OnboardingPending() when pending != null:
return pending(_that);case OnboardingComplete() when complete != null:
return complete(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OnboardingPending value)  pending,required TResult Function( OnboardingComplete value)  complete,}){
final _that = this;
switch (_that) {
case OnboardingPending():
return pending(_that);case OnboardingComplete():
return complete(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OnboardingPending value)?  pending,TResult? Function( OnboardingComplete value)?  complete,}){
final _that = this;
switch (_that) {
case OnboardingPending() when pending != null:
return pending(_that);case OnboardingComplete() when complete != null:
return complete(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( OnboardingStepId next,  int done,  int total)?  pending,TResult Function()?  complete,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OnboardingPending() when pending != null:
return pending(_that.next,_that.done,_that.total);case OnboardingComplete() when complete != null:
return complete();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( OnboardingStepId next,  int done,  int total)  pending,required TResult Function()  complete,}) {final _that = this;
switch (_that) {
case OnboardingPending():
return pending(_that.next,_that.done,_that.total);case OnboardingComplete():
return complete();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( OnboardingStepId next,  int done,  int total)?  pending,TResult? Function()?  complete,}) {final _that = this;
switch (_that) {
case OnboardingPending() when pending != null:
return pending(_that.next,_that.done,_that.total);case OnboardingComplete() when complete != null:
return complete();case _:
  return null;

}
}

}

/// @nodoc


class OnboardingPending implements OnboardingStatus {
  const OnboardingPending({required this.next, required this.done, required this.total});
  

 final  OnboardingStepId next;
 final  int done;
 final  int total;

/// Create a copy of OnboardingStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingPendingCopyWith<OnboardingPending> get copyWith => _$OnboardingPendingCopyWithImpl<OnboardingPending>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingPending&&(identical(other.next, next) || other.next == next)&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,next,done,total);
}

@override
String toString() {
    return 'OnboardingStatus.pending(next: $next, done: $done, total: $total)';
}


}

/// @nodoc
abstract mixin class $OnboardingPendingCopyWith<$Res> implements $OnboardingStatusCopyWith<$Res> {
  factory $OnboardingPendingCopyWith(OnboardingPending value, $Res Function(OnboardingPending) _then) = _$OnboardingPendingCopyWithImpl;
@useResult
$Res call({
 OnboardingStepId next, int done, int total
});




}
/// @nodoc
class _$OnboardingPendingCopyWithImpl<$Res>
    implements $OnboardingPendingCopyWith<$Res> {
  _$OnboardingPendingCopyWithImpl(this._self, this._then);

  final OnboardingPending _self;
  final $Res Function(OnboardingPending) _then;

/// Create a copy of OnboardingStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? next = null,Object? done = null,Object? total = null,}) {
  return _then(OnboardingPending(
next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as OnboardingStepId,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class OnboardingComplete implements OnboardingStatus {
  const OnboardingComplete();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingComplete);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OnboardingStatus.complete()';
}


}




// dart format on
