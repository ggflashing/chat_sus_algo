import 'dart:ui';

import 'package:chat_sus_algo/components/chat_bubble.dart';
import 'package:chat_sus_algo/components/my_textfield.dart';
import 'package:chat_sus_algo/services/auth/auth_service.dart';
import 'package:chat_sus_algo/states/chat_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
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


    );
  }

  Widget _buildMessageList() {
    String senderID = _authService.getCurrentUser()!.uid;
    return StreamBuilder(
        stream: _chatService.getMessages(receiverID, senderID),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Text("Error");
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Text("Loading..");
          }

          return ListView(
            children:
            snapshot.data!.docs.map((doc) =>
              _buildMessageItem(doc)).toList(),
          );
        },
    );
  }

  Widget _buildMessageItem(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    bool isCurrentUser = data['senderID'] == _authService.getCurrentUser()!.uid;
    var alignment =
        isCurrentUser ? Alignment.centerRight : Alignment.centerLeft;
    return Container(
      alignment: alignment,
      child: Column(
        crossAxisAlignment:
        isCurrentUser ? CrossAxisAlignment.end
        : CrossAxisAlignment.start,
        children: [
          ChatBubble(message: data["message"], isCurrentUser: isCurrentUser),
        ],
      ),
    );
  }

  Widget _buildUserInput() {
    return Padding(
        padding: const EdgeInsets.only(right: 8, left: 2, bottom: 30),
      child: Row(
        children: [
          Expanded(
              child: Padding(
                  padding: const EdgeInsets.all(12.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                  ),
                  child: MyTextField(
                      hintText: "Type a message here",
                      obscuretext: false,
                      controller: _messageController,
                  ),
                ),
              ),
          ),

          Container(
            decoration: const BoxDecoration(
              color: Color(0xffa282cb),
              shape: BoxShape.circle,
            ),
            margin: const EdgeInsets.only(right: 5),
            child: IconButton(
                onPressed: sendMessage,
                icon: const Icon(Icons.arrow_upward, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
