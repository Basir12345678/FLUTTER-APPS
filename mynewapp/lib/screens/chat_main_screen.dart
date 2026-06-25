import 'dart:async';
import 'package:flutter/material.dart';
import '../model/ChatMessage.dart';
import '../widgets/ChatBubble.dart';

class ChatMainScreen extends StatefulWidget {
  const ChatMainScreen({super.key});

  @override
  State<ChatMainScreen> createState() => _ChatMainScreenState();
}

class _ChatMainScreenState extends State<ChatMainScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [
    ChatMessage(text: 'Hello! How are you?', myChat: false),
    ChatMessage(text: 'I am doing great, thanks!', myChat: true),
  ];

  late Stream<String> _messageStream;
  StreamSubscription<String>? _subscription;

  @override
  void initState() {
    super.initState();
    _messageStream = Stream.periodic(const Duration(seconds: 10), (count) {
      final mockMessages = [
        'How is the project going?',
        'Flutter is awesome!',
        'Did you check the new widgets?',
        "Let's connect soon!",
      ];
      return mockMessages[count % mockMessages.length];
    });
    _subscription = _messageStream.listen((data) {
      final alreadyExists = _messages.any((message) => message.text == data);
      if (!alreadyExists) {
        setState(() => _messages.add(ChatMessage(text: data, myChat: false)));
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _subscription?.cancel();
    super.dispose();
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() => _messages.add(ChatMessage(text: text, myChat: true)));
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat App'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.home), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return ChatBubble(message: msg.text ?? '', myChat: msg.myChat);
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(icon: const Icon(Icons.send), onPressed: _sendMessage),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
