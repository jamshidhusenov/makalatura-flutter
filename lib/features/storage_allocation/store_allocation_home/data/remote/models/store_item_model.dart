// To parse this JSON data, do
//
//     final storeItemModel = storeItemModelFromJson(jsonString);

import 'dart:convert';

StoreItemModel storeItemModelFromJson(String str) =>
    StoreItemModel.fromJson(json.decode(str));

String storeItemModelToJson(StoreItemModel data) => json.encode(data.toJson());

class StoreItemModel {
  int? id;
  List<StockStorageInputAllocation>? stockStorageInputAllocation;
  String? statusType;
  DateTime? supplyDueDate;
  bool? inStock;
  int? destination;
  int? origin;

  StoreItemModel({
    this.id,
    this.stockStorageInputAllocation,
    this.statusType,
    this.supplyDueDate,
    this.inStock,
    this.destination,
    this.origin,
  });

  factory StoreItemModel.fromJson(Map<String, dynamic> json) => StoreItemModel(
        id: json["id"],
        stockStorageInputAllocation:
            json["stock_storage_input_allocation"] == null
                ? []
                : List<StockStorageInputAllocation>.from(
                    json["stock_storage_input_allocation"]!
                        .map((x) => StockStorageInputAllocation.fromJson(x))),
        statusType: json["status_type"],
        supplyDueDate: json["supply_due_date"] == null
            ? null
            : DateTime.parse(json["supply_due_date"]),
        inStock: json["in_stock"],
        destination: json["destination"],
        origin: json["origin"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "stock_storage_input_allocation": stockStorageInputAllocation == null
            ? []
            : List<dynamic>.from(
                stockStorageInputAllocation!.map((x) => x.toJson())),
        "status_type": statusType,
        "supply_due_date": supplyDueDate?.toIso8601String(),
        "in_stock": inStock,
        "destination": destination,
        "origin": origin,
      };
}

class StockStorageInputAllocation {
  int? id;
  String? storage;
  Product? product;
  String? uniqueCode;
  int? storageId;
  int? allocatedQuantity;
  String? status;
  DateTime? createdAt;
  int? receiving;
  int? storageItem;
  int? lotNumber;

  StockStorageInputAllocation({
    this.id,
    this.storage,
    this.product,
    this.uniqueCode,
    this.storageId,
    this.allocatedQuantity,
    this.status,
    this.createdAt,
    this.receiving,
    this.storageItem,
    this.lotNumber,
  });

  factory StockStorageInputAllocation.fromJson(Map<String, dynamic> json) =>
      StockStorageInputAllocation(
        id: json["id"],
        storage: json["storage"],
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        uniqueCode: json["unique_code"],
        storageId: json["storage_id"],
        allocatedQuantity: json["allocated_quantity"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        receiving: json["receiving"],
        storageItem: json["storage_item"],
        lotNumber: json["lot_number"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "storage": storage,
        "product": product?.toJson(),
        "unique_code": uniqueCode,
        "storage_id": storageId,
        "allocated_quantity": allocatedQuantity,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "receiving": receiving,
        "storage_item": storageItem,
        "lot_number": lotNumber,
      };
}

class Product {
  int? id;
  String? title;
  String? barcode;
  String? image;
  num? price;
  num? salePrice;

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
