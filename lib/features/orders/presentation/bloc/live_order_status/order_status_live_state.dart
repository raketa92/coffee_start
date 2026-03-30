part of 'order_status_live_bloc.dart';

class OrderStatusLiveState extends Equatable {
  final SocketConnectionStatus connectionStatus;
  final Map<String, OrderStatuses> statuses;
  final Set<String> subscriptions;
  final OrderStatusLiveToast? toast;
  final String? lastError;

  const OrderStatusLiveState({
    this.connectionStatus = SocketConnectionStatus.disconnected,
    this.statuses = const {},
    this.subscriptions = const {},
    this.toast,
    this.lastError,
  });

  OrderStatusLiveState copyWith({
    SocketConnectionStatus? connectionStatus,
    Map<String, OrderStatuses>? statuses,
    Set<String>? subscriptions,
    OrderStatusLiveToast? toast,
    bool clearToast = false,
    String? lastError,
  }) {
    return OrderStatusLiveState(
      connectionStatus: connectionStatus ?? this.connectionStatus,
      statuses: statuses ?? this.statuses,
      subscriptions: subscriptions ?? this.subscriptions,
      toast: clearToast ? null : (toast ?? this.toast),
      lastError: lastError ?? this.lastError,
    );
  }

  @override
  List<Object?> get props => [
        connectionStatus,
        statuses,
        subscriptions,
        toast,
        lastError,
      ];
}

class OrderStatusLiveToast extends Equatable {
  final String orderGuid;
  final OrderStatuses status;
  final String message;
  final DateTime timestamp;

  const OrderStatusLiveToast({
    required this.orderGuid,
    required this.status,
    required this.message,
    required this.timestamp,
  });

  @override
  List<Object> get props => [orderGuid, status, message, timestamp];
}
