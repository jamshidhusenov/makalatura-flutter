// To parse this JSON data, do
//
//     final storeAllocationModel = storeAllocationModelFromJson(jsonString);

import 'dart:convert';

List<StoreAllocationModel> storeAllocationModelFromJson(String str) => List<StoreAllocationModel>.from(json.decode(str).map((x) => StoreAllocationModel.fromJson(x)));

String storeAllocationModelToJson(List<StoreAllocationModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class StoreAllocationModel {
    int? id;
    String? destination;
    String? origin;
    DateTime? supplyDueDate;
    int? count;

    StoreAllocationModel({
        this.id,
        this.destination,
        this.origin,
        this.supplyDueDate,
        this.count,
    });

    factory StoreAllocationModel.fromJson(Map<String, dynamic> json) => StoreAllocationModel(
        id: json["id"],
        destination: json["destination"],
        origin: json["origin"],
        supplyDueDate: json["supply_due_date"] == null ? null : DateTime.parse(json["supply_due_date"]),
        count: json["count"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "destination": destination,
        "origin": origin,
        "supply_due_date": supplyDueDate?.toIso8601String(),
        "count": count,
    };
}
