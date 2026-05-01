part of 'generated.dart';

class GetChatMessagesVariablesBuilder {
  String chatId;

  final FirebaseDataConnect _dataConnect;
  GetChatMessagesVariablesBuilder(this._dataConnect, {required  this.chatId,});
  Deserializer<GetChatMessagesData> dataDeserializer = (dynamic json)  => GetChatMessagesData.fromJson(jsonDecode(json));
  Serializer<GetChatMessagesVariables> varsSerializer = (GetChatMessagesVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetChatMessagesData, GetChatMessagesVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetChatMessagesData, GetChatMessagesVariables> ref() {
    GetChatMessagesVariables vars= GetChatMessagesVariables(chatId: chatId,);
    return _dataConnect.query("GetChatMessages", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetChatMessagesMessages {
  final String id;
  final String content;
  final Timestamp sentAt;
  final GetChatMessagesMessagesSender sender;
  GetChatMessagesMessages.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  content = nativeFromJson<String>(json['content']),
  sentAt = Timestamp.fromJson(json['sentAt']),
  sender = GetChatMessagesMessagesSender.fromJson(json['sender']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChatMessagesMessages otherTyped = other as GetChatMessagesMessages;
    return id == otherTyped.id && 
    content == otherTyped.content && 
    sentAt == otherTyped.sentAt && 
    sender == otherTyped.sender;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, content.hashCode, sentAt.hashCode, sender.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['content'] = nativeToJson<String>(content);
    json['sentAt'] = sentAt.toJson();
    json['sender'] = sender.toJson();
    return json;
  }

  GetChatMessagesMessages({
    required this.id,
    required this.content,
    required this.sentAt,
    required this.sender,
  });
}

@immutable
class GetChatMessagesMessagesSender {
  final String id;
  final String? displayName;
  final String username;
  GetChatMessagesMessagesSender.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  username = nativeFromJson<String>(json['username']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChatMessagesMessagesSender otherTyped = other as GetChatMessagesMessagesSender;
    return id == otherTyped.id && 
    displayName == otherTyped.displayName && 
    username == otherTyped.username;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, displayName.hashCode, username.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    if (displayName != null) {
      json['displayName'] = nativeToJson<String?>(displayName);
    }
    json['username'] = nativeToJson<String>(username);
    return json;
  }

  GetChatMessagesMessagesSender({
    required this.id,
    this.displayName,
    required this.username,
  });
}

@immutable
class GetChatMessagesData {
  final List<GetChatMessagesMessages> messages;
  GetChatMessagesData.fromJson(dynamic json):
  
  messages = (json['messages'] as List<dynamic>)
        .map((e) => GetChatMessagesMessages.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChatMessagesData otherTyped = other as GetChatMessagesData;
    return messages == otherTyped.messages;
    
  }
  @override
  int get hashCode => messages.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['messages'] = messages.map((e) => e.toJson()).toList();
    return json;
  }

  GetChatMessagesData({
    required this.messages,
  });
}

@immutable
class GetChatMessagesVariables {
  final String chatId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetChatMessagesVariables.fromJson(Map<String, dynamic> json):
  
  chatId = nativeFromJson<String>(json['chatId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChatMessagesVariables otherTyped = other as GetChatMessagesVariables;
    return chatId == otherTyped.chatId;
    
  }
  @override
  int get hashCode => chatId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['chatId'] = nativeToJson<String>(chatId);
    return json;
  }

  GetChatMessagesVariables({
    required this.chatId,
  });
}

