
import 'package:chat_sus_algo/services/auth/auth_service.dart';
import 'package:chat_sus_algo/uipages/all_members_chat.dart';
import 'package:chat_sus_algo/uipages/settings_page.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  MyDrawer({super.key});
  final auth = AuthService();

  void logout() {
    auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.onPrimary,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              const DrawerHeader(
                  child: Center(
                    child: Icon(
                      Icons.message,
                      color: Color(0xff640f9b),
                      size: 56,
                    ),
                  ),
              ),

              Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  title: const Text("INDIVIDUAL CHAT"),
                  leading: const Icon(Icons.home, color: Color(0xff640f9b)),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  title:const Text("COMMUNITY WALL"),
                  leading: const Icon(Icons.group, color: Color(0xff640f9b)),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AllMembersChat()),
                    );
                  },
                ),
              ),
              Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  title: const Text("S E T T I N G S"),
                  leading: const Icon(Icons.settings, color: Color(0xff640f9b)),
                  onTap: () {
                    Navigator.push(
                        context,
                      MaterialPageRoute(
                          builder: (context) => const SettingsPage(),
                      ),
                    );
                  },
                ),
              )
            ],
          ),

          Padding(
              padding: const EdgeInsets.only(left: 25.0, bottom: 140),
            child: ListTile(
              title: const Text("L O G O U T"),
              leading: const Icon(Icons.logout, color: Color(0xff640f9b)),
              onTap: logout,
            ),

          ),
        ],
      ),
    );
  }
}

