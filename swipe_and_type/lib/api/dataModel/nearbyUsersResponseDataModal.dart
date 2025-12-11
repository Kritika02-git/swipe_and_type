// To parse this JSON data, do
//
//     final nearbyUsersResponseDataModal = nearbyUsersResponseDataModalFromJson(jsonString);

import 'dart:convert';

NearbyUsersResponseDataModal nearbyUsersResponseDataModalFromJson(String str) => NearbyUsersResponseDataModal.fromJson(json.decode(str));

String nearbyUsersResponseDataModalToJson(NearbyUsersResponseDataModal data) => json.encode(data.toJson());

class NearbyUsersResponseDataModal {
  String statusCode;
  String message;
  UserId userId;
  List<String> allUsers;

  NearbyUsersResponseDataModal({
    required this.statusCode,
    required this.message,
    required this.userId,
    required this.allUsers,
  });

  factory NearbyUsersResponseDataModal.fromJson(Map<String, dynamic> json) => NearbyUsersResponseDataModal(
    statusCode: json["status-code"],
    message: json["message"],
    userId: UserId.fromJson(json["userId"]),
    allUsers: List<String>.from(json["allUsers"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "status-code": statusCode,
    "message": message,
    "userId": userId.toJson(),
    "allUsers": List<dynamic>.from(allUsers.map((x) => x)),
  };
}

class UserId {
  String userId;
  List<String> preferredGender;
  String latitude;
  String longitude;

  UserId({
    required this.userId,
    required this.preferredGender,
    required this.latitude,
    required this.longitude,
  });

  factory UserId.fromJson(Map<String, dynamic> json) => UserId(
    userId: json["userId"],
    preferredGender: List<String>.from(json["preferredGender"].map((x) => x)),
    latitude: json["latitude"],
    longitude: json["longitude"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "preferredGender": List<dynamic>.from(preferredGender.map((x) => x)),
    "latitude": latitude,
    "longitude": longitude,
  };
}
