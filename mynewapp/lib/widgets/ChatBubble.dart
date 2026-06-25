import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool myChat;

  const ChatBubble({super.key, required this.message, required this.myChat});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: myChat ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        decoration: BoxDecoration(
          color: myChat ? Colors.blue : Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          message,
          style: TextStyle(
            color: myChat ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}