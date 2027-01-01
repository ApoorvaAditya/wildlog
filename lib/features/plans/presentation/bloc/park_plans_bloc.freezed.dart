// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_plans_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkPlansEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlansEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkPlansEvent()';
}


}

/// @nodoc
class $ParkPlansEventCopyWith<$Res>  {
$ParkPlansEventCopyWith(ParkPlansEvent _, $Res Function(ParkPlansEvent) __);
}


/// Adds pattern-matching-related methods to [ParkPlansEvent].
extension ParkPlansEventPatterns on ParkPlansEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ParkPlansStarted value)?  started,TResult Function( ParkPlanChanged value)?  changed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ParkPlansStarted() when started != null:
return started(_that);case ParkPlanChanged() when changed != null:
return changed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ParkPlansStarted value)  started,required TResult Function( ParkPlanChanged value)  changed,}){
final _that = this;
switch (_that) {
case ParkPlansStarted():
return started(_that);case ParkPlanChanged():
return changed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ParkPlansStarted value)?  started,TResult? Function( ParkPlanChanged value)?  changed,}){
final _that = this;
switch (_that) {
case ParkPlansStarted() when started != null:
return started(_that);case ParkPlanChanged() when changed != null:
return changed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( ParkId parkId,  Option<VisitNotes> text)?  changed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ParkPlansStarted() when started != null:
return started();case ParkPlanChanged() when changed != null:
return changed(_that.parkId,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( ParkId parkId,  Option<VisitNotes> text)  changed,}) {final _that = this;
switch (_that) {
case ParkPlansStarted():
return started();case ParkPlanChanged():
return changed(_that.parkId,_that.text);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( ParkId parkId,  Option<VisitNotes> text)?  changed,}) {final _that = this;
switch (_that) {
case ParkPlansStarted() when started != null:
return started();case ParkPlanChanged() when changed != null:
return changed(_that.parkId,_that.text);case _:
  return null;

}
}

}

/// @nodoc


class ParkPlansStarted implements ParkPlansEvent {
  const ParkPlansStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlansStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkPlansEvent.started()';
}


}




/// @nodoc


class ParkPlanChanged implements ParkPlansEvent {
  const ParkPlanChanged({required this.parkId, required this.text});
  

 final  ParkId parkId;
 final  Option<VisitNotes> text;

/// Create a copy of ParkPlansEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkPlanChangedCopyWith<ParkPlanChanged> get copyWith => _$ParkPlanChangedCopyWithImpl<ParkPlanChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlanChanged&&(identical(other.parkId, parkId) || other.parkId == parkId)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,parkId,text);
}

@override
String toString() {
    return 'ParkPlansEvent.changed(parkId: $parkId, text: $text)';
}


}

/// @nodoc
abstract mixin class $ParkPlanChangedCopyWith<$Res> implements $ParkPlansEventCopyWith<$Res> {
  factory $ParkPlanChangedCopyWith(ParkPlanChanged value, $Res Function(ParkPlanChanged) _then) = _$ParkPlanChangedCopyWithImpl;
@useResult
$Res call({
 ParkId parkId, Option<VisitNotes> text
});




}
/// @nodoc
class _$ParkPlanChangedCopyWithImpl<$Res>
    implements $ParkPlanChangedCopyWith<$Res> {
  _$ParkPlanChangedCopyWithImpl(this._self, this._then);

  final ParkPlanChanged _self;
  final $Res Function(ParkPlanChanged) _then;

/// Create a copy of ParkPlansEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? parkId = null,Object? text = null,}) {
  return _then(ParkPlanChanged(
parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as Option<VisitNotes>,
  ));
}


}

/// @nodoc
mixin _$ParkPlansState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlansState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkPlansState()';
}


}

/// @nodoc
class $ParkPlansStateCopyWith<$Res>  {
$ParkPlansStateCopyWith(ParkPlansState _, $Res Function(ParkPlansState) __);
}


/// Adds pattern-matching-related methods to [ParkPlansState].
extension ParkPlansStatePatterns on ParkPlansState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ParkPlansInitial value)?  initial,TResult Function( ParkPlansLoading value)?  loading,TResult Function( ParkPlansLoaded value)?  loaded,TResult Function( ParkPlansError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ParkPlansInitial() when initial != null:
return initial(_that);case ParkPlansLoading() when loading != null:
return loading(_that);case ParkPlansLoaded() when loaded != null:
return loaded(_that);case ParkPlansError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ParkPlansInitial value)  initial,required TResult Function( ParkPlansLoading value)  loading,required TResult Function( ParkPlansLoaded value)  loaded,required TResult Function( ParkPlansError value)  error,}){
final _that = this;
switch (_that) {
case ParkPlansInitial():
return initial(_that);case ParkPlansLoading():
return loading(_that);case ParkPlansLoaded():
return loaded(_that);case ParkPlansError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ParkPlansInitial value)?  initial,TResult? Function( ParkPlansLoading value)?  loading,TResult? Function( ParkPlansLoaded value)?  loaded,TResult? Function( ParkPlansError value)?  error,}){
final _that = this;
switch (_that) {
case ParkPlansInitial() when initial != null:
return initial(_that);case ParkPlansLoading() when loading != null:
return loading(_that);case ParkPlansLoaded() when loaded != null:
return loaded(_that);case ParkPlansError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ParkPlans plans,  Option<PendingPlan> pending,  Option<PlanFailure> saveFailure,  Option<PlanFailure> loadFailure)?  loaded,TResult Function( PlanFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ParkPlansInitial() when initial != null:
return initial();case ParkPlansLoading() when loading != null:
return loading();case ParkPlansLoaded() when loaded != null:
return loaded(_that.plans,_that.pending,_that.saveFailure,_that.loadFailure);case ParkPlansError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ParkPlans plans,  Option<PendingPlan> pending,  Option<PlanFailure> saveFailure,  Option<PlanFailure> loadFailure)  loaded,required TResult Function( PlanFailure failure)  error,}) {final _that = this;
switch (_that) {
case ParkPlansInitial():
return initial();case ParkPlansLoading():
return loading();case ParkPlansLoaded():
return loaded(_that.plans,_that.pending,_that.saveFailure,_that.loadFailure);case ParkPlansError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ParkPlans plans,  Option<PendingPlan> pending,  Option<PlanFailure> saveFailure,  Option<PlanFailure> loadFailure)?  loaded,TResult? Function( PlanFailure failure)?  error,}) {final _that = this;
switch (_that) {
case ParkPlansInitial() when initial != null:
return initial();case ParkPlansLoading() when loading != null:
return loading();case ParkPlansLoaded() when loaded != null:
return loaded(_that.plans,_that.pending,_that.saveFailure,_that.loadFailure);case ParkPlansError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class ParkPlansInitial extends ParkPlansState {
  const ParkPlansInitial(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlansInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkPlansState.initial()';
}


}




/// @nodoc


class ParkPlansLoading extends ParkPlansState {
  const ParkPlansLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlansLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkPlansState.loading()';
}


}




/// @nodoc


class ParkPlansLoaded extends ParkPlansState {
  const ParkPlansLoaded({required this.plans, this.pending = const None(), this.saveFailure = const None(), this.loadFailure = const None()}): super._();
  

 final  ParkPlans plans;
@JsonKey() final  Option<PendingPlan> pending;
@JsonKey() final  Option<PlanFailure> saveFailure;
@JsonKey() final  Option<PlanFailure> loadFailure;

/// Create a copy of ParkPlansState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkPlansLoadedCopyWith<ParkPlansLoaded> get copyWith => _$ParkPlansLoadedCopyWithImpl<ParkPlansLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlansLoaded&&(identical(other.plans, plans) || other.plans == plans)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.saveFailure, saveFailure) || other.saveFailure == saveFailure)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,plans,pending,saveFailure,loadFailure);
}

@override
String toString() {
    return 'ParkPlansState.loaded(plans: $plans, pending: $pending, saveFailure: $saveFailure, loadFailure: $loadFailure)';
}


}

/// @nodoc
abstract mixin class $ParkPlansLoadedCopyWith<$Res> implements $ParkPlansStateCopyWith<$Res> {
  factory $ParkPlansLoadedCopyWith(ParkPlansLoaded value, $Res Function(ParkPlansLoaded) _then) = _$ParkPlansLoadedCopyWithImpl;
@useResult
$Res call({
 ParkPlans plans, Option<PendingPlan> pending, Option<PlanFailure> saveFailure, Option<PlanFailure> loadFailure
});


$ParkPlansCopyWith<$Res> get plans;

}
/// @nodoc
class _$ParkPlansLoadedCopyWithImpl<$Res>
    implements $ParkPlansLoadedCopyWith<$Res> {
  _$ParkPlansLoadedCopyWithImpl(this._self, this._then);

  final ParkPlansLoaded _self;
  final $Res Function(ParkPlansLoaded) _then;

/// Create a copy of ParkPlansState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? plans = null,Object? pending = null,Object? saveFailure = null,Object? loadFailure = null,}) {
  return _then(ParkPlansLoaded(
plans: null == plans ? _self.plans : plans // ignore: cast_nullable_to_non_nullable
as ParkPlans,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Option<PendingPlan>,saveFailure: null == saveFailure ? _self.saveFailure : saveFailure // ignore: cast_nullable_to_non_nullable
as Option<PlanFailure>,loadFailure: null == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Option<PlanFailure>,
  ));
}

/// Create a copy of ParkPlansState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkPlansCopyWith<$Res> get plans {
  
  return $ParkPlansCopyWith<$Res>(_self.plans, (value) {
    return _then(_self.copyWith(plans: value));
  });
}
}

/// @nodoc


class ParkPlansError extends ParkPlansState {
  const ParkPlansError(this.failure): super._();
  

 final  PlanFailure failure;

/// Create a copy of ParkPlansState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkPlansErrorCopyWith<ParkPlansError> get copyWith => _$ParkPlansErrorCopyWithImpl<ParkPlansError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlansError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ParkPlansState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ParkPlansErrorCopyWith<$Res> implements $ParkPlansStateCopyWith<$Res> {
  factory $ParkPlansErrorCopyWith(ParkPlansError value, $Res Function(ParkPlansError) _then) = _$ParkPlansErrorCopyWithImpl;
@useResult
$Res call({
 PlanFailure failure
});


$PlanFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ParkPlansErrorCopyWithImpl<$Res>
    implements $ParkPlansErrorCopyWith<$Res> {
  _$ParkPlansErrorCopyWithImpl(this._self, this._then);

  final ParkPlansError _self;
  final $Res Function(ParkPlansError) _then;

/// Create a copy of ParkPlansState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ParkPlansError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PlanFailure,
  ));
}

/// Create a copy of ParkPlansState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanFailureCopyWith<$Res> get failure {
  
  return $PlanFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
