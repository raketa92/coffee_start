import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/domain/entities/user.dart';
import 'package:coffee_start/features/user/domain/usecases/update_profile.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'user_event.dart';
part 'user_state.dart';
part 'user_bloc.freezed.dart';

class UserBloc extends Bloc<UserEvent, UserState> with HydratedMixin {
  final UpdateProfileUseCase _updateProfileUseCase;
  UserBloc(this._updateProfileUseCase) : super(_Initial()) {
    on<_UpdateProfile>(onUpdateProfile);
    on<_UpdatePhone>(onUpdatePhone);
  }

  FutureOr<void> onUpdatePhone(
      _UpdatePhone event, Emitter<UserState> emit) async {
    try {
      emit(const UserState.loading());
      final dataState = await _updateProfileUseCase(params: event.dto);
      if (dataState is DataSuccess && dataState.data != null) {
        final updatedUser = dataState.data!;
        emit(UserState.profileUpdated(updatedUser));
      } else if (dataState is DataFailed) {
        print('Update Profile Failed:');
        emit(UserState.error(dataState.error!.response?.data['message'] ??
            'Update Profile Failed'));
      } else {
        emit(const UserState.error('onUpdateProfile Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('Update Profile Error: $error\n$stackTrace');
      emit(const UserState.error('Update Profile Error'));
    }
  }

  FutureOr<void> onUpdateProfile(
      _UpdateProfile event, Emitter<UserState> emit) async {
    try {
      emit(const UserState.loading());
      final dataState = await _updateProfileUseCase(params: event.dto);
      if (dataState is DataSuccess && dataState.data != null) {
        final updatedUser = dataState.data!;
        emit(UserState.profileUpdated(updatedUser));
      } else if (dataState is DataFailed) {
        print('Update Profile Failed:');
        emit(UserState.error(dataState.error!.response?.data['message'] ??
            'Update Profile Failed'));
      } else {
        emit(const UserState.error('onUpdateProfile Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('Update Profile Error: $error\n$stackTrace');
      emit(const UserState.error('Update Profile Error'));
    }
  }

  @override
  UserState? fromJson(Map<String, dynamic> json) {
    if (json.containsKey('user')) {
      return UserState.userLoaded(user: json['user'] as UserEntity);
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(UserState state) {
    return state.maybeMap(
        userLoaded: (state) => {'user': state.user.toJson()},
        orElse: () => null);
  }
}
