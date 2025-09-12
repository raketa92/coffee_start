// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$UserEvent {
  Object get dto => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UpdateProfileDto dto) updateProfile,
    required TResult Function(UpdatePhoneDto dto) updatePhone,
    required TResult Function(UpdatePasswordDto dto) updatePassword,
    required TResult Function(UpdateEmailDto dto) updateEmail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UpdateProfileDto dto)? updateProfile,
    TResult? Function(UpdatePhoneDto dto)? updatePhone,
    TResult? Function(UpdatePasswordDto dto)? updatePassword,
    TResult? Function(UpdateEmailDto dto)? updateEmail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UpdateProfileDto dto)? updateProfile,
    TResult Function(UpdatePhoneDto dto)? updatePhone,
    TResult Function(UpdatePasswordDto dto)? updatePassword,
    TResult Function(UpdateEmailDto dto)? updateEmail,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UpdateProfile value) updateProfile,
    required TResult Function(_UpdatePhone value) updatePhone,
    required TResult Function(_UpdatePassword value) updatePassword,
    required TResult Function(_UpdateEmail value) updateEmail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UpdateProfile value)? updateProfile,
    TResult? Function(_UpdatePhone value)? updatePhone,
    TResult? Function(_UpdatePassword value)? updatePassword,
    TResult? Function(_UpdateEmail value)? updateEmail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UpdateProfile value)? updateProfile,
    TResult Function(_UpdatePhone value)? updatePhone,
    TResult Function(_UpdatePassword value)? updatePassword,
    TResult Function(_UpdateEmail value)? updateEmail,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserEventCopyWith<$Res> {
  factory $UserEventCopyWith(UserEvent value, $Res Function(UserEvent) then) =
      _$UserEventCopyWithImpl<$Res, UserEvent>;
}

/// @nodoc
class _$UserEventCopyWithImpl<$Res, $Val extends UserEvent>
    implements $UserEventCopyWith<$Res> {
  _$UserEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$UpdateProfileImplCopyWith<$Res> {
  factory _$$UpdateProfileImplCopyWith(
          _$UpdateProfileImpl value, $Res Function(_$UpdateProfileImpl) then) =
      __$$UpdateProfileImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UpdateProfileDto dto});
}

/// @nodoc
class __$$UpdateProfileImplCopyWithImpl<$Res>
    extends _$UserEventCopyWithImpl<$Res, _$UpdateProfileImpl>
    implements _$$UpdateProfileImplCopyWith<$Res> {
  __$$UpdateProfileImplCopyWithImpl(
      _$UpdateProfileImpl _value, $Res Function(_$UpdateProfileImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dto = null,
  }) {
    return _then(_$UpdateProfileImpl(
      null == dto
          ? _value.dto
          : dto // ignore: cast_nullable_to_non_nullable
              as UpdateProfileDto,
    ));
  }
}

/// @nodoc

class _$UpdateProfileImpl implements _UpdateProfile {
  const _$UpdateProfileImpl(this.dto);

  @override
  final UpdateProfileDto dto;

  @override
  String toString() {
    return 'UserEvent.updateProfile(dto: $dto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateProfileImpl &&
            (identical(other.dto, dto) || other.dto == dto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dto);

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateProfileImplCopyWith<_$UpdateProfileImpl> get copyWith =>
      __$$UpdateProfileImplCopyWithImpl<_$UpdateProfileImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UpdateProfileDto dto) updateProfile,
    required TResult Function(UpdatePhoneDto dto) updatePhone,
    required TResult Function(UpdatePasswordDto dto) updatePassword,
    required TResult Function(UpdateEmailDto dto) updateEmail,
  }) {
    return updateProfile(dto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UpdateProfileDto dto)? updateProfile,
    TResult? Function(UpdatePhoneDto dto)? updatePhone,
    TResult? Function(UpdatePasswordDto dto)? updatePassword,
    TResult? Function(UpdateEmailDto dto)? updateEmail,
  }) {
    return updateProfile?.call(dto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UpdateProfileDto dto)? updateProfile,
    TResult Function(UpdatePhoneDto dto)? updatePhone,
    TResult Function(UpdatePasswordDto dto)? updatePassword,
    TResult Function(UpdateEmailDto dto)? updateEmail,
    required TResult orElse(),
  }) {
    if (updateProfile != null) {
      return updateProfile(dto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UpdateProfile value) updateProfile,
    required TResult Function(_UpdatePhone value) updatePhone,
    required TResult Function(_UpdatePassword value) updatePassword,
    required TResult Function(_UpdateEmail value) updateEmail,
  }) {
    return updateProfile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UpdateProfile value)? updateProfile,
    TResult? Function(_UpdatePhone value)? updatePhone,
    TResult? Function(_UpdatePassword value)? updatePassword,
    TResult? Function(_UpdateEmail value)? updateEmail,
  }) {
    return updateProfile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UpdateProfile value)? updateProfile,
    TResult Function(_UpdatePhone value)? updatePhone,
    TResult Function(_UpdatePassword value)? updatePassword,
    TResult Function(_UpdateEmail value)? updateEmail,
    required TResult orElse(),
  }) {
    if (updateProfile != null) {
      return updateProfile(this);
    }
    return orElse();
  }
}

abstract class _UpdateProfile implements UserEvent {
  const factory _UpdateProfile(final UpdateProfileDto dto) =
      _$UpdateProfileImpl;

  @override
  UpdateProfileDto get dto;

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateProfileImplCopyWith<_$UpdateProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdatePhoneImplCopyWith<$Res> {
  factory _$$UpdatePhoneImplCopyWith(
          _$UpdatePhoneImpl value, $Res Function(_$UpdatePhoneImpl) then) =
      __$$UpdatePhoneImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UpdatePhoneDto dto});
}

/// @nodoc
class __$$UpdatePhoneImplCopyWithImpl<$Res>
    extends _$UserEventCopyWithImpl<$Res, _$UpdatePhoneImpl>
    implements _$$UpdatePhoneImplCopyWith<$Res> {
  __$$UpdatePhoneImplCopyWithImpl(
      _$UpdatePhoneImpl _value, $Res Function(_$UpdatePhoneImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dto = null,
  }) {
    return _then(_$UpdatePhoneImpl(
      null == dto
          ? _value.dto
          : dto // ignore: cast_nullable_to_non_nullable
              as UpdatePhoneDto,
    ));
  }
}

/// @nodoc

class _$UpdatePhoneImpl implements _UpdatePhone {
  const _$UpdatePhoneImpl(this.dto);

  @override
  final UpdatePhoneDto dto;

  @override
  String toString() {
    return 'UserEvent.updatePhone(dto: $dto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdatePhoneImpl &&
            (identical(other.dto, dto) || other.dto == dto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dto);

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdatePhoneImplCopyWith<_$UpdatePhoneImpl> get copyWith =>
      __$$UpdatePhoneImplCopyWithImpl<_$UpdatePhoneImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UpdateProfileDto dto) updateProfile,
    required TResult Function(UpdatePhoneDto dto) updatePhone,
    required TResult Function(UpdatePasswordDto dto) updatePassword,
    required TResult Function(UpdateEmailDto dto) updateEmail,
  }) {
    return updatePhone(dto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UpdateProfileDto dto)? updateProfile,
    TResult? Function(UpdatePhoneDto dto)? updatePhone,
    TResult? Function(UpdatePasswordDto dto)? updatePassword,
    TResult? Function(UpdateEmailDto dto)? updateEmail,
  }) {
    return updatePhone?.call(dto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UpdateProfileDto dto)? updateProfile,
    TResult Function(UpdatePhoneDto dto)? updatePhone,
    TResult Function(UpdatePasswordDto dto)? updatePassword,
    TResult Function(UpdateEmailDto dto)? updateEmail,
    required TResult orElse(),
  }) {
    if (updatePhone != null) {
      return updatePhone(dto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UpdateProfile value) updateProfile,
    required TResult Function(_UpdatePhone value) updatePhone,
    required TResult Function(_UpdatePassword value) updatePassword,
    required TResult Function(_UpdateEmail value) updateEmail,
  }) {
    return updatePhone(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UpdateProfile value)? updateProfile,
    TResult? Function(_UpdatePhone value)? updatePhone,
    TResult? Function(_UpdatePassword value)? updatePassword,
    TResult? Function(_UpdateEmail value)? updateEmail,
  }) {
    return updatePhone?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UpdateProfile value)? updateProfile,
    TResult Function(_UpdatePhone value)? updatePhone,
    TResult Function(_UpdatePassword value)? updatePassword,
    TResult Function(_UpdateEmail value)? updateEmail,
    required TResult orElse(),
  }) {
    if (updatePhone != null) {
      return updatePhone(this);
    }
    return orElse();
  }
}

abstract class _UpdatePhone implements UserEvent {
  const factory _UpdatePhone(final UpdatePhoneDto dto) = _$UpdatePhoneImpl;

  @override
  UpdatePhoneDto get dto;

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdatePhoneImplCopyWith<_$UpdatePhoneImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdatePasswordImplCopyWith<$Res> {
  factory _$$UpdatePasswordImplCopyWith(_$UpdatePasswordImpl value,
          $Res Function(_$UpdatePasswordImpl) then) =
      __$$UpdatePasswordImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UpdatePasswordDto dto});
}

/// @nodoc
class __$$UpdatePasswordImplCopyWithImpl<$Res>
    extends _$UserEventCopyWithImpl<$Res, _$UpdatePasswordImpl>
    implements _$$UpdatePasswordImplCopyWith<$Res> {
  __$$UpdatePasswordImplCopyWithImpl(
      _$UpdatePasswordImpl _value, $Res Function(_$UpdatePasswordImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dto = null,
  }) {
    return _then(_$UpdatePasswordImpl(
      null == dto
          ? _value.dto
          : dto // ignore: cast_nullable_to_non_nullable
              as UpdatePasswordDto,
    ));
  }
}

/// @nodoc

class _$UpdatePasswordImpl implements _UpdatePassword {
  const _$UpdatePasswordImpl(this.dto);

  @override
  final UpdatePasswordDto dto;

  @override
  String toString() {
    return 'UserEvent.updatePassword(dto: $dto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdatePasswordImpl &&
            (identical(other.dto, dto) || other.dto == dto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dto);

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdatePasswordImplCopyWith<_$UpdatePasswordImpl> get copyWith =>
      __$$UpdatePasswordImplCopyWithImpl<_$UpdatePasswordImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UpdateProfileDto dto) updateProfile,
    required TResult Function(UpdatePhoneDto dto) updatePhone,
    required TResult Function(UpdatePasswordDto dto) updatePassword,
    required TResult Function(UpdateEmailDto dto) updateEmail,
  }) {
    return updatePassword(dto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UpdateProfileDto dto)? updateProfile,
    TResult? Function(UpdatePhoneDto dto)? updatePhone,
    TResult? Function(UpdatePasswordDto dto)? updatePassword,
    TResult? Function(UpdateEmailDto dto)? updateEmail,
  }) {
    return updatePassword?.call(dto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UpdateProfileDto dto)? updateProfile,
    TResult Function(UpdatePhoneDto dto)? updatePhone,
    TResult Function(UpdatePasswordDto dto)? updatePassword,
    TResult Function(UpdateEmailDto dto)? updateEmail,
    required TResult orElse(),
  }) {
    if (updatePassword != null) {
      return updatePassword(dto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UpdateProfile value) updateProfile,
    required TResult Function(_UpdatePhone value) updatePhone,
    required TResult Function(_UpdatePassword value) updatePassword,
    required TResult Function(_UpdateEmail value) updateEmail,
  }) {
    return updatePassword(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UpdateProfile value)? updateProfile,
    TResult? Function(_UpdatePhone value)? updatePhone,
    TResult? Function(_UpdatePassword value)? updatePassword,
    TResult? Function(_UpdateEmail value)? updateEmail,
  }) {
    return updatePassword?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UpdateProfile value)? updateProfile,
    TResult Function(_UpdatePhone value)? updatePhone,
    TResult Function(_UpdatePassword value)? updatePassword,
    TResult Function(_UpdateEmail value)? updateEmail,
    required TResult orElse(),
  }) {
    if (updatePassword != null) {
      return updatePassword(this);
    }
    return orElse();
  }
}

abstract class _UpdatePassword implements UserEvent {
  const factory _UpdatePassword(final UpdatePasswordDto dto) =
      _$UpdatePasswordImpl;

  @override
  UpdatePasswordDto get dto;

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdatePasswordImplCopyWith<_$UpdatePasswordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateEmailImplCopyWith<$Res> {
  factory _$$UpdateEmailImplCopyWith(
          _$UpdateEmailImpl value, $Res Function(_$UpdateEmailImpl) then) =
      __$$UpdateEmailImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UpdateEmailDto dto});
}

/// @nodoc
class __$$UpdateEmailImplCopyWithImpl<$Res>
    extends _$UserEventCopyWithImpl<$Res, _$UpdateEmailImpl>
    implements _$$UpdateEmailImplCopyWith<$Res> {
  __$$UpdateEmailImplCopyWithImpl(
      _$UpdateEmailImpl _value, $Res Function(_$UpdateEmailImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dto = null,
  }) {
    return _then(_$UpdateEmailImpl(
      null == dto
          ? _value.dto
          : dto // ignore: cast_nullable_to_non_nullable
              as UpdateEmailDto,
    ));
  }
}

/// @nodoc

class _$UpdateEmailImpl implements _UpdateEmail {
  const _$UpdateEmailImpl(this.dto);

  @override
  final UpdateEmailDto dto;

  @override
  String toString() {
    return 'UserEvent.updateEmail(dto: $dto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateEmailImpl &&
            (identical(other.dto, dto) || other.dto == dto));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dto);

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateEmailImplCopyWith<_$UpdateEmailImpl> get copyWith =>
      __$$UpdateEmailImplCopyWithImpl<_$UpdateEmailImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UpdateProfileDto dto) updateProfile,
    required TResult Function(UpdatePhoneDto dto) updatePhone,
    required TResult Function(UpdatePasswordDto dto) updatePassword,
    required TResult Function(UpdateEmailDto dto) updateEmail,
  }) {
    return updateEmail(dto);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UpdateProfileDto dto)? updateProfile,
    TResult? Function(UpdatePhoneDto dto)? updatePhone,
    TResult? Function(UpdatePasswordDto dto)? updatePassword,
    TResult? Function(UpdateEmailDto dto)? updateEmail,
  }) {
    return updateEmail?.call(dto);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UpdateProfileDto dto)? updateProfile,
    TResult Function(UpdatePhoneDto dto)? updatePhone,
    TResult Function(UpdatePasswordDto dto)? updatePassword,
    TResult Function(UpdateEmailDto dto)? updateEmail,
    required TResult orElse(),
  }) {
    if (updateEmail != null) {
      return updateEmail(dto);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UpdateProfile value) updateProfile,
    required TResult Function(_UpdatePhone value) updatePhone,
    required TResult Function(_UpdatePassword value) updatePassword,
    required TResult Function(_UpdateEmail value) updateEmail,
  }) {
    return updateEmail(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UpdateProfile value)? updateProfile,
    TResult? Function(_UpdatePhone value)? updatePhone,
    TResult? Function(_UpdatePassword value)? updatePassword,
    TResult? Function(_UpdateEmail value)? updateEmail,
  }) {
    return updateEmail?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UpdateProfile value)? updateProfile,
    TResult Function(_UpdatePhone value)? updatePhone,
    TResult Function(_UpdatePassword value)? updatePassword,
    TResult Function(_UpdateEmail value)? updateEmail,
    required TResult orElse(),
  }) {
    if (updateEmail != null) {
      return updateEmail(this);
    }
    return orElse();
  }
}

abstract class _UpdateEmail implements UserEvent {
  const factory _UpdateEmail(final UpdateEmailDto dto) = _$UpdateEmailImpl;

  @override
  UpdateEmailDto get dto;

  /// Create a copy of UserEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateEmailImplCopyWith<_$UpdateEmailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$UserState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) userLoaded,
    required TResult Function(UserEntity user) profileUpdated,
    required TResult Function() phoneUpdated,
    required TResult Function() passwordUpdated,
    required TResult Function() emailUpdateRequested,
    required TResult Function(String error) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? userLoaded,
    TResult? Function(UserEntity user)? profileUpdated,
    TResult? Function()? phoneUpdated,
    TResult? Function()? passwordUpdated,
    TResult? Function()? emailUpdateRequested,
    TResult? Function(String error)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? userLoaded,
    TResult Function(UserEntity user)? profileUpdated,
    TResult Function()? phoneUpdated,
    TResult Function()? passwordUpdated,
    TResult Function()? emailUpdateRequested,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_UserLoaded value) userLoaded,
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_PhoneUpdated value) phoneUpdated,
    required TResult Function(_PasswordUpdated value) passwordUpdated,
    required TResult Function(_EmailUpdatedRequested value)
        emailUpdateRequested,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_UserLoaded value)? userLoaded,
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_PhoneUpdated value)? phoneUpdated,
    TResult? Function(_PasswordUpdated value)? passwordUpdated,
    TResult? Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_UserLoaded value)? userLoaded,
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_PhoneUpdated value)? phoneUpdated,
    TResult Function(_PasswordUpdated value)? passwordUpdated,
    TResult Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserStateCopyWith<$Res> {
  factory $UserStateCopyWith(UserState value, $Res Function(UserState) then) =
      _$UserStateCopyWithImpl<$Res, UserState>;
}

/// @nodoc
class _$UserStateCopyWithImpl<$Res, $Val extends UserState>
    implements $UserStateCopyWith<$Res> {
  _$UserStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserState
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
    extends _$UserStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'UserState.initial()';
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
    required TResult Function(UserEntity user) userLoaded,
    required TResult Function(UserEntity user) profileUpdated,
    required TResult Function() phoneUpdated,
    required TResult Function() passwordUpdated,
    required TResult Function() emailUpdateRequested,
    required TResult Function(String error) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? userLoaded,
    TResult? Function(UserEntity user)? profileUpdated,
    TResult? Function()? phoneUpdated,
    TResult? Function()? passwordUpdated,
    TResult? Function()? emailUpdateRequested,
    TResult? Function(String error)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? userLoaded,
    TResult Function(UserEntity user)? profileUpdated,
    TResult Function()? phoneUpdated,
    TResult Function()? passwordUpdated,
    TResult Function()? emailUpdateRequested,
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
    required TResult Function(_UserLoaded value) userLoaded,
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_PhoneUpdated value) phoneUpdated,
    required TResult Function(_PasswordUpdated value) passwordUpdated,
    required TResult Function(_EmailUpdatedRequested value)
        emailUpdateRequested,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_UserLoaded value)? userLoaded,
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_PhoneUpdated value)? phoneUpdated,
    TResult? Function(_PasswordUpdated value)? passwordUpdated,
    TResult? Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_UserLoaded value)? userLoaded,
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_PhoneUpdated value)? phoneUpdated,
    TResult Function(_PasswordUpdated value)? passwordUpdated,
    TResult Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements UserState {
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
    extends _$UserStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'UserState.loading()';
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
    required TResult Function(UserEntity user) userLoaded,
    required TResult Function(UserEntity user) profileUpdated,
    required TResult Function() phoneUpdated,
    required TResult Function() passwordUpdated,
    required TResult Function() emailUpdateRequested,
    required TResult Function(String error) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? userLoaded,
    TResult? Function(UserEntity user)? profileUpdated,
    TResult? Function()? phoneUpdated,
    TResult? Function()? passwordUpdated,
    TResult? Function()? emailUpdateRequested,
    TResult? Function(String error)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? userLoaded,
    TResult Function(UserEntity user)? profileUpdated,
    TResult Function()? phoneUpdated,
    TResult Function()? passwordUpdated,
    TResult Function()? emailUpdateRequested,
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
    required TResult Function(_UserLoaded value) userLoaded,
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_PhoneUpdated value) phoneUpdated,
    required TResult Function(_PasswordUpdated value) passwordUpdated,
    required TResult Function(_EmailUpdatedRequested value)
        emailUpdateRequested,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_UserLoaded value)? userLoaded,
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_PhoneUpdated value)? phoneUpdated,
    TResult? Function(_PasswordUpdated value)? passwordUpdated,
    TResult? Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_UserLoaded value)? userLoaded,
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_PhoneUpdated value)? phoneUpdated,
    TResult Function(_PasswordUpdated value)? passwordUpdated,
    TResult Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements UserState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$UserLoadedImplCopyWith<$Res> {
  factory _$$UserLoadedImplCopyWith(
          _$UserLoadedImpl value, $Res Function(_$UserLoadedImpl) then) =
      __$$UserLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserEntity user});

  $UserEntityCopyWith<$Res> get user;
}

/// @nodoc
class __$$UserLoadedImplCopyWithImpl<$Res>
    extends _$UserStateCopyWithImpl<$Res, _$UserLoadedImpl>
    implements _$$UserLoadedImplCopyWith<$Res> {
  __$$UserLoadedImplCopyWithImpl(
      _$UserLoadedImpl _value, $Res Function(_$UserLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$UserLoadedImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserEntity,
    ));
  }

  /// Create a copy of UserState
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

class _$UserLoadedImpl implements _UserLoaded {
  const _$UserLoadedImpl({required this.user});

  @override
  final UserEntity user;

  @override
  String toString() {
    return 'UserState.userLoaded(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserLoadedImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserLoadedImplCopyWith<_$UserLoadedImpl> get copyWith =>
      __$$UserLoadedImplCopyWithImpl<_$UserLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) userLoaded,
    required TResult Function(UserEntity user) profileUpdated,
    required TResult Function() phoneUpdated,
    required TResult Function() passwordUpdated,
    required TResult Function() emailUpdateRequested,
    required TResult Function(String error) error,
  }) {
    return userLoaded(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? userLoaded,
    TResult? Function(UserEntity user)? profileUpdated,
    TResult? Function()? phoneUpdated,
    TResult? Function()? passwordUpdated,
    TResult? Function()? emailUpdateRequested,
    TResult? Function(String error)? error,
  }) {
    return userLoaded?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? userLoaded,
    TResult Function(UserEntity user)? profileUpdated,
    TResult Function()? phoneUpdated,
    TResult Function()? passwordUpdated,
    TResult Function()? emailUpdateRequested,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (userLoaded != null) {
      return userLoaded(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_UserLoaded value) userLoaded,
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_PhoneUpdated value) phoneUpdated,
    required TResult Function(_PasswordUpdated value) passwordUpdated,
    required TResult Function(_EmailUpdatedRequested value)
        emailUpdateRequested,
    required TResult Function(_Error value) error,
  }) {
    return userLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_UserLoaded value)? userLoaded,
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_PhoneUpdated value)? phoneUpdated,
    TResult? Function(_PasswordUpdated value)? passwordUpdated,
    TResult? Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult? Function(_Error value)? error,
  }) {
    return userLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_UserLoaded value)? userLoaded,
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_PhoneUpdated value)? phoneUpdated,
    TResult Function(_PasswordUpdated value)? passwordUpdated,
    TResult Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (userLoaded != null) {
      return userLoaded(this);
    }
    return orElse();
  }
}

abstract class _UserLoaded implements UserState {
  const factory _UserLoaded({required final UserEntity user}) =
      _$UserLoadedImpl;

  UserEntity get user;

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserLoadedImplCopyWith<_$UserLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ProfileUpdatedImplCopyWith<$Res> {
  factory _$$ProfileUpdatedImplCopyWith(_$ProfileUpdatedImpl value,
          $Res Function(_$ProfileUpdatedImpl) then) =
      __$$ProfileUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserEntity user});

  $UserEntityCopyWith<$Res> get user;
}

/// @nodoc
class __$$ProfileUpdatedImplCopyWithImpl<$Res>
    extends _$UserStateCopyWithImpl<$Res, _$ProfileUpdatedImpl>
    implements _$$ProfileUpdatedImplCopyWith<$Res> {
  __$$ProfileUpdatedImplCopyWithImpl(
      _$ProfileUpdatedImpl _value, $Res Function(_$ProfileUpdatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$ProfileUpdatedImpl(
      null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserEntity,
    ));
  }

  /// Create a copy of UserState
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

class _$ProfileUpdatedImpl implements _ProfileUpdated {
  const _$ProfileUpdatedImpl(this.user);

  @override
  final UserEntity user;

  @override
  String toString() {
    return 'UserState.profileUpdated(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileUpdatedImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileUpdatedImplCopyWith<_$ProfileUpdatedImpl> get copyWith =>
      __$$ProfileUpdatedImplCopyWithImpl<_$ProfileUpdatedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) userLoaded,
    required TResult Function(UserEntity user) profileUpdated,
    required TResult Function() phoneUpdated,
    required TResult Function() passwordUpdated,
    required TResult Function() emailUpdateRequested,
    required TResult Function(String error) error,
  }) {
    return profileUpdated(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? userLoaded,
    TResult? Function(UserEntity user)? profileUpdated,
    TResult? Function()? phoneUpdated,
    TResult? Function()? passwordUpdated,
    TResult? Function()? emailUpdateRequested,
    TResult? Function(String error)? error,
  }) {
    return profileUpdated?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? userLoaded,
    TResult Function(UserEntity user)? profileUpdated,
    TResult Function()? phoneUpdated,
    TResult Function()? passwordUpdated,
    TResult Function()? emailUpdateRequested,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (profileUpdated != null) {
      return profileUpdated(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_UserLoaded value) userLoaded,
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_PhoneUpdated value) phoneUpdated,
    required TResult Function(_PasswordUpdated value) passwordUpdated,
    required TResult Function(_EmailUpdatedRequested value)
        emailUpdateRequested,
    required TResult Function(_Error value) error,
  }) {
    return profileUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_UserLoaded value)? userLoaded,
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_PhoneUpdated value)? phoneUpdated,
    TResult? Function(_PasswordUpdated value)? passwordUpdated,
    TResult? Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult? Function(_Error value)? error,
  }) {
    return profileUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_UserLoaded value)? userLoaded,
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_PhoneUpdated value)? phoneUpdated,
    TResult Function(_PasswordUpdated value)? passwordUpdated,
    TResult Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (profileUpdated != null) {
      return profileUpdated(this);
    }
    return orElse();
  }
}

abstract class _ProfileUpdated implements UserState {
  const factory _ProfileUpdated(final UserEntity user) = _$ProfileUpdatedImpl;

  UserEntity get user;

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProfileUpdatedImplCopyWith<_$ProfileUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PhoneUpdatedImplCopyWith<$Res> {
  factory _$$PhoneUpdatedImplCopyWith(
          _$PhoneUpdatedImpl value, $Res Function(_$PhoneUpdatedImpl) then) =
      __$$PhoneUpdatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PhoneUpdatedImplCopyWithImpl<$Res>
    extends _$UserStateCopyWithImpl<$Res, _$PhoneUpdatedImpl>
    implements _$$PhoneUpdatedImplCopyWith<$Res> {
  __$$PhoneUpdatedImplCopyWithImpl(
      _$PhoneUpdatedImpl _value, $Res Function(_$PhoneUpdatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$PhoneUpdatedImpl implements _PhoneUpdated {
  const _$PhoneUpdatedImpl();

  @override
  String toString() {
    return 'UserState.phoneUpdated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PhoneUpdatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) userLoaded,
    required TResult Function(UserEntity user) profileUpdated,
    required TResult Function() phoneUpdated,
    required TResult Function() passwordUpdated,
    required TResult Function() emailUpdateRequested,
    required TResult Function(String error) error,
  }) {
    return phoneUpdated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? userLoaded,
    TResult? Function(UserEntity user)? profileUpdated,
    TResult? Function()? phoneUpdated,
    TResult? Function()? passwordUpdated,
    TResult? Function()? emailUpdateRequested,
    TResult? Function(String error)? error,
  }) {
    return phoneUpdated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? userLoaded,
    TResult Function(UserEntity user)? profileUpdated,
    TResult Function()? phoneUpdated,
    TResult Function()? passwordUpdated,
    TResult Function()? emailUpdateRequested,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (phoneUpdated != null) {
      return phoneUpdated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_UserLoaded value) userLoaded,
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_PhoneUpdated value) phoneUpdated,
    required TResult Function(_PasswordUpdated value) passwordUpdated,
    required TResult Function(_EmailUpdatedRequested value)
        emailUpdateRequested,
    required TResult Function(_Error value) error,
  }) {
    return phoneUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_UserLoaded value)? userLoaded,
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_PhoneUpdated value)? phoneUpdated,
    TResult? Function(_PasswordUpdated value)? passwordUpdated,
    TResult? Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult? Function(_Error value)? error,
  }) {
    return phoneUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_UserLoaded value)? userLoaded,
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_PhoneUpdated value)? phoneUpdated,
    TResult Function(_PasswordUpdated value)? passwordUpdated,
    TResult Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (phoneUpdated != null) {
      return phoneUpdated(this);
    }
    return orElse();
  }
}

abstract class _PhoneUpdated implements UserState {
  const factory _PhoneUpdated() = _$PhoneUpdatedImpl;
}

/// @nodoc
abstract class _$$PasswordUpdatedImplCopyWith<$Res> {
  factory _$$PasswordUpdatedImplCopyWith(_$PasswordUpdatedImpl value,
          $Res Function(_$PasswordUpdatedImpl) then) =
      __$$PasswordUpdatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PasswordUpdatedImplCopyWithImpl<$Res>
    extends _$UserStateCopyWithImpl<$Res, _$PasswordUpdatedImpl>
    implements _$$PasswordUpdatedImplCopyWith<$Res> {
  __$$PasswordUpdatedImplCopyWithImpl(
      _$PasswordUpdatedImpl _value, $Res Function(_$PasswordUpdatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$PasswordUpdatedImpl implements _PasswordUpdated {
  const _$PasswordUpdatedImpl();

  @override
  String toString() {
    return 'UserState.passwordUpdated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PasswordUpdatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) userLoaded,
    required TResult Function(UserEntity user) profileUpdated,
    required TResult Function() phoneUpdated,
    required TResult Function() passwordUpdated,
    required TResult Function() emailUpdateRequested,
    required TResult Function(String error) error,
  }) {
    return passwordUpdated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? userLoaded,
    TResult? Function(UserEntity user)? profileUpdated,
    TResult? Function()? phoneUpdated,
    TResult? Function()? passwordUpdated,
    TResult? Function()? emailUpdateRequested,
    TResult? Function(String error)? error,
  }) {
    return passwordUpdated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? userLoaded,
    TResult Function(UserEntity user)? profileUpdated,
    TResult Function()? phoneUpdated,
    TResult Function()? passwordUpdated,
    TResult Function()? emailUpdateRequested,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (passwordUpdated != null) {
      return passwordUpdated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_UserLoaded value) userLoaded,
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_PhoneUpdated value) phoneUpdated,
    required TResult Function(_PasswordUpdated value) passwordUpdated,
    required TResult Function(_EmailUpdatedRequested value)
        emailUpdateRequested,
    required TResult Function(_Error value) error,
  }) {
    return passwordUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_UserLoaded value)? userLoaded,
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_PhoneUpdated value)? phoneUpdated,
    TResult? Function(_PasswordUpdated value)? passwordUpdated,
    TResult? Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult? Function(_Error value)? error,
  }) {
    return passwordUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_UserLoaded value)? userLoaded,
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_PhoneUpdated value)? phoneUpdated,
    TResult Function(_PasswordUpdated value)? passwordUpdated,
    TResult Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (passwordUpdated != null) {
      return passwordUpdated(this);
    }
    return orElse();
  }
}

abstract class _PasswordUpdated implements UserState {
  const factory _PasswordUpdated() = _$PasswordUpdatedImpl;
}

/// @nodoc
abstract class _$$EmailUpdatedRequestedImplCopyWith<$Res> {
  factory _$$EmailUpdatedRequestedImplCopyWith(
          _$EmailUpdatedRequestedImpl value,
          $Res Function(_$EmailUpdatedRequestedImpl) then) =
      __$$EmailUpdatedRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$EmailUpdatedRequestedImplCopyWithImpl<$Res>
    extends _$UserStateCopyWithImpl<$Res, _$EmailUpdatedRequestedImpl>
    implements _$$EmailUpdatedRequestedImplCopyWith<$Res> {
  __$$EmailUpdatedRequestedImplCopyWithImpl(_$EmailUpdatedRequestedImpl _value,
      $Res Function(_$EmailUpdatedRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$EmailUpdatedRequestedImpl implements _EmailUpdatedRequested {
  const _$EmailUpdatedRequestedImpl();

  @override
  String toString() {
    return 'UserState.emailUpdateRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmailUpdatedRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(UserEntity user) userLoaded,
    required TResult Function(UserEntity user) profileUpdated,
    required TResult Function() phoneUpdated,
    required TResult Function() passwordUpdated,
    required TResult Function() emailUpdateRequested,
    required TResult Function(String error) error,
  }) {
    return emailUpdateRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? userLoaded,
    TResult? Function(UserEntity user)? profileUpdated,
    TResult? Function()? phoneUpdated,
    TResult? Function()? passwordUpdated,
    TResult? Function()? emailUpdateRequested,
    TResult? Function(String error)? error,
  }) {
    return emailUpdateRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? userLoaded,
    TResult Function(UserEntity user)? profileUpdated,
    TResult Function()? phoneUpdated,
    TResult Function()? passwordUpdated,
    TResult Function()? emailUpdateRequested,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (emailUpdateRequested != null) {
      return emailUpdateRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_UserLoaded value) userLoaded,
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_PhoneUpdated value) phoneUpdated,
    required TResult Function(_PasswordUpdated value) passwordUpdated,
    required TResult Function(_EmailUpdatedRequested value)
        emailUpdateRequested,
    required TResult Function(_Error value) error,
  }) {
    return emailUpdateRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_UserLoaded value)? userLoaded,
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_PhoneUpdated value)? phoneUpdated,
    TResult? Function(_PasswordUpdated value)? passwordUpdated,
    TResult? Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult? Function(_Error value)? error,
  }) {
    return emailUpdateRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_UserLoaded value)? userLoaded,
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_PhoneUpdated value)? phoneUpdated,
    TResult Function(_PasswordUpdated value)? passwordUpdated,
    TResult Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (emailUpdateRequested != null) {
      return emailUpdateRequested(this);
    }
    return orElse();
  }
}

abstract class _EmailUpdatedRequested implements UserState {
  const factory _EmailUpdatedRequested() = _$EmailUpdatedRequestedImpl;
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
    extends _$UserStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserState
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
    return 'UserState.error(error: $error)';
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

  /// Create a copy of UserState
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
    required TResult Function(UserEntity user) userLoaded,
    required TResult Function(UserEntity user) profileUpdated,
    required TResult Function() phoneUpdated,
    required TResult Function() passwordUpdated,
    required TResult Function() emailUpdateRequested,
    required TResult Function(String error) error,
  }) {
    return error(this.error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(UserEntity user)? userLoaded,
    TResult? Function(UserEntity user)? profileUpdated,
    TResult? Function()? phoneUpdated,
    TResult? Function()? passwordUpdated,
    TResult? Function()? emailUpdateRequested,
    TResult? Function(String error)? error,
  }) {
    return error?.call(this.error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(UserEntity user)? userLoaded,
    TResult Function(UserEntity user)? profileUpdated,
    TResult Function()? phoneUpdated,
    TResult Function()? passwordUpdated,
    TResult Function()? emailUpdateRequested,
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
    required TResult Function(_UserLoaded value) userLoaded,
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_PhoneUpdated value) phoneUpdated,
    required TResult Function(_PasswordUpdated value) passwordUpdated,
    required TResult Function(_EmailUpdatedRequested value)
        emailUpdateRequested,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_UserLoaded value)? userLoaded,
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_PhoneUpdated value)? phoneUpdated,
    TResult? Function(_PasswordUpdated value)? passwordUpdated,
    TResult? Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_UserLoaded value)? userLoaded,
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_PhoneUpdated value)? phoneUpdated,
    TResult Function(_PasswordUpdated value)? passwordUpdated,
    TResult Function(_EmailUpdatedRequested value)? emailUpdateRequested,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements UserState {
  const factory _Error(final String error) = _$ErrorImpl;

  String get error;

  /// Create a copy of UserState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
