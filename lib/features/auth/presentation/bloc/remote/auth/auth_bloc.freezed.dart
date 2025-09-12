// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AuthEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) then) =
      _$AuthEventCopyWithImpl<$Res, AuthEvent>;
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res, $Val extends AuthEvent>
    implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'AuthEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements AuthEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$SignUpImplCopyWith<$Res> {
  factory _$$SignUpImplCopyWith(
          _$SignUpImpl value, $Res Function(_$SignUpImpl) then) =
      __$$SignUpImplCopyWithImpl<$Res>;
  @useResult
  $Res call({SignUpDto signUpDto});
}

/// @nodoc
class __$$SignUpImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SignUpImpl>
    implements _$$SignUpImplCopyWith<$Res> {
  __$$SignUpImplCopyWithImpl(
      _$SignUpImpl _value, $Res Function(_$SignUpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? signUpDto = null,
  }) {
    return _then(_$SignUpImpl(
      null == signUpDto
          ? _value.signUpDto
          : signUpDto // ignore: cast_nullable_to_non_nullable
              as SignUpDto,
    ));
  }
}

/// @nodoc

class _$SignUpImpl implements _SignUp {
  const _$SignUpImpl(this.signUpDto);

  @override
  final SignUpDto signUpDto;

  @override
  String toString() {
    return 'AuthEvent.signUp(signUpDto: $signUpDto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignUpImpl &&
            (identical(other.signUpDto, signUpDto) ||
                other.signUpDto == signUpDto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, signUpDto);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignUpImplCopyWith<_$SignUpImpl> get copyWith =>
      __$$SignUpImplCopyWithImpl<_$SignUpImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return signUp(signUpDto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return signUp?.call(signUpDto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (signUp != null) {
      return signUp(signUpDto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return signUp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return signUp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (signUp != null) {
      return signUp(this);
    }
    return orElse();
  }
}

abstract class _SignUp implements AuthEvent {
  const factory _SignUp(final SignUpDto signUpDto) = _$SignUpImpl;

  SignUpDto get signUpDto;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignUpImplCopyWith<_$SignUpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SignInImplCopyWith<$Res> {
  factory _$$SignInImplCopyWith(
          _$SignInImpl value, $Res Function(_$SignInImpl) then) =
      __$$SignInImplCopyWithImpl<$Res>;
  @useResult
  $Res call({SignInDto signInDto});
}

/// @nodoc
class __$$SignInImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SignInImpl>
    implements _$$SignInImplCopyWith<$Res> {
  __$$SignInImplCopyWithImpl(
      _$SignInImpl _value, $Res Function(_$SignInImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? signInDto = null,
  }) {
    return _then(_$SignInImpl(
      null == signInDto
          ? _value.signInDto
          : signInDto // ignore: cast_nullable_to_non_nullable
              as SignInDto,
    ));
  }
}

/// @nodoc

class _$SignInImpl implements _SignIn {
  const _$SignInImpl(this.signInDto);

  @override
  final SignInDto signInDto;

  @override
  String toString() {
    return 'AuthEvent.signIn(signInDto: $signInDto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignInImpl &&
            (identical(other.signInDto, signInDto) ||
                other.signInDto == signInDto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, signInDto);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignInImplCopyWith<_$SignInImpl> get copyWith =>
      __$$SignInImplCopyWithImpl<_$SignInImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return signIn(signInDto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return signIn?.call(signInDto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn(signInDto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return signIn(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return signIn?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn(this);
    }
    return orElse();
  }
}

abstract class _SignIn implements AuthEvent {
  const factory _SignIn(final SignInDto signInDto) = _$SignInImpl;

  SignInDto get signInDto;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignInImplCopyWith<_$SignInImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefreshTokenImplCopyWith<$Res> {
  factory _$$RefreshTokenImplCopyWith(
          _$RefreshTokenImpl value, $Res Function(_$RefreshTokenImpl) then) =
      __$$RefreshTokenImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String refreshToken});
}

/// @nodoc
class __$$RefreshTokenImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$RefreshTokenImpl>
    implements _$$RefreshTokenImplCopyWith<$Res> {
  __$$RefreshTokenImplCopyWithImpl(
      _$RefreshTokenImpl _value, $Res Function(_$RefreshTokenImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? refreshToken = null,
  }) {
    return _then(_$RefreshTokenImpl(
      null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$RefreshTokenImpl implements _RefreshToken {
  const _$RefreshTokenImpl(this.refreshToken);

  @override
  final String refreshToken;

  @override
  String toString() {
    return 'AuthEvent.refreshToken(refreshToken: $refreshToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefreshTokenImpl &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken));
  }

  @override
  int get hashCode => Object.hash(runtimeType, refreshToken);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RefreshTokenImplCopyWith<_$RefreshTokenImpl> get copyWith =>
      __$$RefreshTokenImplCopyWithImpl<_$RefreshTokenImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return refreshToken(this.refreshToken);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return refreshToken?.call(this.refreshToken);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (refreshToken != null) {
      return refreshToken(this.refreshToken);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return refreshToken(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return refreshToken?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (refreshToken != null) {
      return refreshToken(this);
    }
    return orElse();
  }
}

abstract class _RefreshToken implements AuthEvent {
  const factory _RefreshToken(final String refreshToken) = _$RefreshTokenImpl;

  String get refreshToken;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RefreshTokenImplCopyWith<_$RefreshTokenImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LogoutImplCopyWith<$Res> {
  factory _$$LogoutImplCopyWith(
          _$LogoutImpl value, $Res Function(_$LogoutImpl) then) =
      __$$LogoutImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LogoutImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$LogoutImpl>
    implements _$$LogoutImplCopyWith<$Res> {
  __$$LogoutImplCopyWithImpl(
      _$LogoutImpl _value, $Res Function(_$LogoutImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LogoutImpl implements _Logout {
  const _$LogoutImpl();

  @override
  String toString() {
    return 'AuthEvent.logout()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LogoutImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return logout();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return logout?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (logout != null) {
      return logout();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return logout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return logout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (logout != null) {
      return logout(this);
    }
    return orElse();
  }
}

abstract class _Logout implements AuthEvent {
  const factory _Logout() = _$LogoutImpl;
}

/// @nodoc
abstract class _$$VerifyOtpImplCopyWith<$Res> {
  factory _$$VerifyOtpImplCopyWith(
          _$VerifyOtpImpl value, $Res Function(_$VerifyOtpImpl) then) =
      __$$VerifyOtpImplCopyWithImpl<$Res>;
  @useResult
  $Res call({VerifyOtpDto verifyOtpDto});
}

/// @nodoc
class __$$VerifyOtpImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$VerifyOtpImpl>
    implements _$$VerifyOtpImplCopyWith<$Res> {
  __$$VerifyOtpImplCopyWithImpl(
      _$VerifyOtpImpl _value, $Res Function(_$VerifyOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? verifyOtpDto = null,
  }) {
    return _then(_$VerifyOtpImpl(
      null == verifyOtpDto
          ? _value.verifyOtpDto
          : verifyOtpDto // ignore: cast_nullable_to_non_nullable
              as VerifyOtpDto,
    ));
  }
}

/// @nodoc

class _$VerifyOtpImpl implements _VerifyOtp {
  const _$VerifyOtpImpl(this.verifyOtpDto);

  @override
  final VerifyOtpDto verifyOtpDto;

  @override
  String toString() {
    return 'AuthEvent.verifyOtp(verifyOtpDto: $verifyOtpDto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOtpImpl &&
            (identical(other.verifyOtpDto, verifyOtpDto) ||
                other.verifyOtpDto == verifyOtpDto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, verifyOtpDto);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOtpImplCopyWith<_$VerifyOtpImpl> get copyWith =>
      __$$VerifyOtpImplCopyWithImpl<_$VerifyOtpImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return verifyOtp(verifyOtpDto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return verifyOtp?.call(verifyOtpDto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (verifyOtp != null) {
      return verifyOtp(verifyOtpDto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return verifyOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return verifyOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (verifyOtp != null) {
      return verifyOtp(this);
    }
    return orElse();
  }
}

abstract class _VerifyOtp implements AuthEvent {
  const factory _VerifyOtp(final VerifyOtpDto verifyOtpDto) = _$VerifyOtpImpl;

  VerifyOtpDto get verifyOtpDto;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyOtpImplCopyWith<_$VerifyOtpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyChangePhoneOtpImplCopyWith<$Res> {
  factory _$$VerifyChangePhoneOtpImplCopyWith(_$VerifyChangePhoneOtpImpl value,
          $Res Function(_$VerifyChangePhoneOtpImpl) then) =
      __$$VerifyChangePhoneOtpImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ChangePhoneOtpDto dto});
}

/// @nodoc
class __$$VerifyChangePhoneOtpImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$VerifyChangePhoneOtpImpl>
    implements _$$VerifyChangePhoneOtpImplCopyWith<$Res> {
  __$$VerifyChangePhoneOtpImplCopyWithImpl(_$VerifyChangePhoneOtpImpl _value,
      $Res Function(_$VerifyChangePhoneOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dto = null,
  }) {
    return _then(_$VerifyChangePhoneOtpImpl(
      null == dto
          ? _value.dto
          : dto // ignore: cast_nullable_to_non_nullable
              as ChangePhoneOtpDto,
    ));
  }
}

/// @nodoc

class _$VerifyChangePhoneOtpImpl implements _VerifyChangePhoneOtp {
  const _$VerifyChangePhoneOtpImpl(this.dto);

  @override
  final ChangePhoneOtpDto dto;

  @override
  String toString() {
    return 'AuthEvent.verifyChangePhoneOtp(dto: $dto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyChangePhoneOtpImpl &&
            (identical(other.dto, dto) || other.dto == dto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dto);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyChangePhoneOtpImplCopyWith<_$VerifyChangePhoneOtpImpl>
      get copyWith =>
          __$$VerifyChangePhoneOtpImplCopyWithImpl<_$VerifyChangePhoneOtpImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return verifyChangePhoneOtp(dto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return verifyChangePhoneOtp?.call(dto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (verifyChangePhoneOtp != null) {
      return verifyChangePhoneOtp(dto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return verifyChangePhoneOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return verifyChangePhoneOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (verifyChangePhoneOtp != null) {
      return verifyChangePhoneOtp(this);
    }
    return orElse();
  }
}

abstract class _VerifyChangePhoneOtp implements AuthEvent {
  const factory _VerifyChangePhoneOtp(final ChangePhoneOtpDto dto) =
      _$VerifyChangePhoneOtpImpl;

  ChangePhoneOtpDto get dto;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyChangePhoneOtpImplCopyWith<_$VerifyChangePhoneOtpImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyChangePasswordOtpImplCopyWith<$Res> {
  factory _$$VerifyChangePasswordOtpImplCopyWith(
          _$VerifyChangePasswordOtpImpl value,
          $Res Function(_$VerifyChangePasswordOtpImpl) then) =
      __$$VerifyChangePasswordOtpImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ChangePasswordOtpDto dto});
}

/// @nodoc
class __$$VerifyChangePasswordOtpImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$VerifyChangePasswordOtpImpl>
    implements _$$VerifyChangePasswordOtpImplCopyWith<$Res> {
  __$$VerifyChangePasswordOtpImplCopyWithImpl(
      _$VerifyChangePasswordOtpImpl _value,
      $Res Function(_$VerifyChangePasswordOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dto = null,
  }) {
    return _then(_$VerifyChangePasswordOtpImpl(
      null == dto
          ? _value.dto
          : dto // ignore: cast_nullable_to_non_nullable
              as ChangePasswordOtpDto,
    ));
  }
}

/// @nodoc

class _$VerifyChangePasswordOtpImpl implements _VerifyChangePasswordOtp {
  const _$VerifyChangePasswordOtpImpl(this.dto);

  @override
  final ChangePasswordOtpDto dto;

  @override
  String toString() {
    return 'AuthEvent.verifyChangePasswordOtp(dto: $dto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyChangePasswordOtpImpl &&
            (identical(other.dto, dto) || other.dto == dto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dto);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyChangePasswordOtpImplCopyWith<_$VerifyChangePasswordOtpImpl>
      get copyWith => __$$VerifyChangePasswordOtpImplCopyWithImpl<
          _$VerifyChangePasswordOtpImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return verifyChangePasswordOtp(dto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return verifyChangePasswordOtp?.call(dto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (verifyChangePasswordOtp != null) {
      return verifyChangePasswordOtp(dto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return verifyChangePasswordOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return verifyChangePasswordOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (verifyChangePasswordOtp != null) {
      return verifyChangePasswordOtp(this);
    }
    return orElse();
  }
}

abstract class _VerifyChangePasswordOtp implements AuthEvent {
  const factory _VerifyChangePasswordOtp(final ChangePasswordOtpDto dto) =
      _$VerifyChangePasswordOtpImpl;

  ChangePasswordOtpDto get dto;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyChangePasswordOtpImplCopyWith<_$VerifyChangePasswordOtpImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyChangeEmailOtpImplCopyWith<$Res> {
  factory _$$VerifyChangeEmailOtpImplCopyWith(_$VerifyChangeEmailOtpImpl value,
          $Res Function(_$VerifyChangeEmailOtpImpl) then) =
      __$$VerifyChangeEmailOtpImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ChangeEmailOtpDto dto});
}

/// @nodoc
class __$$VerifyChangeEmailOtpImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$VerifyChangeEmailOtpImpl>
    implements _$$VerifyChangeEmailOtpImplCopyWith<$Res> {
  __$$VerifyChangeEmailOtpImplCopyWithImpl(_$VerifyChangeEmailOtpImpl _value,
      $Res Function(_$VerifyChangeEmailOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dto = null,
  }) {
    return _then(_$VerifyChangeEmailOtpImpl(
      null == dto
          ? _value.dto
          : dto // ignore: cast_nullable_to_non_nullable
              as ChangeEmailOtpDto,
    ));
  }
}

/// @nodoc

class _$VerifyChangeEmailOtpImpl implements _VerifyChangeEmailOtp {
  const _$VerifyChangeEmailOtpImpl(this.dto);

  @override
  final ChangeEmailOtpDto dto;

  @override
  String toString() {
    return 'AuthEvent.verifyChangeEmailOtp(dto: $dto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyChangeEmailOtpImpl &&
            (identical(other.dto, dto) || other.dto == dto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dto);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyChangeEmailOtpImplCopyWith<_$VerifyChangeEmailOtpImpl>
      get copyWith =>
          __$$VerifyChangeEmailOtpImplCopyWithImpl<_$VerifyChangeEmailOtpImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return verifyChangeEmailOtp(dto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return verifyChangeEmailOtp?.call(dto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (verifyChangeEmailOtp != null) {
      return verifyChangeEmailOtp(dto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return verifyChangeEmailOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return verifyChangeEmailOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (verifyChangeEmailOtp != null) {
      return verifyChangeEmailOtp(this);
    }
    return orElse();
  }
}

abstract class _VerifyChangeEmailOtp implements AuthEvent {
  const factory _VerifyChangeEmailOtp(final ChangeEmailOtpDto dto) =
      _$VerifyChangeEmailOtpImpl;

  ChangeEmailOtpDto get dto;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyChangeEmailOtpImplCopyWith<_$VerifyChangeEmailOtpImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RequestOtpImplCopyWith<$Res> {
  factory _$$RequestOtpImplCopyWith(
          _$RequestOtpImpl value, $Res Function(_$RequestOtpImpl) then) =
      __$$RequestOtpImplCopyWithImpl<$Res>;
  @useResult
  $Res call({RequestOtpDto requestOtpDto});
}

/// @nodoc
class __$$RequestOtpImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$RequestOtpImpl>
    implements _$$RequestOtpImplCopyWith<$Res> {
  __$$RequestOtpImplCopyWithImpl(
      _$RequestOtpImpl _value, $Res Function(_$RequestOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestOtpDto = null,
  }) {
    return _then(_$RequestOtpImpl(
      null == requestOtpDto
          ? _value.requestOtpDto
          : requestOtpDto // ignore: cast_nullable_to_non_nullable
              as RequestOtpDto,
    ));
  }
}

/// @nodoc

class _$RequestOtpImpl implements _RequestOtp {
  const _$RequestOtpImpl(this.requestOtpDto);

  @override
  final RequestOtpDto requestOtpDto;

  @override
  String toString() {
    return 'AuthEvent.requestOtp(requestOtpDto: $requestOtpDto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestOtpImpl &&
            (identical(other.requestOtpDto, requestOtpDto) ||
                other.requestOtpDto == requestOtpDto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, requestOtpDto);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RequestOtpImplCopyWith<_$RequestOtpImpl> get copyWith =>
      __$$RequestOtpImplCopyWithImpl<_$RequestOtpImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return requestOtp(requestOtpDto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return requestOtp?.call(requestOtpDto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (requestOtp != null) {
      return requestOtp(requestOtpDto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return requestOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return requestOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (requestOtp != null) {
      return requestOtp(this);
    }
    return orElse();
  }
}

abstract class _RequestOtp implements AuthEvent {
  const factory _RequestOtp(final RequestOtpDto requestOtpDto) =
      _$RequestOtpImpl;

  RequestOtpDto get requestOtpDto;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RequestOtpImplCopyWith<_$RequestOtpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SetUserImplCopyWith<$Res> {
  factory _$$SetUserImplCopyWith(
          _$SetUserImpl value, $Res Function(_$SetUserImpl) then) =
      __$$SetUserImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserEntity user});

  $UserEntityCopyWith<$Res> get user;
}

/// @nodoc
class __$$SetUserImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SetUserImpl>
    implements _$$SetUserImplCopyWith<$Res> {
  __$$SetUserImplCopyWithImpl(
      _$SetUserImpl _value, $Res Function(_$SetUserImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$SetUserImpl(
      null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserEntity,
    ));
  }

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEntityCopyWith<$Res> get user {
    return $UserEntityCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$SetUserImpl implements _SetUser {
  const _$SetUserImpl(this.user);

  @override
  final UserEntity user;

  @override
  String toString() {
    return 'AuthEvent.setUser(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetUserImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetUserImplCopyWith<_$SetUserImpl> get copyWith =>
      __$$SetUserImplCopyWithImpl<_$SetUserImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(SignUpDto signUpDto) signUp,
    required TResult Function(SignInDto signInDto) signIn,
    required TResult Function(String refreshToken) refreshToken,
    required TResult Function() logout,
    required TResult Function(VerifyOtpDto verifyOtpDto) verifyOtp,
    required TResult Function(ChangePhoneOtpDto dto) verifyChangePhoneOtp,
    required TResult Function(ChangePasswordOtpDto dto) verifyChangePasswordOtp,
    required TResult Function(ChangeEmailOtpDto dto) verifyChangeEmailOtp,
    required TResult Function(RequestOtpDto requestOtpDto) requestOtp,
    required TResult Function(UserEntity user) setUser,
  }) {
    return setUser(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(SignUpDto signUpDto)? signUp,
    TResult? Function(SignInDto signInDto)? signIn,
    TResult? Function(String refreshToken)? refreshToken,
    TResult? Function()? logout,
    TResult? Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult? Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult? Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult? Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult? Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult? Function(UserEntity user)? setUser,
  }) {
    return setUser?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(SignUpDto signUpDto)? signUp,
    TResult Function(SignInDto signInDto)? signIn,
    TResult Function(String refreshToken)? refreshToken,
    TResult Function()? logout,
    TResult Function(VerifyOtpDto verifyOtpDto)? verifyOtp,
    TResult Function(ChangePhoneOtpDto dto)? verifyChangePhoneOtp,
    TResult Function(ChangePasswordOtpDto dto)? verifyChangePasswordOtp,
    TResult Function(ChangeEmailOtpDto dto)? verifyChangeEmailOtp,
    TResult Function(RequestOtpDto requestOtpDto)? requestOtp,
    TResult Function(UserEntity user)? setUser,
    required TResult orElse(),
  }) {
    if (setUser != null) {
      return setUser(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_RefreshToken value) refreshToken,
    required TResult Function(_Logout value) logout,
    required TResult Function(_VerifyOtp value) verifyOtp,
    required TResult Function(_VerifyChangePhoneOtp value) verifyChangePhoneOtp,
    required TResult Function(_VerifyChangePasswordOtp value)
        verifyChangePasswordOtp,
    required TResult Function(_VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(_RequestOtp value) requestOtp,
    required TResult Function(_SetUser value) setUser,
  }) {
    return setUser(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_RefreshToken value)? refreshToken,
    TResult? Function(_Logout value)? logout,
    TResult? Function(_VerifyOtp value)? verifyOtp,
    TResult? Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult? Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult? Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(_RequestOtp value)? requestOtp,
    TResult? Function(_SetUser value)? setUser,
  }) {
    return setUser?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignIn value)? signIn,
    TResult Function(_RefreshToken value)? refreshToken,
    TResult Function(_Logout value)? logout,
    TResult Function(_VerifyOtp value)? verifyOtp,
    TResult Function(_VerifyChangePhoneOtp value)? verifyChangePhoneOtp,
    TResult Function(_VerifyChangePasswordOtp value)? verifyChangePasswordOtp,
    TResult Function(_VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(_RequestOtp value)? requestOtp,
    TResult Function(_SetUser value)? setUser,
    required TResult orElse(),
  }) {
    if (setUser != null) {
      return setUser(this);
    }
    return orElse();
  }
}

abstract class _SetUser implements AuthEvent {
  const factory _SetUser(final UserEntity user) = _$SetUserImpl;

  UserEntity get user;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetUserImplCopyWith<_$SetUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AuthState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'AuthState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements AuthState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'AuthState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements AuthState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$AuthenticatedImplCopyWith<$Res> {
  factory _$$AuthenticatedImplCopyWith(
          _$AuthenticatedImpl value, $Res Function(_$AuthenticatedImpl) then) =
      __$$AuthenticatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserEntity user});

  $UserEntityCopyWith<$Res> get user;
}

/// @nodoc
class __$$AuthenticatedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthenticatedImpl>
    implements _$$AuthenticatedImplCopyWith<$Res> {
  __$$AuthenticatedImplCopyWithImpl(
      _$AuthenticatedImpl _value, $Res Function(_$AuthenticatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$AuthenticatedImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserEntity,
    ));
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEntityCopyWith<$Res> get user {
    return $UserEntityCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$AuthenticatedImpl implements _Authenticated {
  const _$AuthenticatedImpl({required this.user});

  @override
  final UserEntity user;

  @override
  String toString() {
    return 'AuthState.authenticated(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthenticatedImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthenticatedImplCopyWith<_$AuthenticatedImpl> get copyWith =>
      __$$AuthenticatedImplCopyWithImpl<_$AuthenticatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) {
    return authenticated(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) {
    return authenticated?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) {
    return authenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) {
    return authenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(this);
    }
    return orElse();
  }
}

abstract class _Authenticated implements AuthState {
  const factory _Authenticated({required final UserEntity user}) =
      _$AuthenticatedImpl;

  UserEntity get user;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthenticatedImplCopyWith<_$AuthenticatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EmailVerifiedImplCopyWith<$Res> {
  factory _$$EmailVerifiedImplCopyWith(
          _$EmailVerifiedImpl value, $Res Function(_$EmailVerifiedImpl) then) =
      __$$EmailVerifiedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$EmailVerifiedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$EmailVerifiedImpl>
    implements _$$EmailVerifiedImplCopyWith<$Res> {
  __$$EmailVerifiedImplCopyWithImpl(
      _$EmailVerifiedImpl _value, $Res Function(_$EmailVerifiedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$EmailVerifiedImpl implements _EmailVerified {
  const _$EmailVerifiedImpl();

  @override
  String toString() {
    return 'AuthState.emailVerified()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$EmailVerifiedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) {
    return emailVerified();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) {
    return emailVerified?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (emailVerified != null) {
      return emailVerified();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) {
    return emailVerified(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) {
    return emailVerified?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (emailVerified != null) {
      return emailVerified(this);
    }
    return orElse();
  }
}

abstract class _EmailVerified implements AuthState {
  const factory _EmailVerified() = _$EmailVerifiedImpl;
}

/// @nodoc
abstract class _$$RegisteredImplCopyWith<$Res> {
  factory _$$RegisteredImplCopyWith(
          _$RegisteredImpl value, $Res Function(_$RegisteredImpl) then) =
      __$$RegisteredImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserEntity user});

  $UserEntityCopyWith<$Res> get user;
}

/// @nodoc
class __$$RegisteredImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$RegisteredImpl>
    implements _$$RegisteredImplCopyWith<$Res> {
  __$$RegisteredImplCopyWithImpl(
      _$RegisteredImpl _value, $Res Function(_$RegisteredImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$RegisteredImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserEntity,
    ));
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEntityCopyWith<$Res> get user {
    return $UserEntityCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$RegisteredImpl implements _Registered {
  const _$RegisteredImpl({required this.user});

  @override
  final UserEntity user;

  @override
  String toString() {
    return 'AuthState.registered(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisteredImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RegisteredImplCopyWith<_$RegisteredImpl> get copyWith =>
      __$$RegisteredImplCopyWithImpl<_$RegisteredImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) {
    return registered(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) {
    return registered?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (registered != null) {
      return registered(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) {
    return registered(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) {
    return registered?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (registered != null) {
      return registered(this);
    }
    return orElse();
  }
}

abstract class _Registered implements AuthState {
  const factory _Registered({required final UserEntity user}) =
      _$RegisteredImpl;

  UserEntity get user;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RegisteredImplCopyWith<_$RegisteredImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnverifiedImplCopyWith<$Res> {
  factory _$$UnverifiedImplCopyWith(
          _$UnverifiedImpl value, $Res Function(_$UnverifiedImpl) then) =
      __$$UnverifiedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UnverifiedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$UnverifiedImpl>
    implements _$$UnverifiedImplCopyWith<$Res> {
  __$$UnverifiedImplCopyWithImpl(
      _$UnverifiedImpl _value, $Res Function(_$UnverifiedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UnverifiedImpl implements _Unverified {
  const _$UnverifiedImpl();

  @override
  String toString() {
    return 'AuthState.unverified()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UnverifiedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) {
    return unverified();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) {
    return unverified?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (unverified != null) {
      return unverified();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) {
    return unverified(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) {
    return unverified?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (unverified != null) {
      return unverified(this);
    }
    return orElse();
  }
}

abstract class _Unverified implements AuthState {
  const factory _Unverified() = _$UnverifiedImpl;
}

/// @nodoc
abstract class _$$UnauthenticatedImplCopyWith<$Res> {
  factory _$$UnauthenticatedImplCopyWith(_$UnauthenticatedImpl value,
          $Res Function(_$UnauthenticatedImpl) then) =
      __$$UnauthenticatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UnauthenticatedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$UnauthenticatedImpl>
    implements _$$UnauthenticatedImplCopyWith<$Res> {
  __$$UnauthenticatedImplCopyWithImpl(
      _$UnauthenticatedImpl _value, $Res Function(_$UnauthenticatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UnauthenticatedImpl implements _Unauthenticated {
  const _$UnauthenticatedImpl();

  @override
  String toString() {
    return 'AuthState.unauthenticated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UnauthenticatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) {
    return unauthenticated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) {
    return unauthenticated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) {
    return unauthenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) {
    return unauthenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(this);
    }
    return orElse();
  }
}

abstract class _Unauthenticated implements AuthState {
  const factory _Unauthenticated() = _$UnauthenticatedImpl;
}

/// @nodoc
abstract class _$$TokenRenewedImplCopyWith<$Res> {
  factory _$$TokenRenewedImplCopyWith(
          _$TokenRenewedImpl value, $Res Function(_$TokenRenewedImpl) then) =
      __$$TokenRenewedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TokenRenewedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$TokenRenewedImpl>
    implements _$$TokenRenewedImplCopyWith<$Res> {
  __$$TokenRenewedImplCopyWithImpl(
      _$TokenRenewedImpl _value, $Res Function(_$TokenRenewedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TokenRenewedImpl implements _TokenRenewed {
  const _$TokenRenewedImpl();

  @override
  String toString() {
    return 'AuthState.tokenRenewed()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TokenRenewedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) {
    return tokenRenewed();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) {
    return tokenRenewed?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (tokenRenewed != null) {
      return tokenRenewed();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) {
    return tokenRenewed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) {
    return tokenRenewed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (tokenRenewed != null) {
      return tokenRenewed(this);
    }
    return orElse();
  }
}

abstract class _TokenRenewed implements AuthState {
  const factory _TokenRenewed() = _$TokenRenewedImpl;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String error});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
  }) {
    return _then(_$ErrorImpl(
      null == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(this.error);

  @override
  final String error;

  @override
  String toString() {
    return 'AuthState.error(error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() emailVerified,
    required TResult Function(UserEntity user) registered,
    required TResult Function() unverified,
    required TResult Function() unauthenticated,
    required TResult Function() tokenRenewed,
    required TResult Function(String error) error,
  }) {
    return error(this.error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? emailVerified,
    TResult? Function(UserEntity user)? registered,
    TResult? Function()? unverified,
    TResult? Function()? unauthenticated,
    TResult? Function()? tokenRenewed,
    TResult? Function(String error)? error,
  }) {
    return error?.call(this.error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? emailVerified,
    TResult Function(UserEntity user)? registered,
    TResult Function()? unverified,
    TResult Function()? unauthenticated,
    TResult Function()? tokenRenewed,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this.error);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_EmailVerified value) emailVerified,
    required TResult Function(_Registered value) registered,
    required TResult Function(_Unverified value) unverified,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_TokenRenewed value) tokenRenewed,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_EmailVerified value)? emailVerified,
    TResult? Function(_Registered value)? registered,
    TResult? Function(_Unverified value)? unverified,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_TokenRenewed value)? tokenRenewed,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_EmailVerified value)? emailVerified,
    TResult Function(_Registered value)? registered,
    TResult Function(_Unverified value)? unverified,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_TokenRenewed value)? tokenRenewed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements AuthState {
  const factory _Error(final String error) = _$ErrorImpl;

  String get error;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
