import 'package:flutter/material.dart';

/// 전송 콜백을 받는 입력 위젯. 저장소를 직접 수정하지 않음.
class MessageInput extends StatefulWidget {
  final ValueChanged<String> onSend;
  const MessageInput({super.key, required this.onSend});
  @override
  State<MessageInput> createState() => _MessageInputState();
}
class _MessageInputState extends State<MessageInput> {
  final controller = TextEditingController();
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  void send() {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    controller.clear();
  }
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: '메시지 입력'), onSubmitted: (_) => send())),
    IconButton(onPressed: send, icon: const Icon(Icons.send), tooltip: '전송'),
  ]);
}
