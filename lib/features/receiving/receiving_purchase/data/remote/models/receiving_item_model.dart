// To parse this JSON data, do
//
//     final receivingItemsModel = receivingItemsModelFromJson(jsonString);

import 'dart:convert';

ReceivingItemsModel receivingItemsModelFromJson(String str) =>
    ReceivingItemsModel.fromJson(json.decode(str));

String receivingItemsModelToJson(ReceivingItemsModel data) =>
    json.encode(data.toJson());

class ReceivingItemsModel {
  int? id;
  List<ReceivingItem>? receivingItems;
  int? count;
  String? invoice;
  DateTime? invoiceDate;
  String? purchase;
  DateTime? supplyDueDate;
  String? supplier;
  bool? isReturn;
  bool? isApproved;

  ReceivingItemsModel({
    this.id,
    this.receivingItems,
    this.count,
    this.invoice,
    this.invoiceDate,
    this.purchase,
    this.supplyDueDate,
    this.supplier,
    this.isReturn,
    this.isApproved,
  });

  factory ReceivingItemsModel.fromJson(Map<String, dynamic> json) =>
      ReceivingItemsModel(
        id: json["id"],
        receivingItems:
            json["receiving_items"] == null
                ? []
                : List<ReceivingItem>.from(
                  json["receiving_items"]!.map(
                    (x) => ReceivingItem.fromJson(x),
                  ),
                ),
        count: json["count"],
        invoice: json["invoice"],
        invoiceDate: json["invoiceDate"],
        purchase: json["purchase"],
        supplyDueDate: json["supplyDueDate"],
        supplier: json["supplier"],
        isReturn: json["is_return"],
        isApproved: json["is_approved"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "receiving_items":
        receivingItems == null
            ? []
            : List<dynamic>.from(receivingItems!.map((x) => x.toJson())),
    "count": count,
    "invoice": invoice,
    "is_approved": isApproved,
  };
}

class ReceivingItem {
  int? id;
  Product? product;
  int? verifiedCount;
  int? count;
  int? unit;
  DateTime? expireDate;
  String? productInvoiceName;
  int? lotNumber;

  ReceivingItem({
    this.id,
    this.product,
    this.verifiedCount,
    this.count,
    this.unit,
    this.expireDate,
    this.productInvoiceName,
    this.lotNumber,
  });

  factory ReceivingItem.fromJson(Map<String, dynamic> json) => ReceivingItem(
    id: json["id"],
    product: json["product"] == null ? null : Product.fromJson(json["product"]),
    verifiedCount: json["verified_count"],
    count: json["count"],
    unit: json["unit"],
    expireDate:
        json["expire_date"] == null
            ? null
            : DateTime.parse(json["expire_date"]),
    productInvoiceName: json["product_invoice_name"],
    lotNumber: json["lot_number"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product": product?.toJson(),
    "verified_count": verifiedCount,
    "count": count,
    "unit": unit,
    "expire_date": expireDate?.toIso8601String(),
    "product_invoice_name": productInvoiceName,
    "lot_number": lotNumber,
  };
}

class Product {
  int? id;
  String? title;
  String? barcode;
  String? image;
  num? price;
  int? expireDays;

  Product({
    this.id,
    this.title,
    this.barcode,
    this.image,
    this.price,
    this.expireDays,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    title: json["title"],
    barcode: json["barcode"],
    image: json["image"],
    price: json["price"],
    expireDays: json["expire_days"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "barcode": barcode,
    "image": image,
    "price": price,
    "expire_days": expireDays,
  };
}
