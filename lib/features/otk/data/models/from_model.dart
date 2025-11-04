// To parse this JSON data, do
//
//     final fromModel = fromModelFromJson(jsonString);

import 'dart:convert';

List<FromModel> fromModelFromJson(String str) => List<FromModel>.from(json.decode(str).map((x) => FromModel.fromJson(x)));

String fromModelToJson(List<FromModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FromModel {
    int? id;
    String? name;

    FromModel({
        this.id,
        this.name,
    });

    FromModel copyWith({
        int? id,
        String? name,
    }) => 
        FromModel(
            id: id ?? this.id,
            name: name ?? this.name,
        );

    factory FromModel.fromJson(Map<String, dynamic> json) => FromModel(
        id: json["id"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
    };
}
