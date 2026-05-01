
import 'package:chat_sus_algo/domain/repositoriesDomain/chat_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CommunitiChatNotifier
extends StateNotifier<AsyncValue<List<QueryDocumentSnapshot>>> {
  final ChatRepository repo;
  CommunitiChatNotifier(this.repo) : super (const AsyncLoading()) {
    listenMessages();

  }

  void listenMessages() {
    repo.getCommunityMessages().listen((snapshot) {
      state = AsyncData(snapshot.docs);

    });

  }

}
