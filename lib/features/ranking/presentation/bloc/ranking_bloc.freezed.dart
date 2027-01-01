// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RankingEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RankingEvent()';
}


}

/// @nodoc
class $RankingEventCopyWith<$Res>  {
$RankingEventCopyWith(RankingEvent _, $Res Function(RankingEvent) __);
}


/// Adds pattern-matching-related methods to [RankingEvent].
extension RankingEventPatterns on RankingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RankingStarted value)?  started,TResult Function( RankingChanged value)?  changed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RankingStarted() when started != null:
return started(_that);case RankingChanged() when changed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RankingStarted value)  started,required TResult Function( RankingChanged value)  changed,}){
final _that = this;
switch (_that) {
case RankingStarted():
return started(_that);case RankingChanged():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RankingStarted value)?  started,TResult? Function( RankingChanged value)?  changed,}){
final _that = this;
switch (_that) {
case RankingStarted() when started != null:
return started(_that);case RankingChanged() when changed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( CountryCode country,  RankingChange change)?  changed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RankingStarted() when started != null:
return started();case RankingChanged() when changed != null:
return changed(_that.country,_that.change);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( CountryCode country,  RankingChange change)  changed,}) {final _that = this;
switch (_that) {
case RankingStarted():
return started();case RankingChanged():
return changed(_that.country,_that.change);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( CountryCode country,  RankingChange change)?  changed,}) {final _that = this;
switch (_that) {
case RankingStarted() when started != null:
return started();case RankingChanged() when changed != null:
return changed(_that.country,_that.change);case _:
  return null;

}
}

}

/// @nodoc


class RankingStarted implements RankingEvent {
  const RankingStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RankingEvent.started()';
}


}




/// @nodoc


class RankingChanged implements RankingEvent {
  const RankingChanged({required this.country, required this.change});
  

 final  CountryCode country;
 final  RankingChange change;

/// Create a copy of RankingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingChangedCopyWith<RankingChanged> get copyWith => _$RankingChangedCopyWithImpl<RankingChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingChanged&&(identical(other.country, country) || other.country == country)&&(identical(other.change, change) || other.change == change));
}


@override
int get hashCode {
    return Object.hash(runtimeType,country,change);
}

@override
String toString() {
    return 'RankingEvent.changed(country: $country, change: $change)';
}


}

/// @nodoc
abstract mixin class $RankingChangedCopyWith<$Res> implements $RankingEventCopyWith<$Res> {
  factory $RankingChangedCopyWith(RankingChanged value, $Res Function(RankingChanged) _then) = _$RankingChangedCopyWithImpl;
@useResult
$Res call({
 CountryCode country, RankingChange change
});


$RankingChangeCopyWith<$Res> get change;

}
/// @nodoc
class _$RankingChangedCopyWithImpl<$Res>
    implements $RankingChangedCopyWith<$Res> {
  _$RankingChangedCopyWithImpl(this._self, this._then);

  final RankingChanged _self;
  final $Res Function(RankingChanged) _then;

/// Create a copy of RankingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? country = null,Object? change = null,}) {
  return _then(RankingChanged(
country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as CountryCode,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as RankingChange,
  ));
}

/// Create a copy of RankingEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RankingChangeCopyWith<$Res> get change {
  
  return $RankingChangeCopyWith<$Res>(_self.change, (value) {
    return _then(_self.copyWith(change: value));
  });
}
}

/// @nodoc
mixin _$RankingState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RankingState()';
}


}

/// @nodoc
class $RankingStateCopyWith<$Res>  {
$RankingStateCopyWith(RankingState _, $Res Function(RankingState) __);
}


/// Adds pattern-matching-related methods to [RankingState].
extension RankingStatePatterns on RankingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RankingInitial value)?  initial,TResult Function( RankingLoading value)?  loading,TResult Function( RankingLoaded value)?  loaded,TResult Function( RankingError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RankingInitial() when initial != null:
return initial(_that);case RankingLoading() when loading != null:
return loading(_that);case RankingLoaded() when loaded != null:
return loaded(_that);case RankingError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RankingInitial value)  initial,required TResult Function( RankingLoading value)  loading,required TResult Function( RankingLoaded value)  loaded,required TResult Function( RankingError value)  error,}){
final _that = this;
switch (_that) {
case RankingInitial():
return initial(_that);case RankingLoading():
return loading(_that);case RankingLoaded():
return loaded(_that);case RankingError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RankingInitial value)?  initial,TResult? Function( RankingLoading value)?  loading,TResult? Function( RankingLoaded value)?  loaded,TResult? Function( RankingError value)?  error,}){
final _that = this;
switch (_that) {
case RankingInitial() when initial != null:
return initial(_that);case RankingLoading() when loading != null:
return loading(_that);case RankingLoaded() when loaded != null:
return loaded(_that);case RankingError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ParkRankings rankings,  Option<PendingOrder> pending,  Option<RankingFailure> saveFailure,  Option<RankingFailure> loadFailure)?  loaded,TResult Function( RankingFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RankingInitial() when initial != null:
return initial();case RankingLoading() when loading != null:
return loading();case RankingLoaded() when loaded != null:
return loaded(_that.rankings,_that.pending,_that.saveFailure,_that.loadFailure);case RankingError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ParkRankings rankings,  Option<PendingOrder> pending,  Option<RankingFailure> saveFailure,  Option<RankingFailure> loadFailure)  loaded,required TResult Function( RankingFailure failure)  error,}) {final _that = this;
switch (_that) {
case RankingInitial():
return initial();case RankingLoading():
return loading();case RankingLoaded():
return loaded(_that.rankings,_that.pending,_that.saveFailure,_that.loadFailure);case RankingError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ParkRankings rankings,  Option<PendingOrder> pending,  Option<RankingFailure> saveFailure,  Option<RankingFailure> loadFailure)?  loaded,TResult? Function( RankingFailure failure)?  error,}) {final _that = this;
switch (_that) {
case RankingInitial() when initial != null:
return initial();case RankingLoading() when loading != null:
return loading();case RankingLoaded() when loaded != null:
return loaded(_that.rankings,_that.pending,_that.saveFailure,_that.loadFailure);case RankingError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class RankingInitial extends RankingState {
  const RankingInitial(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RankingState.initial()';
}


}




/// @nodoc


class RankingLoading extends RankingState {
  const RankingLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RankingState.loading()';
}


}




/// @nodoc


class RankingLoaded extends RankingState {
  const RankingLoaded({required this.rankings, this.pending = const None(), this.saveFailure = const None(), this.loadFailure = const None()}): super._();
  

 final  ParkRankings rankings;
@JsonKey() final  Option<PendingOrder> pending;
@JsonKey() final  Option<RankingFailure> saveFailure;
@JsonKey() final  Option<RankingFailure> loadFailure;

/// Create a copy of RankingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingLoadedCopyWith<RankingLoaded> get copyWith => _$RankingLoadedCopyWithImpl<RankingLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingLoaded&&(identical(other.rankings, rankings) || other.rankings == rankings)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.saveFailure, saveFailure) || other.saveFailure == saveFailure)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rankings,pending,saveFailure,loadFailure);
}

@override
String toString() {
    return 'RankingState.loaded(rankings: $rankings, pending: $pending, saveFailure: $saveFailure, loadFailure: $loadFailure)';
}


}

/// @nodoc
abstract mixin class $RankingLoadedCopyWith<$Res> implements $RankingStateCopyWith<$Res> {
  factory $RankingLoadedCopyWith(RankingLoaded value, $Res Function(RankingLoaded) _then) = _$RankingLoadedCopyWithImpl;
@useResult
$Res call({
 ParkRankings rankings, Option<PendingOrder> pending, Option<RankingFailure> saveFailure, Option<RankingFailure> loadFailure
});


$ParkRankingsCopyWith<$Res> get rankings;

}
/// @nodoc
class _$RankingLoadedCopyWithImpl<$Res>
    implements $RankingLoadedCopyWith<$Res> {
  _$RankingLoadedCopyWithImpl(this._self, this._then);

  final RankingLoaded _self;
  final $Res Function(RankingLoaded) _then;

/// Create a copy of RankingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rankings = null,Object? pending = null,Object? saveFailure = null,Object? loadFailure = null,}) {
  return _then(RankingLoaded(
rankings: null == rankings ? _self.rankings : rankings // ignore: cast_nullable_to_non_nullable
as ParkRankings,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Option<PendingOrder>,saveFailure: null == saveFailure ? _self.saveFailure : saveFailure // ignore: cast_nullable_to_non_nullable
as Option<RankingFailure>,loadFailure: null == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Option<RankingFailure>,
  ));
}

/// Create a copy of RankingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkRankingsCopyWith<$Res> get rankings {
  
  return $ParkRankingsCopyWith<$Res>(_self.rankings, (value) {
    return _then(_self.copyWith(rankings: value));
  });
}
}

/// @nodoc


class RankingError extends RankingState {
  const RankingError(this.failure): super._();
  

 final  RankingFailure failure;

/// Create a copy of RankingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingErrorCopyWith<RankingError> get copyWith => _$RankingErrorCopyWithImpl<RankingError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'RankingState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $RankingErrorCopyWith<$Res> implements $RankingStateCopyWith<$Res> {
  factory $RankingErrorCopyWith(RankingError value, $Res Function(RankingError) _then) = _$RankingErrorCopyWithImpl;
@useResult
$Res call({
 RankingFailure failure
});


$RankingFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$RankingErrorCopyWithImpl<$Res>
    implements $RankingErrorCopyWith<$Res> {
  _$RankingErrorCopyWithImpl(this._self, this._then);

  final RankingError _self;
  final $Res Function(RankingError) _then;

/// Create a copy of RankingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(RankingError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as RankingFailure,
  ));
}

/// Create a copy of RankingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RankingFailureCopyWith<$Res> get failure {
  
  return $RankingFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
