// To parse this JSON data, do
//
//     final interestsDataModal = interestsDataModalFromJson(jsonString);

import 'dart:convert';

InterestsDataModal interestsDataModalFromJson(String str) => InterestsDataModal.fromJson(json.decode(str));

String interestsDataModalToJson(InterestsDataModal data) => json.encode(data.toJson());

class InterestsDataModal {
  List<dynamic> interests;

  InterestsDataModal({
    required this.interests,
  });

  factory InterestsDataModal.fromJson(Map<String, dynamic> json) => InterestsDataModal(
    interests: List<InterestsList>.from(json["Interests"].map((x) => InterestsList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "Interests": List<dynamic>.from(interests.map((x) => x.toJson())),
  };
}

class InterestsList {
  bool isSelected;
  String name;

  InterestsList({
    required this.isSelected,
    required this.name,
  });

  factory InterestsList.fromJson(Map<String, dynamic> json) => InterestsList(
    isSelected: json["isSelected"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "isSelected": isSelected,
    "name": name,
  };
}
