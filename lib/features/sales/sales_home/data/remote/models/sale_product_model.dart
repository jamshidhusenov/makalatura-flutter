// To parse this JSON data, do
//
//     final saleProductModel = saleProductModelFromJson(jsonString);

import 'dart:convert';

SaleProductModel saleProductModelFromJson(String str) =>
    SaleProductModel.fromJson(json.decode(str));

String saleProductModelToJson(SaleProductModel data) =>
    json.encode(data.toJson());

class SaleProductModel {
  int? id;
  Product? product;
  String? storageName;
  int? availableQuantity;
  int? reservedQuantity;
  int? currentQuantity;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? storage;
  int? stock;
  int? lotNumber;

  SaleProductModel({
    this.id,
    this.product,
    this.storageName,
    this.availableQuantity,
    this.reservedQuantity,
    this.currentQuantity,
    this.createdAt,
    this.updatedAt,
    this.storage,
    this.stock,
    this.lotNumber,
  });

  factory SaleProductModel.fromJson(Map<String, dynamic> json) =>
      SaleProductModel(
        id: json["id"],
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        storageName: json["storage_name"],
        availableQuantity: json["available_quantity"],
        reservedQuantity: json["reserved_quantity"],
        currentQuantity: json["current_quantity"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        storage: json["storage"],
        stock: json["stock"],
        lotNumber: json["lot_number"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product": product?.toJson(),
        "storage_name": storageName,
        "available_quantity": availableQuantity,
        "reserved_quantity": reservedQuantity,
        "current_quantity": currentQuantity,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "storage": storage,
        "stock": stock,
        "lot_number": lotNumber,
      };
}

class Product {
  int? id;
  String? title;
  String? barcode;
  String? image;
  double? price;
  double? salePrice;

  Product({
    this.id,
    this.title,
    this.barcode,
    this.image,
    this.price,
    this.salePrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        title: json["title"],
        barcode: json["barcode"],
        image: json["image"],
        price: json["price"],
        salePrice: json["sale_price"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "barcode": barcode,
        "image": image,
        "price": price,
        "sale_price": salePrice,
      };
}
