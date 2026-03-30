part of 'order_status_live_bloc.dart';

sealed class OrderStatusLiveEvent extends Equatable {
  const OrderStatusLiveEvent();

  @override
  List<Object?> get props => [];
}

final class OrderStatusLiveConnect extends OrderStatusLiveEvent {
  const OrderStatusLiveConnect();
}

final class OrderStatusLiveDisconnect extends OrderStatusLiveEvent {
  const OrderStatusLiveDisconnect();
}

final class OrderStatusLiveSubscribe extends OrderStatusLiveEvent {
  final String orderGuid;

  const OrderStatusLiveSubscribe(this.orderGuid);

  @override
  List<Object?> get props => [orderGuid];
}

final class OrderStatusLiveUnsubscribe extends OrderStatusLiveEvent {
  final String orderGuid;

  const OrderStatusLiveUnsubscribe(this.orderGuid);

  @override
  List<Object?> get props => [orderGuid];
}

final class OrderStatusLiveClearToast extends OrderStatusLiveEvent {
  const OrderStatusLiveClearToast();
}

final class _OrderStatusLiveUpdateReceived extends OrderStatusLiveEvent {
  final OrderStatusLiveUpdate update;

  const _OrderStatusLiveUpdateReceived(this.update);

  @override
  List<Object?> get props => [update];
}

final class _OrderStatusLiveErrorReceived extends OrderStatusLiveEvent {
  final String message;

  const _OrderStatusLiveErrorReceived(this.message);

  @override
  List<Object?> get props => [message];
}

final class _OrderStatusLiveConnectionChanged extends OrderStatusLiveEvent {
  final SocketConnectionStatus status;

  const _OrderStatusLiveConnectionChanged(this.status);

  @override
  List<Object?> get props => [status];
}

final class _OrderStatusLiveReconnectRequested extends OrderStatusLiveEvent {
  const _OrderStatusLiveReconnectRequested();
}

final class _OrderStatusLiveRefreshTokenRequested extends OrderStatusLiveEvent {
  const _OrderStatusLiveRefreshTokenRequested();
}