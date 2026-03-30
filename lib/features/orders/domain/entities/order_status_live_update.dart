import 'package:coffee_start/core/constants/constants.dart';
import 'package:equatable/equatable.dart';

class OrderStatusLiveUpdate extends Equatable {
  final String orderGuid;
  final OrderStatuses status;
  final bool isInitial;
  final DateTime receivedAt;

  const OrderStatusLiveUpdate({
    required this.orderGuid,
    required this.status,
    required this.isInitial,
    required this.receivedAt,
  });

  @override
  List<Object> get props => [orderGuid, status, isInitial, receivedAt];
}
