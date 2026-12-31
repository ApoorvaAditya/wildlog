// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parks_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParksEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParksEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParksEvent()';
}


}

/// @nodoc
class $ParksEventCopyWith<$Res>  {
$ParksEventCopyWith(ParksEvent _, $Res Function(ParksEvent) __);
}


/// Adds pattern-matching-related methods to [ParksEvent].
extension ParksEventPatterns on ParksEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ParksStarted value)?  started,TResult Function( ParksCountryChosen value)?  countryChosen,TResult Function( ParksStatusChanged value)?  statusChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ParksStarted() when started != null:
return started(_that);case ParksCountryChosen() when countryChosen != null:
return countryChosen(_that);case ParksStatusChanged() when statusChanged != null:
return statusChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ParksStarted value)  started,required TResult Function( ParksCountryChosen value)  countryChosen,required TResult Function( ParksStatusChanged value)  statusChanged,}){
final _that = this;
switch (_that) {
case ParksStarted():
return started(_that);case ParksCountryChosen():
return countryChosen(_that);case ParksStatusChanged():
return statusChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ParksStarted value)?  started,TResult? Function( ParksCountryChosen value)?  countryChosen,TResult? Function( ParksStatusChanged value)?  statusChanged,}){
final _that = this;
switch (_that) {
case ParksStarted() when started != null:
return started(_that);case ParksCountryChosen() when countryChosen != null:
return countryChosen(_that);case ParksStatusChanged() when statusChanged != null:
return statusChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( Country country)?  countryChosen,TResult Function( ParkId parkId,  ParkStatus status)?  statusChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ParksStarted() when started != null:
return started();case ParksCountryChosen() when countryChosen != null:
return countryChosen(_that.country);case ParksStatusChanged() when statusChanged != null:
return statusChanged(_that.parkId,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( Country country)  countryChosen,required TResult Function( ParkId parkId,  ParkStatus status)  statusChanged,}) {final _that = this;
switch (_that) {
case ParksStarted():
return started();case ParksCountryChosen():
return countryChosen(_that.country);case ParksStatusChanged():
return statusChanged(_that.parkId,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( Country country)?  countryChosen,TResult? Function( ParkId parkId,  ParkStatus status)?  statusChanged,}) {final _that = this;
switch (_that) {
case ParksStarted() when started != null:
return started();case ParksCountryChosen() when countryChosen != null:
return countryChosen(_that.country);case ParksStatusChanged() when statusChanged != null:
return statusChanged(_that.parkId,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class ParksStarted implements ParksEvent {
  const ParksStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParksStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParksEvent.started()';
}


}




/// @nodoc


class ParksCountryChosen implements ParksEvent {
  const ParksCountryChosen(this.country);
  

 final  Country country;

/// Create a copy of ParksEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParksCountryChosenCopyWith<ParksCountryChosen> get copyWith => _$ParksCountryChosenCopyWithImpl<ParksCountryChosen>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParksCountryChosen&&(identical(other.country, country) || other.country == country));
}


@override
int get hashCode {
    return Object.hash(runtimeType,country);
}

@override
String toString() {
    return 'ParksEvent.countryChosen(country: $country)';
}


}

/// @nodoc
abstract mixin class $ParksCountryChosenCopyWith<$Res> implements $ParksEventCopyWith<$Res> {
  factory $ParksCountryChosenCopyWith(ParksCountryChosen value, $Res Function(ParksCountryChosen) _then) = _$ParksCountryChosenCopyWithImpl;
@useResult
$Res call({
 Country country
});




}
/// @nodoc
class _$ParksCountryChosenCopyWithImpl<$Res>
    implements $ParksCountryChosenCopyWith<$Res> {
  _$ParksCountryChosenCopyWithImpl(this._self, this._then);

  final ParksCountryChosen _self;
  final $Res Function(ParksCountryChosen) _then;

/// Create a copy of ParksEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? country = null,}) {
  return _then(ParksCountryChosen(
null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as Country,
  ));
}


}

/// @nodoc


class ParksStatusChanged implements ParksEvent {
  const ParksStatusChanged({required this.parkId, required this.status});
  

 final  ParkId parkId;
 final  ParkStatus status;

/// Create a copy of ParksEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParksStatusChangedCopyWith<ParksStatusChanged> get copyWith => _$ParksStatusChangedCopyWithImpl<ParksStatusChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParksStatusChanged&&(identical(other.parkId, parkId) || other.parkId == parkId)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,parkId,status);
}

@override
String toString() {
    return 'ParksEvent.statusChanged(parkId: $parkId, status: $status)';
}


}

/// @nodoc
abstract mixin class $ParksStatusChangedCopyWith<$Res> implements $ParksEventCopyWith<$Res> {
  factory $ParksStatusChangedCopyWith(ParksStatusChanged value, $Res Function(ParksStatusChanged) _then) = _$ParksStatusChangedCopyWithImpl;
@useResult
$Res call({
 ParkId parkId, ParkStatus status
});




}
/// @nodoc
class _$ParksStatusChangedCopyWithImpl<$Res>
    implements $ParksStatusChangedCopyWith<$Res> {
  _$ParksStatusChangedCopyWithImpl(this._self, this._then);

  final ParksStatusChanged _self;
  final $Res Function(ParksStatusChanged) _then;

/// Create a copy of ParksEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? parkId = null,Object? status = null,}) {
  return _then(ParksStatusChanged(
parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ParkStatus,
  ));
}


}

/// @nodoc
mixin _$ParksState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParksState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParksState()';
}


}

/// @nodoc
class $ParksStateCopyWith<$Res>  {
$ParksStateCopyWith(ParksState _, $Res Function(ParksState) __);
}


/// Adds pattern-matching-related methods to [ParksState].
extension ParksStatePatterns on ParksState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ParksInitial value)?  initial,TResult Function( ParksLoading value)?  loading,TResult Function( ParksLoaded value)?  loaded,TResult Function( ParksError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ParksInitial() when initial != null:
return initial(_that);case ParksLoading() when loading != null:
return loading(_that);case ParksLoaded() when loaded != null:
return loaded(_that);case ParksError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ParksInitial value)  initial,required TResult Function( ParksLoading value)  loading,required TResult Function( ParksLoaded value)  loaded,required TResult Function( ParksError value)  error,}){
final _that = this;
switch (_that) {
case ParksInitial():
return initial(_that);case ParksLoading():
return loading(_that);case ParksLoaded():
return loaded(_that);case ParksError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ParksInitial value)?  initial,TResult? Function( ParksLoading value)?  loading,TResult? Function( ParksLoaded value)?  loaded,TResult? Function( ParksError value)?  error,}){
final _that = this;
switch (_that) {
case ParksInitial() when initial != null:
return initial(_that);case ParksLoading() when loading != null:
return loading(_that);case ParksLoaded() when loaded != null:
return loaded(_that);case ParksError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( NonEmptyList<Country> countries,  ParkOverview overview,  Option<ParkFailure> saveFailure)?  loaded,TResult Function( ParkFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ParksInitial() when initial != null:
return initial();case ParksLoading() when loading != null:
return loading();case ParksLoaded() when loaded != null:
return loaded(_that.countries,_that.overview,_that.saveFailure);case ParksError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( NonEmptyList<Country> countries,  ParkOverview overview,  Option<ParkFailure> saveFailure)  loaded,required TResult Function( ParkFailure failure)  error,}) {final _that = this;
switch (_that) {
case ParksInitial():
return initial();case ParksLoading():
return loading();case ParksLoaded():
return loaded(_that.countries,_that.overview,_that.saveFailure);case ParksError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( NonEmptyList<Country> countries,  ParkOverview overview,  Option<ParkFailure> saveFailure)?  loaded,TResult? Function( ParkFailure failure)?  error,}) {final _that = this;
switch (_that) {
case ParksInitial() when initial != null:
return initial();case ParksLoading() when loading != null:
return loading();case ParksLoaded() when loaded != null:
return loaded(_that.countries,_that.overview,_that.saveFailure);case ParksError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class ParksInitial implements ParksState {
  const ParksInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParksInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParksState.initial()';
}


}




/// @nodoc


class ParksLoading implements ParksState {
  const ParksLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParksLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParksState.loading()';
}


}




/// @nodoc


class ParksLoaded implements ParksState {
  const ParksLoaded({required this.countries, required this.overview, this.saveFailure = const None()});
  

 final  NonEmptyList<Country> countries;
 final  ParkOverview overview;
@JsonKey() final  Option<ParkFailure> saveFailure;

/// Create a copy of ParksState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParksLoadedCopyWith<ParksLoaded> get copyWith => _$ParksLoadedCopyWithImpl<ParksLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParksLoaded&&(identical(other.countries, countries) || other.countries == countries)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.saveFailure, saveFailure) || other.saveFailure == saveFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,countries,overview,saveFailure);
}

@override
String toString() {
    return 'ParksState.loaded(countries: $countries, overview: $overview, saveFailure: $saveFailure)';
}


}

/// @nodoc
abstract mixin class $ParksLoadedCopyWith<$Res> implements $ParksStateCopyWith<$Res> {
  factory $ParksLoadedCopyWith(ParksLoaded value, $Res Function(ParksLoaded) _then) = _$ParksLoadedCopyWithImpl;
@useResult
$Res call({
 NonEmptyList<Country> countries, ParkOverview overview, Option<ParkFailure> saveFailure
});


$ParkOverviewCopyWith<$Res> get overview;

}
/// @nodoc
class _$ParksLoadedCopyWithImpl<$Res>
    implements $ParksLoadedCopyWith<$Res> {
  _$ParksLoadedCopyWithImpl(this._self, this._then);

  final ParksLoaded _self;
  final $Res Function(ParksLoaded) _then;

/// Create a copy of ParksState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? countries = null,Object? overview = null,Object? saveFailure = null,}) {
  return _then(ParksLoaded(
countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Country>,overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as ParkOverview,saveFailure: null == saveFailure ? _self.saveFailure : saveFailure // ignore: cast_nullable_to_non_nullable
as Option<ParkFailure>,
  ));
}

/// Create a copy of ParksState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkOverviewCopyWith<$Res> get overview {
  
  return $ParkOverviewCopyWith<$Res>(_self.overview, (value) {
    return _then(_self.copyWith(overview: value));
  });
}
}

/// @nodoc


class ParksError implements ParksState {
  const ParksError(this.failure);
  

 final  ParkFailure failure;

/// Create a copy of ParksState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParksErrorCopyWith<ParksError> get copyWith => _$ParksErrorCopyWithImpl<ParksError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParksError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ParksState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ParksErrorCopyWith<$Res> implements $ParksStateCopyWith<$Res> {
  factory $ParksErrorCopyWith(ParksError value, $Res Function(ParksError) _then) = _$ParksErrorCopyWithImpl;
@useResult
$Res call({
 ParkFailure failure
});


$ParkFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ParksErrorCopyWithImpl<$Res>
    implements $ParksErrorCopyWith<$Res> {
  _$ParksErrorCopyWithImpl(this._self, this._then);

  final ParksError _self;
  final $Res Function(ParksError) _then;

/// Create a copy of ParksState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ParksError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as ParkFailure,
  ));
}

/// Create a copy of ParksState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkFailureCopyWith<$Res> get failure {
  
  return $ParkFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
