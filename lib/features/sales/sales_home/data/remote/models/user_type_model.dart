// To parse this JSON data, do
//
//     final userTypeModel = userTypeModelFromJson(jsonString);

import 'dart:convert';

List<UserTypeModel> userTypeModelFromJson(String str) =>
    List<UserTypeModel>.from(
        json.decode(str).map((x) => UserTypeModel.fromJson(x)));

String userTypeModelToJson(List<UserTypeModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UserTypeModel {
  int? id;
  String? title;

  UserTypeModel({
    this.id,
    this.title,
  });

  factory UserTypeModel.fromJson(Map<String, dynamic> json) => UserTypeModel(
        id: json["id"],
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
      };
}
