// To parse this JSON data, do
//
//     final rsPickerItemModel = rsPickerItemModelFromJson(jsonString);

import 'dart:convert';

RsPickerItemModel rsPickerItemModelFromJson(String str) =>
    RsPickerItemModel.fromJson(json.decode(str));

String rsPickerItemModelToJson(RsPickerItemModel data) =>
    json.encode(data.toJson());

class RsPickerItemModel {
  int? id;
  List<RcCollectionItem>? rcCollectionItems;
  String? statusDelivery;
  DateTime? createdAt;
  int? checkNumber;
  int? worker;
  String? destination;
  String? origin;

  RsPickerItemModel({
    this.id,
    this.rcCollectionItems,
    this.statusDelivery,
    this.createdAt,
    this.checkNumber,
    this.worker,
    this.destination,
    this.origin,
  });

  factory RsPickerItemModel.fromJson(Map<String, dynamic> json) =>
      RsPickerItemModel(
        id: json["id"],
        rcCollectionItems:
            json["rc_collection_items"] == null
                ? []
                : List<RcCollectionItem>.from(
                  json["rc_collection_items"]!.map(
                    (x) => RcCollectionItem.fromJson(x),
                  ),
                ),
        statusDelivery: json["status_delivery"],
        createdAt:
            json["created_at"] == null
                ? null
                : DateTime.parse(json["created_at"]),
        checkNumber: json["check_number"],
        worker: json["worker"],
        destination: json["destination"],
        origin: json["origin"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rc_collection_items":
        rcCollectionItems == null
            ? []
            : List<dynamic>.from(rcCollectionItems!.map((x) => x.toJson())),
    "status_delivery": statusDelivery,
    "created_at": createdAt?.toIso8601String(),
    "check_number": checkNumber,
    "worker": worker,
    "destination": destination,
    "origin": origin,
  };
}

class RcCollectionItem {
  int? id;
  String? storage;
  DateTime? expireDate;
  String? uniqueCode;
  Product? product;
  int? count;
  int? verifiedCount;
  String? status;
  int? collection;
  int? storageItem;
  int? unit;
  int? lotNumber;

  RcCollectionItem({
    this.id,
    this.storage,
    this.expireDate,
    this.uniqueCode,
    this.product,
    this.count,
    this.verifiedCount,
    this.status,
    this.collection,
    this.storageItem,
    this.unit,
    this.lotNumber,
  });

  factory RcCollectionItem.fromJson(Map<String, dynamic> json) =>
      RcCollectionItem(
        id: json["id"],
        storage: json["storage"],
        expireDate:
            json["expire_date"] == null
                ? null
                : DateTime.parse(json["expire_date"]),
        uniqueCode: json["unique_code"],
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        count: json["count"],
        verifiedCount: json["verified_count"],
        status: json["status"],
        collection: json["collection"],
        storageItem: json["storage_item"],
        unit: json["unit"],
        lotNumber: json["lot_number"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "storage": storage,
    "expire_date": expireDate?.toIso8601String(),
    "unique_code": uniqueCode,
    "product": product?.toJson(),
    "count": count,
    "verified_count": verifiedCount,
    "status": status,
    "collection": collection,
    "storage_item": storageItem,
    "unit": unit,
    "lot_number": lotNumber,
  };
}

class Product {
  int? id;
  String? title;
  dynamic image;
  int? price;
  String? salePrice;
  String? barcode;

  Product({
    this.id,
    this.title,
    this.image,
    this.price,
    this.salePrice,
    this.barcode,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    title: json["title"],
    image: json["image"],
    price: json["price"],
    salePrice: json["sale_price"],
    barcode: json["barcode"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "image": image,
    "price": price,
    "sale_price": salePrice,
    "barcode": barcode,
  };
}
