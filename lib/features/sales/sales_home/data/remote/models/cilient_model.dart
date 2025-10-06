// To parse this JSON data, do
//
//     final clientModel = clientModelFromJson(jsonString);

import 'dart:convert';

ClientModel clientModelFromJson(String str) =>
    ClientModel.fromJson(json.decode(str));

String clientModelToJson(ClientModel data) => json.encode(data.toJson());

class ClientModel {
  int? page;
  int? count;
  int? totalPages;
  List<Result>? results;

  ClientModel({
    this.page,
    this.count,
    this.totalPages,
    this.results,
  });

  factory ClientModel.fromJson(Map<String, dynamic> json) => ClientModel(
        page: json["page"],
        count: json["count"],
        totalPages: json["total_pages"],
        results: json["results"] == null
            ? []
            : List<Result>.from(
                json["results"]!.map((x) => Result.fromJson(x))),
      );

  ClientModel copyWith({
    int? page,
    int? count,
    int? totalPages,
    List<Result>? results,
  }) =>
      ClientModel(
        page: page ?? this.page,
        count: count ?? this.count,
        totalPages: totalPages ?? this.totalPages,
        results: results ?? this.results,
      );

  Map<String, dynamic> toJson() => {
        "page": page,
        "count": count,
        "total_pages": totalPages,
        "results": results == null
            ? []
            : List<dynamic>.from(results!.map((x) => x.toJson())),
      };
}

class Result {
  int? id;
  String? fullName;
  String? phoneNumber;

  Result({
    this.id,
    this.fullName,
    this.phoneNumber,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        fullName: json["full_name"],
        phoneNumber: json["phone_number"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "full_name": fullName,
        "phone_number": phoneNumber,
      };
}
