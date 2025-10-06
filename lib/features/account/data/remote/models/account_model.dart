// To parse this JSON data, do
//
//     final accauntModel = accauntModelFromJson(jsonString);

import 'dart:convert';

AccauntModel accauntModelFromJson(String str) =>
    AccauntModel.fromJson(json.decode(str));

String accauntModelToJson(AccauntModel data) => json.encode(data.toJson());

class AccauntModel {
  String? id;
  String? firstName;
  String? lastName;
  String? image;
  String? warehouse;
  String? phoneNumber;
  bool? isActiveWorker;
  Card? card;
  String? managerName;

  AccauntModel({
    this.id,
    this.firstName,
    this.lastName,
    this.image,
    this.warehouse,
    this.phoneNumber,
    this.isActiveWorker,
    this.card,
    this.managerName,
  });

  factory AccauntModel.fromJson(Map<String, dynamic> json) => AccauntModel(
        id: json["uuid"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        image: json["image"],
        warehouse: json["warehouse"],
        phoneNumber: json["phone_number"],
        isActiveWorker: json["is_active_worker"],
        card: json["card"] == null ? null : Card.fromJson(json["card"]),
        managerName: json["manager_name"],
      );

  Map<String, dynamic> toJson() => {
        "uuid": id,
        "first_name": firstName,
        "last_name": lastName,
        "image": image,
        "warehouse": warehouse,
        "phone_number": phoneNumber,
        "is_active_worker": isActiveWorker,
        "card": card?.toJson(),
        "manager_name": managerName,
      };
}

class Card {
  String? cardNumber;
  String? cardType;
  String? fullName;
  double? balance;
  String? expireDate;

  Card({
    this.cardNumber,
    this.cardType,
    this.fullName,
    this.balance,
    this.expireDate,
  });

  factory Card.fromJson(Map<String, dynamic> json) => Card(
        cardNumber: json["card_number"],
        cardType: json["card_type"],
        fullName: json["full_name"],
        balance: json["balance"],
        expireDate: json["expire_date"],
      );

  Map<String, dynamic> toJson() => {
        "card_number": cardNumber,
        "card_type": cardType,
        "full_name": fullName,
        "balance": balance,
        "expire_date": expireDate,
      };
}
