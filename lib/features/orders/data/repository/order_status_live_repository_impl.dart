import 'package:coffee_start/features/orders/data/datasource/order_status_socket_client.dart';
import 'package:coffee_start/features/orders/domain/entities/order_status_live_update.dart';
import 'package:coffee_start/features/orders/domain/repository/order_status_live_repository.dart';

class OrderStatusLiveRepositoryImpl implements OrderStatusLiveRepository {
  final OrderStatusSocketClient _client;

  OrderStatusLiveRepositoryImpl(this._client);

  @override
  Stream<OrderStatusLiveUpdate> get updates => _client.updates;

  @override
  Stream<SocketConnectionStatus> get connectionStatus =>
      _client.connectionStatus;

  @override
  Stream<String> get errors => _client.errors;

  @override
  Future<void> connect() => _client.connect();

  @override
  Future<void> disconnect() => _client.disconnect();

  @override
  Future<void> subscribe(String orderGuid) => _client.subscribe(orderGuid);

  @override
  Future<void> unsubscribe(String orderGuid) => _client.unsubscribe(orderGuid);

  @override
  Future<bool> refreshToken() => _client.refreshToken();
  
  @override
  Future<void> reconnect() => _client.reconnect();
}
