import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/domain/entities/user.dart';
import 'package:coffee_start/features/user/domain/repository/user_repository.dart';

class UpdateProfileUseCase
    implements UseCase<DataState<UserEntity>, UpdateProfileDto> {
  final UserRepository _userRepository;
  UpdateProfileUseCase(this._userRepository);

  @override
  Future<DataState<UserEntity>> call({UpdateProfileDto? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _userRepository.updateProfile(params);
  }
}
