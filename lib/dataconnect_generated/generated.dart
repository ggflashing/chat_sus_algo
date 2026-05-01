library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_user.dart';

part 'get_my_profile.dart';

part 'send_message_to_chat.dart';

part 'get_chat_messages.dart';







class ExampleConnector {
  
  
  CreateUserVariablesBuilder createUser ({required String username, required String email, required String passwordHash, required Timestamp createdAt, }) {
    return CreateUserVariablesBuilder(dataConnect, username: username,email: email,passwordHash: passwordHash,createdAt: createdAt,);
  }
  
  
  GetMyProfileVariablesBuilder getMyProfile () {
    return GetMyProfileVariablesBuilder(dataConnect, );
  }
  
  
  SendMessageToChatVariablesBuilder sendMessageToChat ({required String chatId, required String content, }) {
    return SendMessageToChatVariablesBuilder(dataConnect, chatId: chatId,content: content,);
  }
  
  
  GetChatMessagesVariablesBuilder getChatMessages ({required String chatId, }) {
    return GetChatMessagesVariablesBuilder(dataConnect, chatId: chatId,);
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-east4',
    'example',
    'chatsusalgo',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    
    CacheSettings cacheSettings = CacheSettings(
      maxAge: Duration(milliseconds:0),
      storage: CacheStorage.persistent,
    );
    
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            
            cacheSettings: cacheSettings,
            
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
