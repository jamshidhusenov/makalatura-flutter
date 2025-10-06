class SalesModel {
  final int id;
  final String? fiscalCheck;  
  final DateTime createdAt;
  final DateTime updatedAt;
  final String status;
  final String checkNumber;
  final String totalPrice;
  final int client;
  final int userType;

  SalesModel({
    required this.id,
    required this.fiscalCheck,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    required this.checkNumber,
    required this.totalPrice,
    required this.client,
    required this.userType,
  });

  factory SalesModel.fromJson(Map<String, dynamic> json) {
    return SalesModel(
      id: json['id'], 
      fiscalCheck: json['fiscal_check'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      status: json['status'],
      checkNumber: json['check_number'],
      totalPrice: json['total_price'],
      client: json['client'],
      userType: json['user_type'],
    );
  }

  Map<String, dynamic> toJson() { 
    return {
      'id': id, 
      'fiscal_check': fiscalCheck,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'status': status,
      'check_number': checkNumber,
      'total_price': totalPrice,
      'client': client,
      'user_type': userType,
    };
  }
}
