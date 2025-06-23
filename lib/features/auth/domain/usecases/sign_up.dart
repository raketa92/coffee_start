import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';

class SignUpUseCase
    implements UseCase<DataState<UserSignUpResponseDto>, SignUpDto> {
  final AuthRepository _authRepository;
  SignUpUseCase(this._authRepository);

  @override
  Future<DataState<UserSignUpResponseDto>> call({SignUpDto? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _authRepository.signUp(params);
  }
}
