class WastePaperFullResponseModel {
  final int page;
  final int count;
  final int totalPages;
  final String? next;
  final String? previous;
  final List<WastePaperFullModel> results;

  WastePaperFullResponseModel({
    required this.page,
    required this.count,
    required this.totalPages,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory WastePaperFullResponseModel.fromJson(Map<String, dynamic> json) {
    return WastePaperFullResponseModel(
      page: json['page'] as int,
      count: json['count'] as int,
      totalPages: json['total_pages'] as int,
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>?)
          ?.map((item) => WastePaperFullModel.fromJson(item as Map<String, dynamic>))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'count': count,
      'total_pages': totalPages,
      'next': next,
      'previous': previous,
      'results': results.map((item) => item.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return 'WastePaperFullResponseModel(page: $page, count: $count, totalPages: $totalPages, next: $next, previous: $previous, resultsCount: ${results.length})';
  }
}

class WastePaperFullModel {
  final int id;
  final String? createdBy;
  final String? updatedBy;
  final String carNumber;
  final String driverName;
  final String? status; // status of payment
  final int weightIn;
  final int weightOut;
  final int discountPercent;
  final int discountWeight;
  final int pricePerKg;
  final int wastePaperWeight;
  final int totalPrice;
  final String? paymentType;
  final bool isPaid;
  final String createdAt;
  final String updatedAt;
  final int? cassa;

  const WastePaperFullModel({
    required this.id,
    this.createdBy,
    this.updatedBy,
    required this.carNumber,
    required this.driverName,
    this.status,
    required this.weightIn,
    required this.weightOut,
    required this.discountPercent,
    required this.discountWeight,
    required this.pricePerKg,
    required this.wastePaperWeight,
    required this.totalPrice,
    this.paymentType,
    required this.isPaid,
    required this.createdAt,
    required this.updatedAt,
    this.cassa,
  });

  factory WastePaperFullModel.fromJson(Map<String, dynamic> json) {
    return WastePaperFullModel(
      id: json['id'] as int,
      createdBy: json['created_by'] as String?,
      updatedBy: json['updated_by'] as String?,
      carNumber: json['car_number'] as String,
      driverName: json['driver_name'] as String,
      status: json['status'] as String?,
      weightIn: json['weight_in'] as int,
      weightOut: json['weight_out'] as int,
      discountPercent: json['discount_percent'] as int,
      discountWeight: json['discount_weight'] as int,
      pricePerKg: json['price_per_kg'] as int,
      wastePaperWeight: json['waste_paper_weight'] as int,
      totalPrice: json['total_price'] as int,
      paymentType: json['payment_type'] as String?,
      isPaid: json['is_paid'] as bool,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      cassa: json['cassa'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'created_by': createdBy,
      'updated_by': updatedBy,
      'car_number': carNumber,
      'driver_name': driverName,
      'status': status,
      'weight_in': weightIn,
      'weight_out': weightOut,
      'discount_percent': discountPercent,
      'discount_weight': discountWeight,
      'price_per_kg': pricePerKg,
      'waste_paper_weight': wastePaperWeight,
      'total_price': totalPrice,
      'payment_type': paymentType,
      'is_paid': isPaid,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'cassa': cassa,
    };
  }
}
