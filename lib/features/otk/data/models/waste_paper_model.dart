class WastePaperResponseModel {
  final int page;
  final int count;
  final int totalPages;
  final String? next;
  final String? previous;
  final List<WastePaperModel> results;

  WastePaperResponseModel({
    required this.page,
    required this.count,
    required this.totalPages,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory WastePaperResponseModel.fromJson(Map<String, dynamic> json) {
    return WastePaperResponseModel(
      page: json['page'] as int,
      count: json['count'] as int,
      totalPages: json['total_pages'] as int,
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>?)
          ?.map((item) => WastePaperModel.fromJson(item as Map<String, dynamic>))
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
    return 'WastePaperResponseModel(page: $page, count: $count, totalPages: $totalPages, next: $next, previous: $previous, resultsCount: ${results.length})';
  }
}

class WastePaperModel {
  final int id;
  final String carNumber;
  final String driverName;
  final int weightIn;
  final DateTime createdAt;

  WastePaperModel({
    required this.id,
    required this.carNumber,
    required this.driverName,
    required this.weightIn,
    required this.createdAt,
  });

  factory WastePaperModel.fromJson(Map<String, dynamic> json) {
    return WastePaperModel(
      id: json['id'] as int,
      carNumber: json['car_number'] as String,
      driverName: json['driver_name'] as String,
      weightIn: json['weight_in'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'car_number': carNumber,
      'driver_name': driverName,
      'weight_in': weightIn,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'WastePaperModel(id: $id, carNumber: $carNumber, driverName: $driverName, weightIn: $weightIn, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WastePaperModel &&
        other.id == id &&
        other.carNumber == carNumber &&
        other.driverName == driverName &&
        other.weightIn == weightIn &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        carNumber.hashCode ^
        driverName.hashCode ^
        weightIn.hashCode ^
        createdAt.hashCode;
  }
}
