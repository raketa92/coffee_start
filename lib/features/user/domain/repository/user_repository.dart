import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/domain/entities/user.dart';

abstract class UserRepository {
  Future<DataState<UserEntity>> updateProfile(
      UpdateProfileDto updateProfileDto);
}
