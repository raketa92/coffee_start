import 'package:flutter/material.dart';
import '../../../../core/webscoket/websocket_service.dart';

class WsPage extends StatefulWidget {
  const WsPage({super.key});

  @override
  State<WsPage> createState() => _WsPageState();
}

class _WsPageState extends State<WsPage> {
  final ws = WsService(Uri.parse("ws://localhost:3000/orders"));
  // final ws = WsService(Uri.parse("wss://echo.websocket.events"));
  final input = TextEditingController();

  final List<String> log = [];

  @override
  void initState() {
    super.initState();
    _connect();
  }

  Future<void> _connect() async {
    await ws.connect();
    ws.messages.listen((msg) {
      setState(() => log.add("⬅️ $msg"));
    });
    setState(() => log.add("✅ Connected"));
  }

  void _send() {
    final text = input.text.trim();
    if (text.isEmpty) return;
    ws.send(text);
    setState(() => log.add("➡️ $text"));
    input.clear();
  }

  @override
  void dispose() {
    ws.dispose();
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
