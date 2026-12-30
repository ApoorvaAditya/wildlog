// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visits_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitsEvent()';
}


}

/// @nodoc
class $VisitsEventCopyWith<$Res>  {
$VisitsEventCopyWith(VisitsEvent _, $Res Function(VisitsEvent) __);
}


/// Adds pattern-matching-related methods to [VisitsEvent].
extension VisitsEventPatterns on VisitsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VisitsStarted value)?  started,TResult Function( VisitsSaved value)?  saved,TResult Function( VisitsDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VisitsStarted() when started != null:
return started(_that);case VisitsSaved() when saved != null:
return saved(_that);case VisitsDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VisitsStarted value)  started,required TResult Function( VisitsSaved value)  saved,required TResult Function( VisitsDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case VisitsStarted():
return started(_that);case VisitsSaved():
return saved(_that);case VisitsDeleted():
return deleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VisitsStarted value)?  started,TResult? Function( VisitsSaved value)?  saved,TResult? Function( VisitsDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case VisitsStarted() when started != null:
return started(_that);case VisitsSaved() when saved != null:
return saved(_that);case VisitsDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( VisitDraft draft)?  saved,TResult Function( UniqueId id)?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VisitsStarted() when started != null:
return started();case VisitsSaved() when saved != null:
return saved(_that.draft);case VisitsDeleted() when deleted != null:
return deleted(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( VisitDraft draft)  saved,required TResult Function( UniqueId id)  deleted,}) {final _that = this;
switch (_that) {
case VisitsStarted():
return started();case VisitsSaved():
return saved(_that.draft);case VisitsDeleted():
return deleted(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( VisitDraft draft)?  saved,TResult? Function( UniqueId id)?  deleted,}) {final _that = this;
switch (_that) {
case VisitsStarted() when started != null:
return started();case VisitsSaved() when saved != null:
return saved(_that.draft);case VisitsDeleted() when deleted != null:
return deleted(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class VisitsStarted implements VisitsEvent {
  const VisitsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitsEvent.started()';
}


}




/// @nodoc


class VisitsSaved implements VisitsEvent {
  const VisitsSaved(this.draft);
  

 final  VisitDraft draft;

/// Create a copy of VisitsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitsSavedCopyWith<VisitsSaved> get copyWith => _$VisitsSavedCopyWithImpl<VisitsSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsSaved&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft);
}

@override
String toString() {
    return 'VisitsEvent.saved(draft: $draft)';
}


}

/// @nodoc
abstract mixin class $VisitsSavedCopyWith<$Res> implements $VisitsEventCopyWith<$Res> {
  factory $VisitsSavedCopyWith(VisitsSaved value, $Res Function(VisitsSaved) _then) = _$VisitsSavedCopyWithImpl;
@useResult
$Res call({
 VisitDraft draft
});


$VisitDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$VisitsSavedCopyWithImpl<$Res>
    implements $VisitsSavedCopyWith<$Res> {
  _$VisitsSavedCopyWithImpl(this._self, this._then);

  final VisitsSaved _self;
  final $Res Function(VisitsSaved) _then;

/// Create a copy of VisitsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? draft = null,}) {
  return _then(VisitsSaved(
null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as VisitDraft,
  ));
}

/// Create a copy of VisitsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisitDraftCopyWith<$Res> get draft {
  
  return $VisitDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc


class VisitsDeleted implements VisitsEvent {
  const VisitsDeleted(this.id);
  

 final  UniqueId id;

/// Create a copy of VisitsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitsDeletedCopyWith<VisitsDeleted> get copyWith => _$VisitsDeletedCopyWithImpl<VisitsDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'VisitsEvent.deleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $VisitsDeletedCopyWith<$Res> implements $VisitsEventCopyWith<$Res> {
  factory $VisitsDeletedCopyWith(VisitsDeleted value, $Res Function(VisitsDeleted) _then) = _$VisitsDeletedCopyWithImpl;
@useResult
$Res call({
 UniqueId id
});




}
/// @nodoc
class _$VisitsDeletedCopyWithImpl<$Res>
    implements $VisitsDeletedCopyWith<$Res> {
  _$VisitsDeletedCopyWithImpl(this._self, this._then);

  final VisitsDeleted _self;
  final $Res Function(VisitsDeleted) _then;

/// Create a copy of VisitsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(VisitsDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,
  ));
}


}

/// @nodoc
mixin _$VisitsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitsState()';
}


}

/// @nodoc
class $VisitsStateCopyWith<$Res>  {
$VisitsStateCopyWith(VisitsState _, $Res Function(VisitsState) __);
}


/// Adds pattern-matching-related methods to [VisitsState].
extension VisitsStatePatterns on VisitsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VisitsInitial value)?  initial,TResult Function( VisitsLoading value)?  loading,TResult Function( VisitsLoaded value)?  loaded,TResult Function( VisitsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VisitsInitial() when initial != null:
return initial(_that);case VisitsLoading() when loading != null:
return loading(_that);case VisitsLoaded() when loaded != null:
return loaded(_that);case VisitsError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VisitsInitial value)  initial,required TResult Function( VisitsLoading value)  loading,required TResult Function( VisitsLoaded value)  loaded,required TResult Function( VisitsError value)  error,}){
final _that = this;
switch (_that) {
case VisitsInitial():
return initial(_that);case VisitsLoading():
return loading(_that);case VisitsLoaded():
return loaded(_that);case VisitsError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VisitsInitial value)?  initial,TResult? Function( VisitsLoading value)?  loading,TResult? Function( VisitsLoaded value)?  loaded,TResult? Function( VisitsError value)?  error,}){
final _that = this;
switch (_that) {
case VisitsInitial() when initial != null:
return initial(_that);case VisitsLoading() when loading != null:
return loading(_that);case VisitsLoaded() when loaded != null:
return loaded(_that);case VisitsError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Visit> visits,  Option<VisitFailure> failure)?  loaded,TResult Function( VisitFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VisitsInitial() when initial != null:
return initial();case VisitsLoading() when loading != null:
return loading();case VisitsLoaded() when loaded != null:
return loaded(_that.visits,_that.failure);case VisitsError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Visit> visits,  Option<VisitFailure> failure)  loaded,required TResult Function( VisitFailure failure)  error,}) {final _that = this;
switch (_that) {
case VisitsInitial():
return initial();case VisitsLoading():
return loading();case VisitsLoaded():
return loaded(_that.visits,_that.failure);case VisitsError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Visit> visits,  Option<VisitFailure> failure)?  loaded,TResult? Function( VisitFailure failure)?  error,}) {final _that = this;
switch (_that) {
case VisitsInitial() when initial != null:
return initial();case VisitsLoading() when loading != null:
return loading();case VisitsLoaded() when loaded != null:
return loaded(_that.visits,_that.failure);case VisitsError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class VisitsInitial extends VisitsState {
  const VisitsInitial(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitsState.initial()';
}


}




/// @nodoc


class VisitsLoading extends VisitsState {
  const VisitsLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitsState.loading()';
}


}




/// @nodoc


class VisitsLoaded extends VisitsState {
  const VisitsLoaded({required  List<Visit> visits, this.failure = const None()}): _visits = visits,super._();
  

 final  List<Visit> _visits;
 List<Visit> get visits {
  if (_visits is EqualUnmodifiableListView) return _visits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visits);
}

@JsonKey() final  Option<VisitFailure> failure;

/// Create a copy of VisitsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitsLoadedCopyWith<VisitsLoaded> get copyWith => _$VisitsLoadedCopyWithImpl<VisitsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsLoaded&&const DeepCollectionEquality().equals(other.visits, _visits)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_visits),failure);
}

@override
String toString() {
    return 'VisitsState.loaded(visits: $visits, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $VisitsLoadedCopyWith<$Res> implements $VisitsStateCopyWith<$Res> {
  factory $VisitsLoadedCopyWith(VisitsLoaded value, $Res Function(VisitsLoaded) _then) = _$VisitsLoadedCopyWithImpl;
@useResult
$Res call({
 List<Visit> visits, Option<VisitFailure> failure
});




}
/// @nodoc
class _$VisitsLoadedCopyWithImpl<$Res>
    implements $VisitsLoadedCopyWith<$Res> {
  _$VisitsLoadedCopyWithImpl(this._self, this._then);

  final VisitsLoaded _self;
  final $Res Function(VisitsLoaded) _then;

/// Create a copy of VisitsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? visits = null,Object? failure = null,}) {
  return _then(VisitsLoaded(
visits: null == visits ? _self._visits : visits // ignore: cast_nullable_to_non_nullable
as List<Visit>,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<VisitFailure>,
  ));
}


}

/// @nodoc


class VisitsError extends VisitsState {
  const VisitsError(this.failure): super._();
  

 final  VisitFailure failure;

/// Create a copy of VisitsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitsErrorCopyWith<VisitsError> get copyWith => _$VisitsErrorCopyWithImpl<VisitsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'VisitsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $VisitsErrorCopyWith<$Res> implements $VisitsStateCopyWith<$Res> {
  factory $VisitsErrorCopyWith(VisitsError value, $Res Function(VisitsError) _then) = _$VisitsErrorCopyWithImpl;
@useResult
$Res call({
 VisitFailure failure
});


$VisitFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$VisitsErrorCopyWithImpl<$Res>
    implements $VisitsErrorCopyWith<$Res> {
  _$VisitsErrorCopyWithImpl(this._self, this._then);

  final VisitsError _self;
  final $Res Function(VisitsError) _then;

/// Create a copy of VisitsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(VisitsError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as VisitFailure,
  ));
}

/// Create a copy of VisitsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisitFailureCopyWith<$Res> get failure {
  
  return $VisitFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
