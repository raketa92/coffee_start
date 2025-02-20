import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';

class RefreshTokenUseCase
    implements UseCase<DataState<AuthResponseDto>, String> {
  final AuthRepository _authRepository;
  RefreshTokenUseCase(this._authRepository);

  @override
  Future<DataState<AuthResponseDto>> call({String? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _authRepository.refreshToken(params);
  }
}
