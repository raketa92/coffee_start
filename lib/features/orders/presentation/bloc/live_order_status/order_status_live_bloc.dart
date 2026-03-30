import 'dart:async';

import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/features/orders/domain/entities/order_status_live_update.dart';
import 'package:coffee_start/features/orders/domain/repository/order_status_live_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'order_status_live_event.dart';
part 'order_status_live_state.dart';

class OrderStatusLiveBloc
    extends Bloc<OrderStatusLiveEvent, OrderStatusLiveState> {
  final OrderStatusLiveRepository _repository;
  StreamSubscription<OrderStatusLiveUpdate>? _updatesSub;
  StreamSubscription<String>? _errorsSub;
  StreamSubscription<SocketConnectionStatus>? _connectionSub;
  Timer? _toastTimer;
  bool _isRefreshingToken = false;
  bool _isReconnectInProgress = false;

  OrderStatusLiveBloc(this._repository) : super(const OrderStatusLiveState()) {
    on<OrderStatusLiveConnect>(_onConnect);
    on<OrderStatusLiveDisconnect>(_onDisconnect);
    on<OrderStatusLiveSubscribe>(_onSubscribe);
    on<OrderStatusLiveUnsubscribe>(_onUnsubscribe);
    on<OrderStatusLiveClearToast>(_onClearToast);
    on<_OrderStatusLiveUpdateReceived>(_onUpdateReceived);
    on<_OrderStatusLiveErrorReceived>(_onErrorReceived);
    on<_OrderStatusLiveConnectionChanged>(_onConnectionChanged);
    on<_OrderStatusLiveReconnectRequested>(_onReconnectRequested);
    on<_OrderStatusLiveRefreshTokenRequested>(_onRefreshTokenRequested);

    _updatesSub = _repository.updates.listen((update) {
      add(_OrderStatusLiveUpdateReceived(update));
    });
    _errorsSub = _repository.errors.listen((message) {
      add(_OrderStatusLiveErrorReceived(message));
    });
    _connectionSub = _repository.connectionStatus.listen((status) {
      add(_OrderStatusLiveConnectionChanged(status));
    });
  }

  Future<void> _onConnect(
    OrderStatusLiveConnect event,
    Emitter<OrderStatusLiveState> emit,
  ) async {
    await _repository.reconnect();
  }

  Future<void> _onDisconnect(
    OrderStatusLiveDisconnect event,
    Emitter<OrderStatusLiveState> emit,
  ) async {
    await _repository.disconnect();
  }

  Future<void> _onSubscribe(
    OrderStatusLiveSubscribe event,
    Emitter<OrderStatusLiveState> emit,
  ) async {
    final next = {...state.subscriptions, event.orderGuid};
    emit(state.copyWith(subscriptions: next));
    await _repository.subscribe(event.orderGuid);
  }

  Future<void> _onUnsubscribe(
    OrderStatusLiveUnsubscribe event,
    Emitter<OrderStatusLiveState> emit,
  ) async {
    final next = {...state.subscriptions};
    next.remove(event.orderGuid);
    emit(state.copyWith(subscriptions: next));
    await _repository.unsubscribe(event.orderGuid);
  }

  void _onUpdateReceived(
    _OrderStatusLiveUpdateReceived event,
    Emitter<OrderStatusLiveState> emit,
  ) {
    if (kDebugMode) {
      debugPrint(
          "live_status update: ${event.update.orderGuid} -> ${event.update.status}");
    }
    final updatedStatuses = {...state.statuses};
    updatedStatuses[event.update.orderGuid] = event.update.status;

    final toast = OrderStatusLiveToast(
      orderGuid: event.update.orderGuid,
      status: event.update.status,
      message: _statusMessage(event.update.status),
      timestamp: event.update.receivedAt,
    );

    _toastTimer?.cancel();
    _toastTimer = Timer(const Duration(seconds: 4), () {
      add(const OrderStatusLiveClearToast());
    });

    emit(state.copyWith(statuses: updatedStatuses, toast: toast));
  }

  void _onErrorReceived(
    _OrderStatusLiveErrorReceived event,
    Emitter<OrderStatusLiveState> emit,
  ) {
    if (kDebugMode) {
      debugPrint("live_status error: ${event.message}");
    }
    if (event.message.toLowerCase().contains('unauthorized')) {
      add(const _OrderStatusLiveRefreshTokenRequested());
    }
    emit(state.copyWith(lastError: event.message));
  }

  void _onConnectionChanged(
    _OrderStatusLiveConnectionChanged event,
    Emitter<OrderStatusLiveState> emit,
  ) {
    if (kDebugMode) {
      debugPrint("live_status connection: ${event.status}");
    }
    if (event.status == SocketConnectionStatus.unauthorized) {
      add(const _OrderStatusLiveRefreshTokenRequested());
    }

    if ((event.status == SocketConnectionStatus.disconnected ||
            event.status == SocketConnectionStatus.error) &&
        state.subscriptions.isNotEmpty) {
      add(const _OrderStatusLiveReconnectRequested());
    }

    emit(state.copyWith(connectionStatus: event.status));
  }

  Future<void> _onReconnectRequested(
    _OrderStatusLiveReconnectRequested event,
    Emitter<OrderStatusLiveState> emit,
  ) async {
    if (_isReconnectInProgress) return;
    _isReconnectInProgress = true;
    debugPrint('Reconnect requested...');

    try {
      await _repository.reconnect();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('live_status reconnect failed: $e');
      }
    } finally {
      _isReconnectInProgress = false;
    }
  }

  Future<void> _onRefreshTokenRequested(
    _OrderStatusLiveRefreshTokenRequested event,
    Emitter<OrderStatusLiveState> emit,
  ) async {
    if (_isRefreshingToken) return;
    _isRefreshingToken = true;
    debugPrint('Refreshing token...');

    try {
      final refreshed = await _repository.refreshToken();
      if (!refreshed) {
        emit(state.copyWith(lastError: 'Unable to refresh token'));
        return;
      }
      add(const _OrderStatusLiveReconnectRequested());
    } catch (e) {
      if (kDebugMode) {
        debugPrint('live_status refresh token failed: $e');
      }
    } finally {
      _isRefreshingToken = false;
    }
  }

  void _onClearToast(
    OrderStatusLiveClearToast event,
    Emitter<OrderStatusLiveState> emit,
  ) {
    emit(state.copyWith(clearToast: true));
  }

  String _statusMessage(OrderStatuses status) {
    switch (status) {
      case OrderStatuses.pending:
        return "Order received";
      case OrderStatuses.waitingClientApproval:
        return "Waiting for your approval";
      case OrderStatuses.inProgress:
        return "Brewing in progress";
      case OrderStatuses.onDelivery:
        return "Courier is on the way";
      case OrderStatuses.completed:
        return "Order delivered";
      case OrderStatuses.canceled:
        return "Order canceled";
      case OrderStatuses.rejected:
        return "Order rejected";
      default:
        return "Order status updated";
    }
  }

  @override
  Future<void> close() async {
    _toastTimer?.cancel();
    await _updatesSub?.cancel();
    await _errorsSub?.cancel();
    await _connectionSub?.cancel();
    return super.close();
  }
}
