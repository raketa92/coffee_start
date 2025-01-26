import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/orders/data/datasource/dto/check_order_dto.dart';
import 'package:coffee_start/features/orders/domain/repository/order_repository.dart';

class CheckOrderStatusUseCase
    implements UseCase<DataState<CheckOrderResponseDto>, String> {
  final OrderRepository _orderRepository;
  CheckOrderStatusUseCase(this._orderRepository);

  @override
  Future<DataState<CheckOrderResponseDto>> call({String? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _orderRepository.checkOrderStatus(params);
  }
}
