// To parse this JSON data, do
//
//     final salesItemModel = salesItemModelFromJson(jsonString);

import 'dart:convert';

SalesItemModel salesItemModelFromJson(String str) =>
    SalesItemModel.fromJson(json.decode(str));

String salesItemModelToJson(SalesItemModel data) => json.encode(data.toJson());

class SalesItemModel {
  int? id;
  String? fiscalCheck;
  List<SaleOrderItem>? orderItems;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? status;
  String? checkNumber;
  String? totalPrice;
  int? client;
  int? userType;

  SalesItemModel({
    this.id,
    this.fiscalCheck,
    this.orderItems,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.checkNumber,
    this.totalPrice,
    this.client,
    this.userType,
  });

  factory SalesItemModel.fromJson(Map<String, dynamic> json) => SalesItemModel(
    id: json["id"],
    fiscalCheck: json["fiscal_check"],
    orderItems:
        json["order_items"] == null
            ? []
            : List<SaleOrderItem>.from(
              json["order_items"]!.map((x) => SaleOrderItem.fromJson(x)),
            ),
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
    "fiscal_check": fiscalCheck,
    
    "order_items":
        orderItems == null
            ? []
            : List<dynamic>.from(orderItems!.map((x) => x.toJson())),
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "status": status,
    "check_number": checkNumber,
    "total_price": totalPrice,
    "client": client,
    "user_type": userType,
  };
}

class SaleOrderItem {
  int? id;
  Product? product;
  String? storageItem;
  int? quantity;
  String? price;
  int? order;

  SaleOrderItem({
    this.id,
    this.product,
    this.storageItem,
    this.quantity,
    this.price,
    this.order,
  });

  factory SaleOrderItem.fromJson(Map<String, dynamic> json) => SaleOrderItem(
    id: json["id"],
    product: json["product"] == null ? null : Product.fromJson(json["product"]),
    storageItem: json["storage_item"],
    quantity: json["quantity"],
    price: json["price"],
    order: json["order"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product": product?.toJson(),
    "storage_item": storageItem,
    "quantity": quantity,
    "price": price,
    "order": order,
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
