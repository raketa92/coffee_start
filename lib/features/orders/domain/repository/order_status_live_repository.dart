import 'package:coffee_start/features/orders/domain/entities/order_status_live_update.dart';

enum SocketConnectionStatus {
  disconnected,
  connecting,
  reconnecting,
  connected,
  unauthorized,
  error,
}

abstract class OrderStatusLiveRepository {
  Stream<OrderStatusLiveUpdate> get updates;
  Stream<SocketConnectionStatus> get connectionStatus;
  Stream<String> get errors;

  Future<void> connect();
  Future<void> disconnect();
  Future<void> reconnect();
  Future<bool> refreshToken();
  Future<void> subscribe(String orderGuid);
  Future<void> unsubscribe(String orderGuid);
}
