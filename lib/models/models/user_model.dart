class UserModel {
  final String name;
  final String avatar;
  final String? publicKey;

  UserModel({
    required this.name,
    required this.avatar,
    this.publicKey,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'avatar': avatar,
    'publicKey': publicKey,
  };

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      avatar: json['avatar'] ?? '',
      publicKey: json['publicKey'],
    );
  }
}

class ChatRoom {
  final String user1;
  final String user2;

  ChatRoom({required this.user1, required this.user2});

  String get roomId {
    List<String> users = [user1, user2];
    users.sort();
    return users.join('_');
  }
}