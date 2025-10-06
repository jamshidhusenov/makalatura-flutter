// To parse this JSON data, do
//
//     final rsReceivingModel = rsReceivingModelFromJson(jsonString);

import 'dart:convert';

RsReceivingModel rsReceivingModelFromJson(String str) =>
    RsReceivingModel.fromJson(json.decode(str));

String rsReceivingModelToJson(RsReceivingModel data) =>
    json.encode(data.toJson());

class RsReceivingModel {
  int? id;
  List<ReceivingItem>? receivingItems;
  int? count;
  String? supplier;
  String? contract;
  String? purchase;
  DateTime? contractDate;
  String? parent;
  DateTime? parentContractDate;
  String? invoice;
  DateTime? invoiceDate;
  String? statusType;
  DateTime? supplyDueDate;
  bool? inStock;
  String? driverCarNumber;
  String? driverFullName;
  String? driverCarImage;
  String? driverIdImage;
  String? comment;
  int? destination;
  int? origin;

  RsReceivingModel({
    this.id,
    this.receivingItems,
    this.count,
    this.supplier,
    this.contract,
    this.purchase,
    this.contractDate,
    this.parent,
    this.parentContractDate,
    this.invoice,
    this.invoiceDate,
    this.statusType,
    this.supplyDueDate,
    this.inStock,
    this.driverCarNumber,
    this.driverFullName,
    this.driverCarImage,
    this.driverIdImage,
    this.comment,
    this.destination,
    this.origin,
  });

  factory RsReceivingModel.fromJson(Map<String, dynamic> json) =>
      RsReceivingModel(
        id: json["id"],
        receivingItems: json["receiving_items"] == null
            ? []
            : List<ReceivingItem>.from(
                json["receiving_items"]!.map((x) => ReceivingItem.fromJson(x))),
        count: json["count"],
        supplier: json["supplier"],
        contract: json["contract"],
        purchase: json["purchase"],
        contractDate: json["contract_date"] == null
            ? null
            : DateTime.parse(json["contract_date"]),
        parent: json["parent"],
        parentContractDate: json["parent_contract_date"] == null
            ? null
            : DateTime.parse(json["parent_contract_date"]),
        invoice: json["invoice"],
        invoiceDate: json["invoice_date"] == null
            ? null
            : DateTime.parse(json["invoice_date"]),
        statusType: json["status_type"],
        supplyDueDate: json["supply_due_date"] == null
            ? null
            : DateTime.parse(json["supply_due_date"]),
        inStock: json["in_stock"],
        driverCarNumber: json["driver_car_number"],
        driverFullName: json["driver_full_name"],
        driverCarImage: json["driver_car_image"],
        driverIdImage: json["driver_id_image"],
        comment: json["comment"],
        destination: json["destination"],
        origin: json["origin"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "receiving_items": receivingItems == null
            ? []
            : List<dynamic>.from(receivingItems!.map((x) => x.toJson())),
        "count": count,
        "supplier": supplier,
        "contract": contract,
        "purchase": purchase,
        "contract_date":
            "${contractDate!.year.toString().padLeft(4, '0')}-${contractDate!.month.toString().padLeft(2, '0')}-${contractDate!.day.toString().padLeft(2, '0')}",
        "parent": parent,
        "parent_contract_date":
            "${parentContractDate!.year.toString().padLeft(4, '0')}-${parentContractDate!.month.toString().padLeft(2, '0')}-${parentContractDate!.day.toString().padLeft(2, '0')}",
        "invoice": invoice,
        "invoice_date": invoiceDate?.toIso8601String(),
        "status_type": statusType,
        "supply_due_date": supplyDueDate?.toIso8601String(),
        "in_stock": inStock,
        "driver_car_number": driverCarNumber,
        "driver_full_name": driverFullName,
        "driver_car_image": driverCarImage,
        "driver_id_image": driverIdImage,
        "comment": comment,
        "destination": destination,
        "origin": origin,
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
  String? storageName;

  ReceivingItem({
    this.id,
    this.product,
    this.verifiedCount,
    this.count,
    this.unit,
    this.expireDate,
    this.productInvoiceName,
    this.lotNumber,
    this.storageName,
  });

  factory ReceivingItem.fromJson(Map<String, dynamic> json) => ReceivingItem(
        id: json["id"],
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        verifiedCount: json["verified_count"],
        count: json["count"],
        unit: json["unit"],
        expireDate: json["expire_date"] == null
            ? null
            : DateTime.parse(json["expire_date"]),
        productInvoiceName: json["product_invoice_name"],
        lotNumber: json["lot_number"],
        storageName: json["storage_name"],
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
        "storage_name": storageName,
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
        price: json["price"]?.toDouble(),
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
