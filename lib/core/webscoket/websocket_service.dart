import 'dart:async';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;

class WsService {
  final Uri url;
  final Map<String, dynamic>? headers;

  WebSocketChannel? _channel;

  final _incoming = StreamController<String>.broadcast();
  Stream<String> get messages => _incoming.stream;

  WsService(this.url, {this.headers});

  bool get isConnected => _channel != null;

  Future<void> connect() async {
    if (_channel != null) return;

    // For ws/wss URLs:
    _channel = WebSocketChannel.connect(url);

    _channel!.stream.listen(
      (data) => _incoming.add(data.toString()),
      onError: (e) => _incoming.add("ERROR: $e"),
      onDone: () {
        _channel = null;
        _incoming.add("DISCONNECTED");
      },
      cancelOnError: true,
    );
  }

  void send(String text) {
    final ch = _channel;
    if (ch == null) throw StateError("Not connected");
    ch.sink.add(text);
  }

  Future<void> disconnect() async {
    final ch = _channel;
    _channel = null;
    if (ch != null) {
      await ch.sink.close(status.normalClosure);
    }
  }

  Future<void> dispose() async {
    await disconnect();
    await _incoming.close();
  }
}
