part of 'auth_bloc.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.authenticated({required UserEntity user}) =
      _Authenticated;
  const factory AuthState.emailVerified() = _EmailVerified;
  const factory AuthState.registered({required UserEntity user}) = _Registered;
  const factory AuthState.unverified() = _Unverified;
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.tokenRenewed() = _TokenRenewed;
  const factory AuthState.error(String error) = _Error;
}
