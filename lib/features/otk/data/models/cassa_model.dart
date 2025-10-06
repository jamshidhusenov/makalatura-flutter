class CassaModel {
  final int id;
  final String cashType;
  final int amount;
  final String comment;
  final String createdAt;
  final String updatedAt;
  final int? category;
  final String createdBy;
  final String? updatedBy;

  CassaModel({
    required this.id,
    required this.cashType,
    required this.amount,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
    this.category,
    required this.createdBy,
    this.updatedBy,
  });

  factory CassaModel.fromJson(Map<String, dynamic> json) {
    return CassaModel(
      id: json['id'] as int,
      cashType: json['cash_type'] as String,
      amount: json['amount'] as int,
      comment: json['comment'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      category: json['category'] as int?,
      createdBy: json['created_by'] as String,
      updatedBy: json['updated_by'] as String?,
    );
  }

  @override
  String toString() {
    return 'CassaModel(id: $id, cashType: $cashType, amount: $amount, comment: $comment, createdAt: $createdAt, updatedAt: $updatedAt, category: $category, createdBy: $createdBy, updatedBy: $updatedBy)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CassaModel &&
        other.id == id &&
        other.cashType == cashType &&
        other.amount == amount &&
        other.comment == comment &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        other.category == category &&
        other.createdBy == createdBy &&
        other.updatedBy == updatedBy;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        cashType.hashCode ^
        amount.hashCode ^
        comment.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode ^
        category.hashCode ^
        createdBy.hashCode ^
        updatedBy.hashCode;
  }
}
