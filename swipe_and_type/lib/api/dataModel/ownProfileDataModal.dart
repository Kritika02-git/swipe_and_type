// To parse this JSON data, do
//
//     final ownProfileDataModal = ownProfileDataModalFromJson(jsonString);

import 'dart:convert';

OwnProfileDataModal ownProfileDataModalFromJson(String str) => OwnProfileDataModal.fromJson(json.decode(str));

String ownProfileDataModalToJson(OwnProfileDataModal data) => json.encode(data.toJson());

class OwnProfileDataModal {
  double? latitude;
  double? longitude;
  String? userId;
  String? gender;
  String? imageUrl;
  List<dynamic> onboarding;
  String? Bio;
  String? dateOfBirth;
  String email;
  int? age;
  String? username;
  var height;
  List<dynamic>? idsLiked;
  List<dynamic>? idsSuperLiked;
  List<dynamic>? matchedUsers;
  List<dynamic> Passion;
  List<dynamic> preferredGender;

  OwnProfileDataModal({
    required this.gender,
    required this.imageUrl,
    required this.onboarding,
    required this.Bio,
    required this.dateOfBirth,
    required this.email,
    required this.age,
    required this.username,
    required this.height,
    required this.Passion,
    required this.preferredGender,
    required this.userId,
    required this.latitude,
    required this.longitude,
    this.idsSuperLiked,
    this.idsLiked,
    this.matchedUsers
  });

  factory OwnProfileDataModal.fromJson(Map<String, dynamic> json) => OwnProfileDataModal(
    idsLiked: List<String>.from(json["like"].map((x) => x)),
    idsSuperLiked: List<String>.from(json["superLike"].map((x) => x)),
    matchedUsers: List<String>.from(json["matched"].map((x) => x)),
    gender: json["gender"],
    imageUrl: json["image_url"],
    onboarding: List<bool>.from(json["onboarding"].map((x) => x)),
    Passion: List<String>.from(json["Passion"].map((x) => x)),
    preferredGender: List<String>.from(json["preferredGender"].map((x) => x)),
    Bio: json["Bio"],
    dateOfBirth: json["Date of Birth"],
    email: json["email"],
    age: json["age"],
    username: json["username"],
    height: json["height"],
    userId: json['userId'], latitude: json['latitude'], longitude: json['longitude']
  );

  Map<String, dynamic> toJson() => {
    "like": idsLiked,
    "matched": matchedUsers,
    "superLike": idsSuperLiked,
    "latitude": latitude,
    "longitude": longitude,
    "gender": gender,
    "image_url": imageUrl,
    "onboarding": List<dynamic>.from(onboarding.map((x) => x)),
    "Bio": Bio,
    //"Date of Birth": "${dateOfBirth.year.toString().padLeft(4, '0')}-${dateOfBirth.month.toString().padLeft(2, '0')}-${dateOfBirth.day.toString().padLeft(2, '0')}",
    "email": email,
    "age": age,
    "userId": userId,
    "username": username,
    "height": height,
    "Passion": List<dynamic>.from(Passion.map((x) => x)),
    "preferredGender": List<dynamic>.from(preferredGender.map((x) => x)),
  };
}
