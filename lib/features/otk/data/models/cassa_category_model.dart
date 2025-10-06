class CassaCategoryModel {
  final int id;
  final String title;

  CassaCategoryModel({required this.id, required this.title});

  factory CassaCategoryModel.fromJson(Map<String, dynamic> json) {
    return CassaCategoryModel(
      id: json['id'] as int,
      title: json['title'] as String,
    );
  }

  @override
  String toString() {
    return 'CassaCategoryModel(id: $id, title: $title)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CassaCategoryModel &&
        other.id == id &&
        other.title == title;
  }

  @override
  int get hashCode {
    return id.hashCode ^ title.hashCode;
  }
}
