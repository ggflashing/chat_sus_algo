part of 'generated.dart';

class SendMessageToChatVariablesBuilder {
  String chatId;
  String content;

  final FirebaseDataConnect _dataConnect;
  SendMessageToChatVariablesBuilder(this._dataConnect, {required  this.chatId,required  this.content,});
  Deserializer<SendMessageToChatData> dataDeserializer = (dynamic json)  => SendMessageToChatData.fromJson(jsonDecode(json));
  Serializer<SendMessageToChatVariables> varsSerializer = (SendMessageToChatVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SendMessageToChatData, SendMessageToChatVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SendMessageToChatData, SendMessageToChatVariables> ref() {
    SendMessageToChatVariables vars= SendMessageToChatVariables(chatId: chatId,content: content,);
    return _dataConnect.mutation("SendMessageToChat", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SendMessageToChatMessageInsert {
  final String id;
  SendMessageToChatMessageInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendMessageToChatMessageInsert otherTyped = other as SendMessageToChatMessageInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SendMessageToChatMessageInsert({
    required this.id,
  });
}

@immutable
class SendMessageToChatData {
  final SendMessageToChatMessageInsert message_insert;
  SendMessageToChatData.fromJson(dynamic json):
  
  message_insert = SendMessageToChatMessageInsert.fromJson(json['message_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendMessageToChatData otherTyped = other as SendMessageToChatData;
    return message_insert == otherTyped.message_insert;
    
  }
  @override
  int get hashCode => message_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['message_insert'] = message_insert.toJson();
    return json;
  }

  SendMessageToChatData({
    required this.message_insert,
  });
}

@immutable
class SendMessageToChatVariables {
  final String chatId;
  final String content;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SendMessageToChatVariables.fromJson(Map<String, dynamic> json):
  
  chatId = nativeFromJson<String>(json['chatId']),
  content = nativeFromJson<String>(json['content']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendMessageToChatVariables otherTyped = other as SendMessageToChatVariables;
    return chatId == otherTyped.chatId && 
    content == otherTyped.content;
    
  }
  @override
  int get hashCode => Object.hashAll([chatId.hashCode, content.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['chatId'] = nativeToJson<String>(chatId);
    json['content'] = nativeToJson<String>(content);
    return json;
  }

  SendMessageToChatVariables({
    required this.chatId,
    required this.content,
  });
}

