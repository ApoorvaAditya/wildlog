// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEmail {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as AuthEmail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEmail&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as AuthEmail;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as AuthEmail;
  return 'AuthEmail(value: ${_this.value})';
}


}





/// @nodoc


class _AuthEmail extends AuthEmail {
  const _AuthEmail(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthEmail&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'AuthEmail._internal(value: $value)';
}


}




/// @nodoc
mixin _$AuthPassword {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as AuthPassword;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthPassword&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as AuthPassword;
  return Object.hash(runtimeType,_this.value);
}



}





/// @nodoc


class _AuthPassword extends AuthPassword {
  const _AuthPassword(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthPassword&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}



}




/// @nodoc
mixin _$UserId {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as UserId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserId&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as UserId;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as UserId;
  return 'UserId(value: ${_this.value})';
}


}





/// @nodoc


class _UserId extends UserId {
  const _UserId(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'UserId._internal(value: $value)';
}


}




/// @nodoc
mixin _$AuthUser {

 UserId get id; Option<AuthEmail> get email; bool get emailConfirmed;
/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthUserCopyWith<AuthUser> get copyWith => _$AuthUserCopyWithImpl<AuthUser>(this as AuthUser, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AuthUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.emailConfirmed, _this.emailConfirmed) || other.emailConfirmed == _this.emailConfirmed));
}


@override
int get hashCode {
  final _this = this as AuthUser;
  return Object.hash(runtimeType,_this.id,_this.email,_this.emailConfirmed);
}

@override
String toString() {
  final _this = this as AuthUser;
  return 'AuthUser(id: ${_this.id}, email: ${_this.email}, emailConfirmed: ${_this.emailConfirmed})';
}


}

/// @nodoc
abstract mixin class $AuthUserCopyWith<$Res>  {
  factory $AuthUserCopyWith(AuthUser value, $Res Function(AuthUser) _then) = _$AuthUserCopyWithImpl;
@useResult
$Res call({
 UserId id, Option<AuthEmail> email, bool emailConfirmed
});




}
/// @nodoc
class _$AuthUserCopyWithImpl<$Res>
    implements $AuthUserCopyWith<$Res> {
  _$AuthUserCopyWithImpl(this._self, this._then);

  final AuthUser _self;
  final $Res Function(AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? emailConfirmed = null,}) {
  return _then(AuthUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UserId,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as Option<AuthEmail>,emailConfirmed: null == emailConfirmed ? _self.emailConfirmed : emailConfirmed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthUser].
extension AuthUserPatterns on AuthUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthUser value)  $default,){
final _that = this;
switch (_that) {
case _AuthUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthUser value)?  $default,){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserId id,  Option<AuthEmail> email,  bool emailConfirmed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.id,_that.email,_that.emailConfirmed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserId id,  Option<AuthEmail> email,  bool emailConfirmed)  $default,) {final _that = this;
switch (_that) {
case _AuthUser():
return $default(_that.id,_that.email,_that.emailConfirmed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserId id,  Option<AuthEmail> email,  bool emailConfirmed)?  $default,) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.id,_that.email,_that.emailConfirmed);case _:
  return null;

}
}

}

/// @nodoc


class _AuthUser implements AuthUser {
  const _AuthUser({required this.id, required this.email, required this.emailConfirmed});
  

@override final  UserId id;
@override final  Option<AuthEmail> email;
@override final  bool emailConfirmed;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthUserCopyWith<_AuthUser> get copyWith => __$AuthUserCopyWithImpl<_AuthUser>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthUser&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.emailConfirmed, emailConfirmed) || other.emailConfirmed == emailConfirmed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,email,emailConfirmed);
}

@override
String toString() {
    return 'AuthUser(id: $id, email: $email, emailConfirmed: $emailConfirmed)';
}


}

/// @nodoc
abstract mixin class _$AuthUserCopyWith<$Res> implements $AuthUserCopyWith<$Res> {
  factory _$AuthUserCopyWith(_AuthUser value, $Res Function(_AuthUser) _then) = __$AuthUserCopyWithImpl;
@override @useResult
$Res call({
 UserId id, Option<AuthEmail> email, bool emailConfirmed
});




}
/// @nodoc
class __$AuthUserCopyWithImpl<$Res>
    implements _$AuthUserCopyWith<$Res> {
  __$AuthUserCopyWithImpl(this._self, this._then);

  final _AuthUser _self;
  final $Res Function(_AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? emailConfirmed = null,}) {
  return _then(_AuthUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UserId,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as Option<AuthEmail>,emailConfirmed: null == emailConfirmed ? _self.emailConfirmed : emailConfirmed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$SignUpOutcome {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpOutcome);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SignUpOutcome()';
}


}

/// @nodoc
class $SignUpOutcomeCopyWith<$Res>  {
$SignUpOutcomeCopyWith(SignUpOutcome _, $Res Function(SignUpOutcome) __);
}


/// Adds pattern-matching-related methods to [SignUpOutcome].
extension SignUpOutcomePatterns on SignUpOutcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SignedInAfterSignUp value)?  signedIn,TResult Function( ConfirmationRequired value)?  confirmationRequired,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SignedInAfterSignUp() when signedIn != null:
return signedIn(_that);case ConfirmationRequired() when confirmationRequired != null:
return confirmationRequired(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SignedInAfterSignUp value)  signedIn,required TResult Function( ConfirmationRequired value)  confirmationRequired,}){
final _that = this;
switch (_that) {
case SignedInAfterSignUp():
return signedIn(_that);case ConfirmationRequired():
return confirmationRequired(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SignedInAfterSignUp value)?  signedIn,TResult? Function( ConfirmationRequired value)?  confirmationRequired,}){
final _that = this;
switch (_that) {
case SignedInAfterSignUp() when signedIn != null:
return signedIn(_that);case ConfirmationRequired() when confirmationRequired != null:
return confirmationRequired(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AuthUser user)?  signedIn,TResult Function( AuthEmail email)?  confirmationRequired,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SignedInAfterSignUp() when signedIn != null:
return signedIn(_that.user);case ConfirmationRequired() when confirmationRequired != null:
return confirmationRequired(_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AuthUser user)  signedIn,required TResult Function( AuthEmail email)  confirmationRequired,}) {final _that = this;
switch (_that) {
case SignedInAfterSignUp():
return signedIn(_that.user);case ConfirmationRequired():
return confirmationRequired(_that.email);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AuthUser user)?  signedIn,TResult? Function( AuthEmail email)?  confirmationRequired,}) {final _that = this;
switch (_that) {
case SignedInAfterSignUp() when signedIn != null:
return signedIn(_that.user);case ConfirmationRequired() when confirmationRequired != null:
return confirmationRequired(_that.email);case _:
  return null;

}
}

}

/// @nodoc


class SignedInAfterSignUp implements SignUpOutcome {
  const SignedInAfterSignUp(this.user);
  

 final  AuthUser user;

/// Create a copy of SignUpOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignedInAfterSignUpCopyWith<SignedInAfterSignUp> get copyWith => _$SignedInAfterSignUpCopyWithImpl<SignedInAfterSignUp>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignedInAfterSignUp&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user);
}

@override
String toString() {
    return 'SignUpOutcome.signedIn(user: $user)';
}


}

/// @nodoc
abstract mixin class $SignedInAfterSignUpCopyWith<$Res> implements $SignUpOutcomeCopyWith<$Res> {
  factory $SignedInAfterSignUpCopyWith(SignedInAfterSignUp value, $Res Function(SignedInAfterSignUp) _then) = _$SignedInAfterSignUpCopyWithImpl;
@useResult
$Res call({
 AuthUser user
});


$AuthUserCopyWith<$Res> get user;

}
/// @nodoc
class _$SignedInAfterSignUpCopyWithImpl<$Res>
    implements $SignedInAfterSignUpCopyWith<$Res> {
  _$SignedInAfterSignUpCopyWithImpl(this._self, this._then);

  final SignedInAfterSignUp _self;
  final $Res Function(SignedInAfterSignUp) _then;

/// Create a copy of SignUpOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(SignedInAfterSignUp(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUser,
  ));
}

/// Create a copy of SignUpOutcome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserCopyWith<$Res> get user {
  
  return $AuthUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc


class ConfirmationRequired implements SignUpOutcome {
  const ConfirmationRequired(this.email);
  

 final  AuthEmail email;

/// Create a copy of SignUpOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmationRequiredCopyWith<ConfirmationRequired> get copyWith => _$ConfirmationRequiredCopyWithImpl<ConfirmationRequired>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmationRequired&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'SignUpOutcome.confirmationRequired(email: $email)';
}


}

/// @nodoc
abstract mixin class $ConfirmationRequiredCopyWith<$Res> implements $SignUpOutcomeCopyWith<$Res> {
  factory $ConfirmationRequiredCopyWith(ConfirmationRequired value, $Res Function(ConfirmationRequired) _then) = _$ConfirmationRequiredCopyWithImpl;
@useResult
$Res call({
 AuthEmail email
});




}
/// @nodoc
class _$ConfirmationRequiredCopyWithImpl<$Res>
    implements $ConfirmationRequiredCopyWith<$Res> {
  _$ConfirmationRequiredCopyWithImpl(this._self, this._then);

  final ConfirmationRequired _self;
  final $Res Function(ConfirmationRequired) _then;

/// Create a copy of SignUpOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(ConfirmationRequired(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as AuthEmail,
  ));
}


}

/// @nodoc
mixin _$AuthFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure()';
}


}

/// @nodoc
class $AuthFailureCopyWith<$Res>  {
$AuthFailureCopyWith(AuthFailure _, $Res Function(AuthFailure) __);
}


/// Adds pattern-matching-related methods to [AuthFailure].
extension AuthFailurePatterns on AuthFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AuthInvalidCredentials value)?  invalidCredentials,TResult Function( AuthEmailNotConfirmed value)?  emailNotConfirmed,TResult Function( AuthEmailAlreadyRegistered value)?  emailAlreadyRegistered,TResult Function( AuthWeakPassword value)?  weakPassword,TResult Function( AuthRateLimited value)?  rateLimited,TResult Function( AuthUnavailable value)?  unavailable,TResult Function( AuthNotSignedIn value)?  notSignedIn,TResult Function( AuthCancelled value)?  cancelled,TResult Function( AuthFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AuthInvalidCredentials() when invalidCredentials != null:
return invalidCredentials(_that);case AuthEmailNotConfirmed() when emailNotConfirmed != null:
return emailNotConfirmed(_that);case AuthEmailAlreadyRegistered() when emailAlreadyRegistered != null:
return emailAlreadyRegistered(_that);case AuthWeakPassword() when weakPassword != null:
return weakPassword(_that);case AuthRateLimited() when rateLimited != null:
return rateLimited(_that);case AuthUnavailable() when unavailable != null:
return unavailable(_that);case AuthNotSignedIn() when notSignedIn != null:
return notSignedIn(_that);case AuthCancelled() when cancelled != null:
return cancelled(_that);case AuthFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AuthInvalidCredentials value)  invalidCredentials,required TResult Function( AuthEmailNotConfirmed value)  emailNotConfirmed,required TResult Function( AuthEmailAlreadyRegistered value)  emailAlreadyRegistered,required TResult Function( AuthWeakPassword value)  weakPassword,required TResult Function( AuthRateLimited value)  rateLimited,required TResult Function( AuthUnavailable value)  unavailable,required TResult Function( AuthNotSignedIn value)  notSignedIn,required TResult Function( AuthCancelled value)  cancelled,required TResult Function( AuthFailed value)  failed,}){
final _that = this;
switch (_that) {
case AuthInvalidCredentials():
return invalidCredentials(_that);case AuthEmailNotConfirmed():
return emailNotConfirmed(_that);case AuthEmailAlreadyRegistered():
return emailAlreadyRegistered(_that);case AuthWeakPassword():
return weakPassword(_that);case AuthRateLimited():
return rateLimited(_that);case AuthUnavailable():
return unavailable(_that);case AuthNotSignedIn():
return notSignedIn(_that);case AuthCancelled():
return cancelled(_that);case AuthFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AuthInvalidCredentials value)?  invalidCredentials,TResult? Function( AuthEmailNotConfirmed value)?  emailNotConfirmed,TResult? Function( AuthEmailAlreadyRegistered value)?  emailAlreadyRegistered,TResult? Function( AuthWeakPassword value)?  weakPassword,TResult? Function( AuthRateLimited value)?  rateLimited,TResult? Function( AuthUnavailable value)?  unavailable,TResult? Function( AuthNotSignedIn value)?  notSignedIn,TResult? Function( AuthCancelled value)?  cancelled,TResult? Function( AuthFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AuthInvalidCredentials() when invalidCredentials != null:
return invalidCredentials(_that);case AuthEmailNotConfirmed() when emailNotConfirmed != null:
return emailNotConfirmed(_that);case AuthEmailAlreadyRegistered() when emailAlreadyRegistered != null:
return emailAlreadyRegistered(_that);case AuthWeakPassword() when weakPassword != null:
return weakPassword(_that);case AuthRateLimited() when rateLimited != null:
return rateLimited(_that);case AuthUnavailable() when unavailable != null:
return unavailable(_that);case AuthNotSignedIn() when notSignedIn != null:
return notSignedIn(_that);case AuthCancelled() when cancelled != null:
return cancelled(_that);case AuthFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  invalidCredentials,TResult Function()?  emailNotConfirmed,TResult Function()?  emailAlreadyRegistered,TResult Function()?  weakPassword,TResult Function()?  rateLimited,TResult Function()?  unavailable,TResult Function()?  notSignedIn,TResult Function()?  cancelled,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AuthInvalidCredentials() when invalidCredentials != null:
return invalidCredentials();case AuthEmailNotConfirmed() when emailNotConfirmed != null:
return emailNotConfirmed();case AuthEmailAlreadyRegistered() when emailAlreadyRegistered != null:
return emailAlreadyRegistered();case AuthWeakPassword() when weakPassword != null:
return weakPassword();case AuthRateLimited() when rateLimited != null:
return rateLimited();case AuthUnavailable() when unavailable != null:
return unavailable();case AuthNotSignedIn() when notSignedIn != null:
return notSignedIn();case AuthCancelled() when cancelled != null:
return cancelled();case AuthFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  invalidCredentials,required TResult Function()  emailNotConfirmed,required TResult Function()  emailAlreadyRegistered,required TResult Function()  weakPassword,required TResult Function()  rateLimited,required TResult Function()  unavailable,required TResult Function()  notSignedIn,required TResult Function()  cancelled,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case AuthInvalidCredentials():
return invalidCredentials();case AuthEmailNotConfirmed():
return emailNotConfirmed();case AuthEmailAlreadyRegistered():
return emailAlreadyRegistered();case AuthWeakPassword():
return weakPassword();case AuthRateLimited():
return rateLimited();case AuthUnavailable():
return unavailable();case AuthNotSignedIn():
return notSignedIn();case AuthCancelled():
return cancelled();case AuthFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  invalidCredentials,TResult? Function()?  emailNotConfirmed,TResult? Function()?  emailAlreadyRegistered,TResult? Function()?  weakPassword,TResult? Function()?  rateLimited,TResult? Function()?  unavailable,TResult? Function()?  notSignedIn,TResult? Function()?  cancelled,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case AuthInvalidCredentials() when invalidCredentials != null:
return invalidCredentials();case AuthEmailNotConfirmed() when emailNotConfirmed != null:
return emailNotConfirmed();case AuthEmailAlreadyRegistered() when emailAlreadyRegistered != null:
return emailAlreadyRegistered();case AuthWeakPassword() when weakPassword != null:
return weakPassword();case AuthRateLimited() when rateLimited != null:
return rateLimited();case AuthUnavailable() when unavailable != null:
return unavailable();case AuthNotSignedIn() when notSignedIn != null:
return notSignedIn();case AuthCancelled() when cancelled != null:
return cancelled();case AuthFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class AuthInvalidCredentials implements AuthFailure {
  const AuthInvalidCredentials();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthInvalidCredentials);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.invalidCredentials()';
}


}




/// @nodoc


class AuthEmailNotConfirmed implements AuthFailure {
  const AuthEmailNotConfirmed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEmailNotConfirmed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.emailNotConfirmed()';
}


}




/// @nodoc


class AuthEmailAlreadyRegistered implements AuthFailure {
  const AuthEmailAlreadyRegistered();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEmailAlreadyRegistered);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.emailAlreadyRegistered()';
}


}




/// @nodoc


class AuthWeakPassword implements AuthFailure {
  const AuthWeakPassword();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthWeakPassword);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.weakPassword()';
}


}




/// @nodoc


class AuthRateLimited implements AuthFailure {
  const AuthRateLimited();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthRateLimited);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.rateLimited()';
}


}




/// @nodoc


class AuthUnavailable implements AuthFailure {
  const AuthUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.unavailable()';
}


}




/// @nodoc


class AuthNotSignedIn implements AuthFailure {
  const AuthNotSignedIn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthNotSignedIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.notSignedIn()';
}


}




/// @nodoc


class AuthCancelled implements AuthFailure {
  const AuthCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.cancelled()';
}


}




/// @nodoc


class AuthFailed implements AuthFailure {
  const AuthFailed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.failed()';
}


}




// dart format on
