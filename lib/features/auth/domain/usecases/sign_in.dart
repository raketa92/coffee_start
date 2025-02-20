import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';

class SignInUseCase implements UseCase<DataState<AuthResponseDto>, SignInDto> {
  final AuthRepository _authRepository;
  SignInUseCase(this._authRepository);

  @override
  Future<DataState<AuthResponseDto>> call({SignInDto? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _authRepository.singIn(params);
  }
}
