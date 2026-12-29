// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NetworkFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure()';
}


}

/// @nodoc
class $NetworkFailureCopyWith<$Res>  {
$NetworkFailureCopyWith(NetworkFailure _, $Res Function(NetworkFailure) __);
}


/// Adds pattern-matching-related methods to [NetworkFailure].
extension NetworkFailurePatterns on NetworkFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkNoConnection value)?  noConnection,TResult Function( NetworkTimeout value)?  timeout,TResult Function( NetworkUnauthorized value)?  unauthorized,TResult Function( NetworkForbidden value)?  forbidden,TResult Function( NetworkNotFound value)?  notFound,TResult Function( NetworkClientError value)?  clientError,TResult Function( NetworkServerError value)?  serverError,TResult Function( NetworkBadResponse value)?  badResponse,TResult Function( NetworkCancelled value)?  cancelled,TResult Function( NetworkBadCertificate value)?  badCertificate,TResult Function( NetworkUnexpected value)?  unexpected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkNoConnection() when noConnection != null:
return noConnection(_that);case NetworkTimeout() when timeout != null:
return timeout(_that);case NetworkUnauthorized() when unauthorized != null:
return unauthorized(_that);case NetworkForbidden() when forbidden != null:
return forbidden(_that);case NetworkNotFound() when notFound != null:
return notFound(_that);case NetworkClientError() when clientError != null:
return clientError(_that);case NetworkServerError() when serverError != null:
return serverError(_that);case NetworkBadResponse() when badResponse != null:
return badResponse(_that);case NetworkCancelled() when cancelled != null:
return cancelled(_that);case NetworkBadCertificate() when badCertificate != null:
return badCertificate(_that);case NetworkUnexpected() when unexpected != null:
return unexpected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkNoConnection value)  noConnection,required TResult Function( NetworkTimeout value)  timeout,required TResult Function( NetworkUnauthorized value)  unauthorized,required TResult Function( NetworkForbidden value)  forbidden,required TResult Function( NetworkNotFound value)  notFound,required TResult Function( NetworkClientError value)  clientError,required TResult Function( NetworkServerError value)  serverError,required TResult Function( NetworkBadResponse value)  badResponse,required TResult Function( NetworkCancelled value)  cancelled,required TResult Function( NetworkBadCertificate value)  badCertificate,required TResult Function( NetworkUnexpected value)  unexpected,}){
final _that = this;
switch (_that) {
case NetworkNoConnection():
return noConnection(_that);case NetworkTimeout():
return timeout(_that);case NetworkUnauthorized():
return unauthorized(_that);case NetworkForbidden():
return forbidden(_that);case NetworkNotFound():
return notFound(_that);case NetworkClientError():
return clientError(_that);case NetworkServerError():
return serverError(_that);case NetworkBadResponse():
return badResponse(_that);case NetworkCancelled():
return cancelled(_that);case NetworkBadCertificate():
return badCertificate(_that);case NetworkUnexpected():
return unexpected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkNoConnection value)?  noConnection,TResult? Function( NetworkTimeout value)?  timeout,TResult? Function( NetworkUnauthorized value)?  unauthorized,TResult? Function( NetworkForbidden value)?  forbidden,TResult? Function( NetworkNotFound value)?  notFound,TResult? Function( NetworkClientError value)?  clientError,TResult? Function( NetworkServerError value)?  serverError,TResult? Function( NetworkBadResponse value)?  badResponse,TResult? Function( NetworkCancelled value)?  cancelled,TResult? Function( NetworkBadCertificate value)?  badCertificate,TResult? Function( NetworkUnexpected value)?  unexpected,}){
final _that = this;
switch (_that) {
case NetworkNoConnection() when noConnection != null:
return noConnection(_that);case NetworkTimeout() when timeout != null:
return timeout(_that);case NetworkUnauthorized() when unauthorized != null:
return unauthorized(_that);case NetworkForbidden() when forbidden != null:
return forbidden(_that);case NetworkNotFound() when notFound != null:
return notFound(_that);case NetworkClientError() when clientError != null:
return clientError(_that);case NetworkServerError() when serverError != null:
return serverError(_that);case NetworkBadResponse() when badResponse != null:
return badResponse(_that);case NetworkCancelled() when cancelled != null:
return cancelled(_that);case NetworkBadCertificate() when badCertificate != null:
return badCertificate(_that);case NetworkUnexpected() when unexpected != null:
return unexpected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  noConnection,TResult Function()?  timeout,TResult Function()?  unauthorized,TResult Function()?  forbidden,TResult Function()?  notFound,TResult Function( ClientErrorStatus status)?  clientError,TResult Function( ServerErrorStatus status)?  serverError,TResult Function()?  badResponse,TResult Function()?  cancelled,TResult Function()?  badCertificate,TResult Function()?  unexpected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NetworkNoConnection() when noConnection != null:
return noConnection();case NetworkTimeout() when timeout != null:
return timeout();case NetworkUnauthorized() when unauthorized != null:
return unauthorized();case NetworkForbidden() when forbidden != null:
return forbidden();case NetworkNotFound() when notFound != null:
return notFound();case NetworkClientError() when clientError != null:
return clientError(_that.status);case NetworkServerError() when serverError != null:
return serverError(_that.status);case NetworkBadResponse() when badResponse != null:
return badResponse();case NetworkCancelled() when cancelled != null:
return cancelled();case NetworkBadCertificate() when badCertificate != null:
return badCertificate();case NetworkUnexpected() when unexpected != null:
return unexpected();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  noConnection,required TResult Function()  timeout,required TResult Function()  unauthorized,required TResult Function()  forbidden,required TResult Function()  notFound,required TResult Function( ClientErrorStatus status)  clientError,required TResult Function( ServerErrorStatus status)  serverError,required TResult Function()  badResponse,required TResult Function()  cancelled,required TResult Function()  badCertificate,required TResult Function()  unexpected,}) {final _that = this;
switch (_that) {
case NetworkNoConnection():
return noConnection();case NetworkTimeout():
return timeout();case NetworkUnauthorized():
return unauthorized();case NetworkForbidden():
return forbidden();case NetworkNotFound():
return notFound();case NetworkClientError():
return clientError(_that.status);case NetworkServerError():
return serverError(_that.status);case NetworkBadResponse():
return badResponse();case NetworkCancelled():
return cancelled();case NetworkBadCertificate():
return badCertificate();case NetworkUnexpected():
return unexpected();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  noConnection,TResult? Function()?  timeout,TResult? Function()?  unauthorized,TResult? Function()?  forbidden,TResult? Function()?  notFound,TResult? Function( ClientErrorStatus status)?  clientError,TResult? Function( ServerErrorStatus status)?  serverError,TResult? Function()?  badResponse,TResult? Function()?  cancelled,TResult? Function()?  badCertificate,TResult? Function()?  unexpected,}) {final _that = this;
switch (_that) {
case NetworkNoConnection() when noConnection != null:
return noConnection();case NetworkTimeout() when timeout != null:
return timeout();case NetworkUnauthorized() when unauthorized != null:
return unauthorized();case NetworkForbidden() when forbidden != null:
return forbidden();case NetworkNotFound() when notFound != null:
return notFound();case NetworkClientError() when clientError != null:
return clientError(_that.status);case NetworkServerError() when serverError != null:
return serverError(_that.status);case NetworkBadResponse() when badResponse != null:
return badResponse();case NetworkCancelled() when cancelled != null:
return cancelled();case NetworkBadCertificate() when badCertificate != null:
return badCertificate();case NetworkUnexpected() when unexpected != null:
return unexpected();case _:
  return null;

}
}

}

/// @nodoc


class NetworkNoConnection implements NetworkFailure {
  const NetworkNoConnection();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkNoConnection);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure.noConnection()';
}


}




/// @nodoc


class NetworkTimeout implements NetworkFailure {
  const NetworkTimeout();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkTimeout);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure.timeout()';
}


}




/// @nodoc


class NetworkUnauthorized implements NetworkFailure {
  const NetworkUnauthorized();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkUnauthorized);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure.unauthorized()';
}


}




/// @nodoc


class NetworkForbidden implements NetworkFailure {
  const NetworkForbidden();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkForbidden);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure.forbidden()';
}


}




/// @nodoc


class NetworkNotFound implements NetworkFailure {
  const NetworkNotFound();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure.notFound()';
}


}




/// @nodoc


class NetworkClientError implements NetworkFailure {
  const NetworkClientError(this.status);
  

 final  ClientErrorStatus status;

/// Create a copy of NetworkFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NetworkClientErrorCopyWith<NetworkClientError> get copyWith => _$NetworkClientErrorCopyWithImpl<NetworkClientError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkClientError&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'NetworkFailure.clientError(status: $status)';
}


}

/// @nodoc
abstract mixin class $NetworkClientErrorCopyWith<$Res> implements $NetworkFailureCopyWith<$Res> {
  factory $NetworkClientErrorCopyWith(NetworkClientError value, $Res Function(NetworkClientError) _then) = _$NetworkClientErrorCopyWithImpl;
@useResult
$Res call({
 ClientErrorStatus status
});




}
/// @nodoc
class _$NetworkClientErrorCopyWithImpl<$Res>
    implements $NetworkClientErrorCopyWith<$Res> {
  _$NetworkClientErrorCopyWithImpl(this._self, this._then);

  final NetworkClientError _self;
  final $Res Function(NetworkClientError) _then;

/// Create a copy of NetworkFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(NetworkClientError(
null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ClientErrorStatus,
  ));
}


}

/// @nodoc


class NetworkServerError implements NetworkFailure {
  const NetworkServerError(this.status);
  

 final  ServerErrorStatus status;

/// Create a copy of NetworkFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NetworkServerErrorCopyWith<NetworkServerError> get copyWith => _$NetworkServerErrorCopyWithImpl<NetworkServerError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkServerError&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'NetworkFailure.serverError(status: $status)';
}


}

/// @nodoc
abstract mixin class $NetworkServerErrorCopyWith<$Res> implements $NetworkFailureCopyWith<$Res> {
  factory $NetworkServerErrorCopyWith(NetworkServerError value, $Res Function(NetworkServerError) _then) = _$NetworkServerErrorCopyWithImpl;
@useResult
$Res call({
 ServerErrorStatus status
});




}
/// @nodoc
class _$NetworkServerErrorCopyWithImpl<$Res>
    implements $NetworkServerErrorCopyWith<$Res> {
  _$NetworkServerErrorCopyWithImpl(this._self, this._then);

  final NetworkServerError _self;
  final $Res Function(NetworkServerError) _then;

/// Create a copy of NetworkFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(NetworkServerError(
null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ServerErrorStatus,
  ));
}


}

/// @nodoc


class NetworkBadResponse implements NetworkFailure {
  const NetworkBadResponse();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkBadResponse);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure.badResponse()';
}


}




/// @nodoc


class NetworkCancelled implements NetworkFailure {
  const NetworkCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure.cancelled()';
}


}




/// @nodoc


class NetworkBadCertificate implements NetworkFailure {
  const NetworkBadCertificate();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkBadCertificate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure.badCertificate()';
}


}




/// @nodoc


class NetworkUnexpected implements NetworkFailure {
  const NetworkUnexpected();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkUnexpected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NetworkFailure.unexpected()';
}


}




// dart format on
