// To parse this JSON data, do
//
//     final userApi = userApiFromJson(jsonString);

import 'dart:convert';

User userApiFromJson(String str) => User.fromJson(json.decode(str));

String userApiToJson(User data) => json.encode(data.toJson());

class User {
  User({
    required this.user,
    required this.accessToken,
    required this.tokenType,
    required this.ttl,
  });

  UserData user;
  String accessToken;
  String tokenType;
  int ttl;

  factory User.fromJson(Map<String, dynamic> json) => User(
    user: UserData.fromJson(json["user"]),
    accessToken: json["access_token"],
    tokenType: json["token_type"],
    ttl: json["ttl"],
  );

  Map<String, dynamic> toJson() => {
    "user": user.toJson(),
    "access_token": accessToken,
    "token_type": tokenType,
    "ttl": ttl,
  };
}

class UserData {
  UserData({
    required this.id,
    required this.name,
    required this.email,
    required this.emailVerifiedAt,
    required this.active,
    required this.role,
    required this.rememberToken,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;
  String name;
  String email;
  DateTime emailVerifiedAt;
  int active;
  String role;
  dynamic rememberToken;
  DateTime createdAt;
  DateTime updatedAt;

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    emailVerifiedAt: DateTime.parse(json["email_verified_at"]),
    active: json["active"],
    role: json["role"],
    rememberToken: json["remember_token"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "email_verified_at": emailVerifiedAt.toIso8601String(),
    "active": active,
    "role": role,
    "remember_token": rememberToken,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
