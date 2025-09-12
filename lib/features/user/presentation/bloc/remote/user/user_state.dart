part of 'user_bloc.dart';

@freezed
class UserState with _$UserState {
  const factory UserState.initial() = _Initial;
  const factory UserState.loading() = _Loading;
  const factory UserState.userLoaded({required UserEntity user}) = _UserLoaded;
  const factory UserState.profileUpdated(UserEntity user) = _ProfileUpdated;
  const factory UserState.phoneUpdated() = _PhoneUpdated;
  const factory UserState.passwordUpdated() = _PasswordUpdated;
  const factory UserState.emailUpdateRequested() = _EmailUpdatedRequested;
  const factory UserState.error(String error) = _Error;
}
