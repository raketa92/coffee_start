import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/resources/failure.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/domain/entities/user.dart';
import 'package:dartz/dartz.dart';

abstract class UserRepository {
  Future<DataState<UserEntity>> updateProfile(
      UpdateProfileDto updateProfileDto);
  Future<Either<Failure, ResponseMessage>> updatePhone(UpdatePhoneDto dto);
  Future<Either<Failure, ResponseMessage>> updatePassword(
      UpdatePasswordDto dto);
  Future<Either<Failure, ResponseMessage>> updateEmail(UpdateEmailDto dto);
}
