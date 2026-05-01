import 'package:chat_sus_algo/components/my_drawer.dart';
import 'package:chat_sus_algo/components/user_title.dart';
import 'package:chat_sus_algo/uipages/chat_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider.dart';
import '../services/auth/auth_service.dart';


class Homepage extends ConsumerStatefulWidget {
  const Homepage({super.key});

  @override
  ConsumerState<Homepage> createState() => _HomepageState();
}

class _HomepageState extends ConsumerState<Homepage> {
  final AuthService _authService = AuthService();

  void logout(){
    _authService.signOut();
  }
  
  @override
  Widget build(BuildContext context) {
    final userListAsync = ref.watch(userListProvider);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text("You: ${_authService.getCurrentUser()?.email ?? ''}"),
        backgroundColor: const Color(0xff8f77ab),
        centerTitle: true,
        actions: [
          IconButton(
              onPressed: logout,
              icon: const Icon(Icons.logout)
          ),
        ],
      ),
      drawer: MyDrawer(),
      body: userListAsync.when(
          data: (users) => ListView.builder(
            itemCount: users.length,
              itemBuilder: (context , index) {
              return _builderUserListItem(users[index], context);
              },
          ),
          error: (err, stack) => Center(child: Text("Error: $err")),
          loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
  Widget _builderUserListItem (
      Map<String, dynamic> userData, BuildContext context) {
    if (userData["email"] != _authService.getCurrentUser()?.email) {
      return UserTitle(
          text: userData["email"],
          onTap: () {
            Navigator.push(
                context,
              MaterialPageRoute(
                  builder: (context) => ChatPage(
                      receiverEmail: userData["email"],
                      receiverID: userData["uid"],
                  ),
              ),
            );
          },
      );

    }else {
      return Container();
    }
  }
}
