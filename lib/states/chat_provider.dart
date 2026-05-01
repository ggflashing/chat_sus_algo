
import 'package:chat_sus_algo/data/repositoriesData/chat_repository_impl.dart';
import 'package:chat_sus_algo/data/sources/chat_remote_data_source.dart';
import 'package:chat_sus_algo/domain/repositoriesDomain/chat_repository.dart';
import 'package:chat_sus_algo/states/all_members_state_modifier.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(ChatRemoteDataSource());

});

final communityChatProvider =
    StateNotifierProvider<CommunitiChatNotifier,
   AsyncValue<List<QueryDocumentSnapshot>>>((ref) {
     final repo = ref.watch(chatRepositoryProvider);
     return CommunitiChatNotifier(repo);

    });
