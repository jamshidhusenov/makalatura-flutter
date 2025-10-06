// To parse this JSON data, do
//
//     final rsPickerModel = rsPickerModelFromJson(jsonString);

import 'dart:convert';

List<RsPickerModel> rsPickerModelFromJson(String str) =>
    List<RsPickerModel>.from(
        json.decode(str).map((x) => RsPickerModel.fromJson(x)));

String rsPickerModelToJson(List<RsPickerModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RsPickerModel {
  int? id;
  DateTime? createdAt;
  int? count;
  String? status;

  RsPickerModel({
    this.id,
    this.createdAt,
    this.count,
    this.status,
  });

  factory RsPickerModel.fromJson(Map<String, dynamic> json) => RsPickerModel(
        id: json["id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        count: json["count"],
        status: json["status_type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "created_at": createdAt?.toIso8601String(),
        "count": count,
        "status_type": status,
      };
}
