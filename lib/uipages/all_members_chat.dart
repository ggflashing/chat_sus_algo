

import 'package:chat_sus_algo/components/chat_bubble.dart';
import 'package:chat_sus_algo/components/my_textfield.dart';
import 'package:chat_sus_algo/services/auth/auth_service.dart';
import 'package:chat_sus_algo/states/chat_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AllMembersChat extends ConsumerStatefulWidget {
  const AllMembersChat({super.key});

  @override
  ConsumerState<AllMembersChat> createState() => _AllMembersChatState();
}

class _AllMembersChatState extends ConsumerState<AllMembersChat> {

  late TextEditingController _messageController;
  final AuthService _authService = AuthService();
  bool isAdmin = false;



  @override
  void initState() {
    _messageController = new TextEditingController();
    checkAdmin();
  }

  Future<void> checkAdmin() async {
    isAdmin = await _authService.isAdmin();
    setState(() {});
    isAdmin = true;
}


  @override
  Widget build(BuildContext context) {

    final state = ref.watch(communityChatProvider);
    final chatRepository = ref.read(chatRepositoryProvider);

    return Scaffold(
      backgroundColor: Color(0xffabdcf3),
      appBar: AppBar(
        title: const Text("Community Wall"),
        actions: [
          IconButton(
              onPressed: _authService.signOut,
              icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
              child: state.when(
                  error: (e, _) => const Text("Error"),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  data: (docs) {
                    return ListView(
                      children: docs
                      .map((doc) => _buildItem(doc, chatRepository))
                          .toList(),
                    );
                  },
              ),
          ),
          _buildInput(chatRepository),
        ],
      ),
    );
  }

  Widget _buildItem (QueryDocumentSnapshot doc, chatRepository) {
    final data = doc.data() as Map<String, dynamic>;
    final senderID = data['senderID'];
    final isLegalCurrentUser = senderID == _authService.getCurrentUser()?.uid;
    return GestureDetector(
      onLongPress: () async {
        if (isLegalCurrentUser || isAdmin) {
          await chatRepository.deleteCommunityMessage(doc.id);

        }
      },

      child: Column(
        crossAxisAlignment:
        isLegalCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(data['senderEmail'], style: TextStyle(color: Colors.green)),
          ChatBubble(
              message: data['message'],
              isCurrentUser: isLegalCurrentUser,
          ),
        ],
      ),
    );
  }

  Widget _buildInput(chatRepository) {
    return Padding(
        padding: const EdgeInsets.only(right: 8, left: 2, bottom: 30),
      child: Row(
        children: [
          Expanded(
              child: MyTextField(
                  hintText: "Share...",
                  obscuretext: false,
                  controller: _messageController,
              ),
          ),

          IconButton(
              onPressed: () async {
                if (_messageController.text.isNotEmpty ) {
                  await chatRepository
                      .sendCommunityMessage(_messageController.text);
                  _messageController.clear();
                }
              },
              icon: const Icon(Icons.send),
          ),
          SizedBox(height: 90),
        ],
      ),
    );
  }
}



