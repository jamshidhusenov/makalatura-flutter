// To parse this JSON data, do
//
//     final rsAllocationModel = rsAllocationModelFromJson(jsonString);

import 'dart:convert';

List<RsAllocationModel> rsAllocationModelFromJson(String str) =>
    List<RsAllocationModel>.from(
        json.decode(str).map((x) => RsAllocationModel.fromJson(x)));

String rsAllocationModelToJson(List<RsAllocationModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RsAllocationModel {
  int? id;
  int? count;
  String? supplier;
  String? contract;
  String? purchase;
  String? checkNumber;
  bool? isReturn;
  DateTime? contractDate;
  String? parent;
  DateTime? parentContractDate;
  DateTime? purchaseDate;
  String? invoice;
  DateTime? invoiceDate;

  RsAllocationModel({
    this.id,
    this.count,
    this.supplier,
    this.contract,
    this.purchase,
    this.checkNumber,
    this.isReturn,
    this.contractDate,
    this.parent,
    this.parentContractDate,
    this.purchaseDate,
    this.invoice,
    this.invoiceDate,
  });

  factory RsAllocationModel.fromJson(Map<String, dynamic> json) =>
      RsAllocationModel(
        id: json["id"],
        count: json["count"],
        supplier: json["supplier"],
        contract: json["contract"],
        purchase: json["purchase"],
        checkNumber: json["check_number"],
        isReturn: json["is_return"],
        contractDate: json["contract_date"] == null
            ? null
            : DateTime.parse(json["contract_date"]),
        parent: json["parent"],
        parentContractDate: json["parent_contract_date"] == null
            ? null
            : DateTime.parse(json["parent_contract_date"]),
        purchaseDate: json["purchase_date"] == null
            ? null
            : DateTime.parse(json["purchase_date"]),
        invoice: json["invoice"],
        invoiceDate: json["invoice_date"] == null
            ? null
            : DateTime.parse(json["invoice_date"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "count": count,
        "supplier": supplier,
        "contract": contract,
        "purchase": purchase,
        "check_number": checkNumber,
        "is_return": isReturn,
        "contract_date":
            "${contractDate!.year.toString().padLeft(4, '0')}-${contractDate!.month.toString().padLeft(2, '0')}-${contractDate!.day.toString().padLeft(2, '0')}",
        "parent": parent,
        "parent_contract_date":
            "${parentContractDate!.year.toString().padLeft(4, '0')}-${parentContractDate!.month.toString().padLeft(2, '0')}-${parentContractDate!.day.toString().padLeft(2, '0')}",
        "purchase_date": purchaseDate?.toIso8601String(),
        "invoice": invoice,
        "invoice_date": invoiceDate?.toIso8601String(),
      };
}
