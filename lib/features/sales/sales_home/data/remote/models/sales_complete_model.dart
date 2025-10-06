// To parse this JSON data, do
//
//     final salesCompleteModel = salesCompleteModelFromJson(jsonString);

import 'dart:convert';

SalesCompleteModel salesCompleteModelFromJson(String str) =>
    SalesCompleteModel.fromJson(json.decode(str));

String salesCompleteModelToJson(SalesCompleteModel data) =>
    json.encode(data.toJson());

class SalesCompleteModel {
  int? id;
  String? clientPhone;
  String? clientName;
  String? userTypeName;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? status;
  String? checkNumber;
  String? totalPrice;
  int? client;
  int? userType;

  SalesCompleteModel({
    this.id,
    this.clientPhone,
    this.clientName,
    this.userTypeName,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.checkNumber,
    this.totalPrice,
    this.client,
    this.userType,
  });

  factory SalesCompleteModel.fromJson(
    Map<String, dynamic> json,
  ) => SalesCompleteModel(
    id: json["id"],
    clientPhone: json["client_phone"],
    clientName: json["client_name"],
    userTypeName: json["user_type_name"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    status: json["status"],
    checkNumber: json["check_number"],
    totalPrice: json["total_price"],
    client: json["client"],
    userType: json["user_type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "client_phone": clientPhone,
    "client_name": clientName,
    "user_type_name": userTypeName,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "status": status,
    "check_number": checkNumber,
    "total_price": totalPrice,
    "client": client,
    "user_type": userType,
  };
}
