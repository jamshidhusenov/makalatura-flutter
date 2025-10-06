import 'dart:convert';

List<ReceivingModel> receivingModelFromJson(String str) =>
    List<ReceivingModel>.from(
      json.decode(str).map((x) => ReceivingModel.fromJson(x)),
    );

String receivingModelToJson(List<ReceivingModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ReceivingModel {
  int? id;
  int? count;
  String? supplier;
  String? purchase;
  String? parent;
  DateTime? parentContractDate;
  DateTime? purchaseDate;
  String? invoice;
  DateTime? invoiceDate;
  bool? isReturn;
  bool? isDirect;
  String? origin;
  String? checkNumber;

  ReceivingModel({
    this.id,
    this.count,
    this.supplier,
    this.purchase,
    this.parent,
    this.parentContractDate,
    this.purchaseDate,
    this.invoice,
    this.invoiceDate,
    this.isReturn,
    this.isDirect,
    this.origin,
    this.checkNumber,
  });

  factory ReceivingModel.fromJson(Map<String, dynamic> json) => ReceivingModel(
    id: json["id"],
    count: json["count"],
    supplier: json["supplier"],
    purchase: json["purchase"],
    parent: json["parent"],
    parentContractDate:
        json["parent_contract_date"] == null
            ? null
            : DateTime.parse(json["parent_contract_date"]),
    purchaseDate:
        json["purchase_date"] == null
            ? null
            : DateTime.parse(json["purchase_date"]),
    invoice: json["invoice"],
    invoiceDate:
        json["invoice_date"] == null
            ? null
            : DateTime.parse(json["invoice_date"]),
    isReturn: json["is_return"],
    isDirect: json["is_direct"],
    origin: json["origin"],
    checkNumber: json["check_number"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "count": count,
    "supplier": supplier,
    "purchase": purchase,
    "parent": parent,
    "parent_contract_date":
        "${parentContractDate!.year.toString().padLeft(4, '0')}-${parentContractDate!.month.toString().padLeft(2, '0')}-${parentContractDate!.day.toString().padLeft(2, '0')}",
    "purchase_date": purchaseDate?.toIso8601String(),
    "invoice": invoice,
    "invoice_date": invoiceDate?.toIso8601String(),
    "is_return": isReturn,
    "is_direct": isDirect,
    "origin": origin,
    "check_number": checkNumber,
  };
}
