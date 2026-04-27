import 'dart:ui';

import 'package:chat_sus_algo/services/auth/auth_service.dart';
import 'package:chat_sus_algo/states/chat_service.dart';
import 'package:flutter/material.dart';


class ChatPage extends StatelessWidget {
  final String receiverEmail;
  final String receiverID;

 ChatPage({super.key, required this.receiverEmail, required this.receiverID});

  final TextEditingController _messageController = TextEditingController();

  final AuthService _authService = AuthService();
  final ChatService _chatService = ChatService();


  void sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      await _chatService.SendMessage(receiverID, _messageController.text);
      _messageController.clear();

    }

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffffdd6),
      appBar: AppBar(
        title: Text(receiverEmail, style: const TextStyle(color: Colors.black)),
        backgroundColor: const Color(0xffc1fbb3),
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(child: _buildMessageList()),
          _buildUserInput(),
          SizedBox(height: 60)
        ],
      ),


    )
  }

  Widget _buildMessageList() {}
}
