// To parse this JSON data, do
//
//     final rsBarcodeModel = rsBarcodeModelFromJson(jsonString);

import 'dart:convert';

RsBarcodeModel rsBarcodeModelFromJson(String str) => RsBarcodeModel.fromJson(json.decode(str));

String rsBarcodeModelToJson(RsBarcodeModel data) => json.encode(data.toJson());

class RsBarcodeModel {
    int? id;
    String? fullName;
    int? uniqueCode;
    String? block;
    int? zone;
    String? row;
    int? shelf;
    num? width;
    num? length;
    num? height;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? warehouse;
    int? type;

    RsBarcodeModel({
        this.id,
        this.fullName,
        this.uniqueCode,
        this.block,
        this.zone,
        this.row,
        this.shelf,
        this.width,
        this.length,
        this.height,
        this.createdAt,
        this.updatedAt,
        this.warehouse,
        this.type,
    });

    factory RsBarcodeModel.fromJson(Map<String, dynamic> json) => RsBarcodeModel(
        id: json["id"],
        fullName: json["full_name"],
        uniqueCode: json["unique_code"],
        block: json["block"],
        zone: json["zone"],
        row: json["row"],
        shelf: json["shelf"],
        width: json["width"],
        length: json["length"],
        height: json["height"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        warehouse: json["warehouse"],
        type: json["type"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "full_name": fullName,
        "unique_code": uniqueCode,
        "block": block,
        "zone": zone,
        "row": row,
        "shelf": shelf,
        "width": width,
        "length": length,
        "height": height,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "warehouse": warehouse,
        "type": type,
    };
}
