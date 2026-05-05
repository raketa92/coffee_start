import 'dart:async';

import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/utils/formatters.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';
import 'package:coffee_start/features/orders/domain/entities/order_status_live_update.dart';
import 'package:coffee_start/features/orders/domain/repository/order_status_live_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class OrderStatusSocketClient {
  OrderStatusSocketClient({
    required AuthRepository authRepository,
    required String baseUrl,
  })  : _authRepository = authRepository,
        _baseUrl = _normalizeBaseUrl(baseUrl);

  final AuthRepository _authRepository;
  final String _baseUrl;
  IO.Socket? _socket;
  Timer? _reconnectTimer;

  final _updatesController =
      StreamController<OrderStatusLiveUpdate>.broadcast();
  final _errorsController = StreamController<String>.broadcast();
  final _connectionController =
      StreamController<SocketConnectionStatus>.broadcast();
  final Set<String> _activeSubscriptions = {};

  bool _isConnecting = false;
  bool _shouldReconnect = false;
  bool _manualDisconnect = false;
  bool _isDisposed = false;
  int _reconnectAttempt = 0;

  static const Duration _initialReconnectDelay = Duration(seconds: 1);
  static const Duration _maxReconnectDelay = Duration(seconds: 30);

  Stream<OrderStatusLiveUpdate> get updates => _updatesController.stream;
  Stream<SocketConnectionStatus> get connectionStatus =>
      _connectionController.stream;
  Stream<String> get errors => _errorsController.stream;

  Future<void> connect() async {
    if (_isDisposed || _isConnecting) return;
    final socket = _socket;
    if (socket != null && socket.connected) return;

    _shouldReconnect = true;
    _manualDisconnect = false;
    _reconnectTimer?.cancel();
    _isConnecting = true;
    _connectionController.add(SocketConnectionStatus.connecting);

    if (_baseUrl.trim().isEmpty) {
      _errorsController.add("base_url_missing");
      _connectionController.add(SocketConnectionStatus.error);
      _isConnecting = false;
      return;
    }

    final token = await _authRepository.getAccessToken();
    if (token == null || token.trim().isEmpty) {
      _connectionController.add(SocketConnectionStatus.unauthorized);
      _isConnecting = false;
      return;
    }

    _socket?.disconnect();
    _socket?.dispose();
    _socket = IO.io(
      "$_baseUrl/orders",
      <String, dynamic>{
        'transports': ['websocket'],
        'autoConnect': true,
        'reconnection': false,
        'auth': {'token': token},
        'extraHeaders': {'Authorization': 'Bearer $token'},
        'query': {'token': token},
      },
    );

    _wireSocket();
  }

  Future<void> reconnect() async {
    if (_isDisposed) return;
    _shouldReconnect = true;
    await disconnect(emitStatus: false);
    await connect();
  }

  Future<void> disconnect({bool emitStatus = true}) async {
    _shouldReconnect = false;
    _manualDisconnect = true;
    _reconnectTimer?.cancel();
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
    _isConnecting = false;
    if (emitStatus) {
      _connectionController.add(SocketConnectionStatus.disconnected);
    }
  }

  Future<void> subscribe(String orderGuid) async {
    final trimmed = orderGuid.trim();
    if (trimmed.isEmpty) return;

    final added = _activeSubscriptions.add(trimmed);
    final socket = _socket;
    if (socket == null || socket.disconnected) {
      await connect();
      return;
    }
    if (added) {
      socket.emit('order_status_live_subscribe', {'orderGuid': trimmed});
    }
  }

  Future<bool> refreshToken() async {
    final refreshToken = await _authRepository.getRefreshToken();

    if (refreshToken == null || refreshToken.trim().isEmpty) {
      _errorsController.add("refreshToken missing");
      _connectionController.add(SocketConnectionStatus.error);
      return false;
    }

    try {
      final result = await _authRepository.refreshToken(refreshToken);
      if (result is DataSuccess && result.data != null) {
        return true;
      }
      final message = result.error?.response?.data ?? result.error?.message;
      _errorsController.add("refreshToken failed: $message");
      _connectionController.add(SocketConnectionStatus.error);
      _shouldReconnect = false;
      _manualDisconnect = true;
      _reconnectTimer?.cancel();
      _socket?.disconnect();
      _socket?.dispose();
      _socket = null;
      _isConnecting = false;
      return false;
    } catch (e) {
      _errorsController.add("refreshToken failed: $e");
      _connectionController.add(SocketConnectionStatus.error);
      _shouldReconnect = false;
      _manualDisconnect = true;
      _reconnectTimer?.cancel();
      _socket?.disconnect();
      _socket?.dispose();
      _socket = null;
      _isConnecting = false;
      return false;
    }
  }

  Future<void> unsubscribe(String orderGuid) async {
    final trimmed = orderGuid.trim();
    _activeSubscriptions.remove(trimmed);
    if (_activeSubscriptions.isEmpty) {
      _reconnectTimer?.cancel();
    }
    final socket = _socket;
    if (socket == null || socket.disconnected) return;

    socket.emit('order_status_live_unsubscribe', {'orderGuid': trimmed});
  }

  Future<void> dispose() async {
    _isDisposed = true;
    await disconnect();
    await _updatesController.close();
    await _errorsController.close();
    await _connectionController.close();
  }

  void _wireSocket() {
    final socket = _socket;
    if (socket == null) return;

    socket.onConnect((_) {
      _isConnecting = false;
      _manualDisconnect = false;
      _reconnectAttempt = 0;
      _connectionController.add(SocketConnectionStatus.connected);
      debugPrint(
          'Socket connected, replaying ${_activeSubscriptions.length} subscriptions');
      _flushSubscriptions();
    });

    socket.onDisconnect((_) {
      _isConnecting = false;
      _connectionController.add(SocketConnectionStatus.disconnected);
      _scheduleReconnect();
    });

    socket.onConnectError((err) {
      _isConnecting = false;
      _emitErrorWithUnauthorizedCheck("connect_error", err);
    });
    socket.on('connect_error', (err) {
      _isConnecting = false;
      _emitErrorWithUnauthorizedCheck("connect_error", err);
    });
    socket.onError((err) {
      _isConnecting = false;
      _emitErrorWithUnauthorizedCheck("error", err);
    });
    socket.on('error', (err) {
      _isConnecting = false;
      _emitErrorWithUnauthorizedCheck("error", err);
    });
    socket.on('exception', (err) {
      _isConnecting = false;
      _emitErrorWithUnauthorizedCheck("exception", err);
    });

    socket.on('order_status_live_error', (data) {
      _isConnecting = false;
      _emitErrorWithUnauthorizedCheck("order_status_live_error", data);
    });
    socket.on('order_status_initial', (data) {
      _handleUpdate(data, isInitial: true);
    });
    socket.on('order_status_changed', (data) {
      _handleUpdate(data, isInitial: false);
    });
  }

  void _flushSubscriptions() {
    if (_activeSubscriptions.isEmpty) return;
    final socket = _socket;
    if (socket == null || socket.disconnected) return;
    for (final orderGuid in _activeSubscriptions) {
      socket.emit('order_status_live_subscribe', {'orderGuid': orderGuid});
    }
  }

  void _handleUpdate(dynamic data, {required bool isInitial}) {
    if (kDebugMode) {
      debugPrint("socket payload (${isInitial ? 'initial' : 'changed'}): "
          "${_stringify(data)}");
    }
    final payload = _mapPayload(data);
    if (payload == null) {
      _errorsController.add("invalid_payload: ${_stringify(data)}");
      return;
    }

    _updatesController.add(OrderStatusLiveUpdate(
      orderGuid: payload.orderGuid,
      status: payload.status,
      isInitial: isInitial,
      receivedAt: DateTime.now(),
    ));
  }

  void _emitErrorWithUnauthorizedCheck(String prefix, dynamic err) {
    final message = "$prefix: ${_stringify(err)}";
    _errorsController.add(message);

    final lower = message.toLowerCase();
    if (lower.contains('unauthorized') ||
        lower.contains('jwt') ||
        lower.contains('401') ||
        lower.contains('token expired')) {
      _connectionController.add(SocketConnectionStatus.unauthorized);
    } else {
      _connectionController.add(SocketConnectionStatus.error);
      _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    if (_isDisposed ||
        _manualDisconnect ||
        !_shouldReconnect ||
        _isConnecting ||
        _activeSubscriptions.isEmpty ||
        _reconnectTimer?.isActive == true) {
      return;
    }

    final delay = _nextReconnectDelay();
    _connectionController.add(SocketConnectionStatus.reconnecting);
    if (kDebugMode) {
      debugPrint(
          'Socket reconnect scheduled in ${delay.inMilliseconds}ms '
          '(attempt $_reconnectAttempt)');
    }
    _reconnectTimer = Timer(delay, () async {
      if (_isDisposed || _manualDisconnect || !_shouldReconnect) return;
      try {
        await reconnect();
      } catch (e) {
        _errorsController.add("reconnect failed: $e");
        _scheduleReconnect();
      }
    });
  }

  Duration _nextReconnectDelay() {
    final cappedAttempt = _reconnectAttempt.clamp(0, 5).toInt();
    final multiplier = 1 << cappedAttempt;
    _reconnectAttempt++;
    final milliseconds = _initialReconnectDelay.inMilliseconds * multiplier;
    return Duration(
      milliseconds: milliseconds
          .clamp(
            _initialReconnectDelay.inMilliseconds,
            _maxReconnectDelay.inMilliseconds,
          )
          .toInt(),
    );
  }

  _Payload? _mapPayload(dynamic data) {
    if (data is! Map) return null;
    final map = Map<String, dynamic>.from(data);
    final orderGuid = _extractOrderGuid(map['orderGuid']);
    final statusRaw = map['status']?.toString().trim();

    if (orderGuid == null ||
        orderGuid.isEmpty ||
        statusRaw == null ||
        statusRaw.isEmpty) {
      return null;
    }

    return _Payload(
      orderGuid: orderGuid,
      status: stringToOrderStatus(statusRaw),
    );
  }

  String? _extractOrderGuid(dynamic value) {
    if (value == null) return null;
    if (value is String) {
      final trimmed = value.trim();
      return trimmed.isEmpty ? null : trimmed;
    }
    if (value is Map) {
      final map = Map<String, dynamic>.from(value);
      final candidate = map['value'] ?? map['id'] ?? map['guid'];
      if (candidate is String) {
        final trimmed = candidate.trim();
        return trimmed.isEmpty ? null : trimmed;
      }
      if (candidate != null) {
        final text = candidate.toString().trim();
        return text.isEmpty ? null : text;
      }
    }
    final fallback = value.toString().trim();
    return fallback.isEmpty ? null : fallback;
  }

  static String _normalizeBaseUrl(String baseUrl) {
    if (baseUrl.endsWith('/')) {
      return baseUrl.substring(0, baseUrl.length - 1);
    }
    return baseUrl;
  }

  String _stringify(dynamic data) {
    if (data == null) return "null";
    return data.toString();
  }
}

class _Payload {
  final String orderGuid;
  final OrderStatuses status;

  const _Payload({
    required this.orderGuid,
    required this.status,
  });
}
