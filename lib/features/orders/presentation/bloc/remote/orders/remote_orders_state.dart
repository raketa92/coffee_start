part of 'remote_orders_bloc.dart';

sealed class RemoteOrdersState extends Equatable {
  const RemoteOrdersState();

  @override
  List<Object> get props => [];
}

final class RemoteOrdersInitial extends RemoteOrdersState {}

final class RemoteOrdersLoading extends RemoteOrdersState {}

final class RemoteOrdersLoaded extends RemoteOrdersState {
  final List<OrderEntity> orders;
  const RemoteOrdersLoaded(this.orders);

  @override
  List<Object> get props => [orders];
}

final class RemoteOrdersError extends RemoteOrdersState {
  final DioException error;
  const RemoteOrdersError(this.error);

  @override
  List<Object> get props => [error];
}

final class RemoteOrderInitial extends RemoteOrdersState {}

final class RemoteOrderLoading extends RemoteOrdersState {}

final class RemoteOrderLoaded extends RemoteOrdersState {
  final OrderEntity order;
  const RemoteOrderLoaded(this.order);

  @override
  List<Object> get props => [order];
}

final class RemoteOrderError extends RemoteOrdersState {
  final DioException error;
  const RemoteOrderError(this.error);

  @override
  List<Object> get props => [error];
}

final class OrderCreated extends RemoteOrdersState {
  final String orderId;
  const OrderCreated(this.orderId);

  @override
  List<Object> get props => [orderId];
}

final class RemoteOrderStatusCheckLoading extends RemoteOrdersState {}

final class RemoteOrderStatusCheckCompleted extends RemoteOrdersState {
  final OrderStatuses status;
  const RemoteOrderStatusCheckCompleted(this.status);

  @override
  List<Object> get props => [status];
}

final class RemoteOrderStatusCheckError extends RemoteOrdersState {
  final DioException error;
  const RemoteOrderStatusCheckError(this.error);

  @override
  List<Object> get props => [error];
}

final class CardPaymentOrderCreated extends RemoteOrdersState {
  final String paymentUrl;
  const CardPaymentOrderCreated(this.paymentUrl);

  @override
  List<Object> get props => [paymentUrl];
}

final class OrderSmsConfirmed extends RemoteOrdersState {
  final String sms;
  const OrderSmsConfirmed(this.sms);

  @override
  List<Object> get props => [sms];
}

final class OrderSmsConfirmError extends RemoteOrdersState {
  final DioException error;
  const OrderSmsConfirmError(this.error);

  @override
  List<Object> get props => [error];
}

final class RemoteOrderGuidsLoaded extends RemoteOrdersState {
  final List<String> orderGuids;
  const RemoteOrderGuidsLoaded(this.orderGuids);

  @override
  List<Object> get props => [orderGuids];
}
