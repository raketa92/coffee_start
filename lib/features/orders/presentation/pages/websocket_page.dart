import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';
import 'package:coffee_start/injection_container.dart';

class WsPage extends StatefulWidget {
  const WsPage({super.key});

  @override
  State<WsPage> createState() => _WsPageState();
}

class _WsPageState extends State<WsPage> {
  final input = TextEditingController();
  late IO.Socket socket;
  final List<String> log = [];
  final AuthRepository _authRepository = sl<AuthRepository>();

  @override
  void initState() {
    _initSocket();
    super.initState();
  }

  Future<void> _initSocket() async {
    final token = await _authRepository.getAccessToken();
    if (token == null || token.trim().isEmpty) {
      setState(() => log.add("Missing access token"));
      return;
    }

    socket = IO.io(
      "http://10.0.2.2:3000/orders",
      <String, dynamic>{
        'transports': ['websocket'],
        'autoConnect': true,
        'auth': {'token': token},
        'extraHeaders': {'Authorization': 'Bearer $token'},
        'query': {'token': token},
      },
    );

    socket.onConnect((_) {
      setState(() => log.add("Connected"));
    });
    socket.onDisconnect((_) {
      setState(() => log.add("Disconnected"));
    });
    socket.onConnectError((err) {
      setState(() => log.add("Connect error: $err"));
    });
    socket.on('connect_error', (err) {
      setState(() => log.add("connect_error: $err"));
    });
    socket.onError((err) {
      setState(() => log.add("Error: $err"));
    });
    socket.on('error', (err) {
      setState(() => log.add("error: $err"));
    });
    socket.on('exception', (err) {
      setState(() => log.add("exception: $err"));
    });
    socket.on('order_status_initial', (data) {
      setState(() => log.add("Initial: $data"));
    });
    socket.on('order_status_changed', (data) {
      setState(() => log.add("Changed: $data"));
    });
    socket.on('order_status_live_error', (data) {
      setState(() => log.add("Live error: $data"));
    });
  }

  void _send() {
    final text = input.text.trim();
    if (text.isEmpty) return;
    socket.emit('order_status_live_subscribe', {'orderGuid': text});
    setState(() => log.add("Subscribe: $text"));
    input.clear();
  }

  @override
  void dispose() {
    socket.dispose();
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter WebSocket Demo")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: log.length,
              itemBuilder: (_, i) => ListTile(title: Text(log[i])),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: input,
                    onSubmitted: (_) => _send(),
                    decoration: const InputDecoration(
                      hintText: "Type message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _send, child: const Text("Send")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
