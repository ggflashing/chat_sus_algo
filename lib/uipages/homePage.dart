import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    final userListAsync = ref.watch(userListProvider)
    
    
    return const Placeholder();
  }
  
}
