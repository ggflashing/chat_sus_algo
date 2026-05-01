part of 'generated.dart';

class GetMyProfileVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetMyProfileVariablesBuilder(this._dataConnect, );
  Deserializer<GetMyProfileData> dataDeserializer = (dynamic json)  => GetMyProfileData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetMyProfileData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetMyProfileData, void> ref() {
    
    return _dataConnect.query("GetMyProfile", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetMyProfileUser {
  final String id;
  final String username;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final Timestamp? lastOnline;
  GetMyProfileUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  username = nativeFromJson<String>(json['username']),
  email = nativeFromJson<String>(json['email']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  photoUrl = json['photoUrl'] == null ? null : nativeFromJson<String>(json['photoUrl']),
  lastOnline = json['lastOnline'] == null ? null : Timestamp.fromJson(json['lastOnline']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyProfileUser otherTyped = other as GetMyProfileUser;
    return id == otherTyped.id && 
    username == otherTyped.username && 
    email == otherTyped.email && 
    displayName == otherTyped.displayName && 
    photoUrl == otherTyped.photoUrl && 
    lastOnline == otherTyped.lastOnline;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, username.hashCode, email.hashCode, displayName.hashCode, photoUrl.hashCode, lastOnline.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['username'] = nativeToJson<String>(username);
    json['email'] = nativeToJson<String>(email);
    if (displayName != null) {
      json['displayName'] = nativeToJson<String?>(displayName);
    }
    if (photoUrl != null) {
      json['photoUrl'] = nativeToJson<String?>(photoUrl);
    }
    if (lastOnline != null) {
      json['lastOnline'] = lastOnline!.toJson();
    }
    return json;
  }

  GetMyProfileUser({
    required this.id,
    required this.username,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.lastOnline,
  });
}

@immutable
class GetMyProfileData {
  final GetMyProfileUser? user;
  GetMyProfileData.fromJson(dynamic json):
  
  user = json['user'] == null ? null : GetMyProfileUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyProfileData otherTyped = other as GetMyProfileData;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user != null) {
      json['user'] = user!.toJson();
    }
    return json;
  }

  GetMyProfileData({
    this.user,
  });
}

