// To parse this JSON data, do
//
//     final storeManagerData = storeManagerDataFromJson(jsonString);

import 'dart:convert';

StoreManagerData storeManagerDataFromJson(String str) => StoreManagerData.fromJson(json.decode(str));

String storeManagerDataToJson(StoreManagerData data) => json.encode(data.toJson());

// Bu uslub judayam custom model
// qanaqadir generator model ishlatin
// Freezed yoki BuiltValue ga o'xshagan

class StoreManagerData {
  Assembly? employees;
  Assembly? assembly;
  Assembly? couriers;
  Assembly? receiving;
  Assembly? cassa;
  Assembly? storeManagerDataReturn;

  StoreManagerData({
    this.employees,
    this.assembly,
    this.couriers,
    this.receiving,
    this.cassa,
    this.storeManagerDataReturn,
  });

  factory StoreManagerData.fromJson(Map<String, dynamic> json) => StoreManagerData(
    employees: json["Employees"] == null ? null : Assembly.fromJson(json["Employees"]),
    assembly: json["Assembly"] == null ? null : Assembly.fromJson(json["Assembly"]),
    couriers: json["Couriers"] == null ? null : Assembly.fromJson(json["Couriers"]),
    receiving: json["Receiving"] == null ? null : Assembly.fromJson(json["Receiving"]),
    cassa: json["Cassa"] == null ? null : Assembly.fromJson(json["Cassa"]),
    storeManagerDataReturn: json["Return"] == null ? null : Assembly.fromJson(json["Return"]),
  );

  Map<String, dynamic> toJson() => {
    "Employees": employees?.toJson(),
    "Assembly": assembly?.toJson(),
    "Couriers": couriers?.toJson(),
    "Receiving": receiving?.toJson(),
    "Cassa": cassa?.toJson(),
    "Return": storeManagerDataReturn?.toJson(),
  };
}

class Assembly {
  String? name;
  List<ListItem>? listItems;

  Assembly({
    this.name,
    this.listItems,
  });

  factory Assembly.fromJson(Map<String, dynamic> json) => Assembly(
    name: json["name"],
    listItems: json["list_items"] == null ? [] : List<ListItem>.from(json["list_items"]!.map((x) => ListItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "list_items": listItems == null ? [] : List<dynamic>.from(listItems!.map((x) => x.toJson())),
  };
}

class ListItem {
  String? title;
  num? count;

  ListItem({
    this.title,
    this.count,
  });

  factory ListItem.fromJson(Map<String, dynamic> json) => ListItem(
    title: json["title"],
    count: json["count"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "count": count,
  };
}
