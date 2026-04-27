
import 'package:chat_sus_algo/data/sources/chat_remote_data_source.dart';
import 'package:chat_sus_algo/domain/repositoriesDomain/chat_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRepositoryImpl implements ChatRepository{
  final ChatRemoteDataSource remote;

  ChatRepositoryImpl(this.remote);


  @override
  Stream<QuerySnapshot>getCommunityMessages() {
    return remote.getCommunityMessages();

  }

  @override
  Future<void> sendCommunityMessage(String message) {
    return remote.sendCommunityMessages(message);
  }

  @override
  Future<void> deleteCommunityMessages(String messageId) {
   return remote.deleteCommunityMessages(messageId);
  }

  @override
  Future<void> deleteMessage(String messageId) {
    throw UnimplementedError();
  }



}