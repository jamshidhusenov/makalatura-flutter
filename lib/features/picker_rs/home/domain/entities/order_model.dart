class Orders {
  int? id;
  DateTime? createdAt;
  int? count;
  DateTime? collectStartTime;
  DateTime? collectEndTime;

  Orders({
    this.id,
    this.createdAt,
    this.count,
    this.collectStartTime,
    this.collectEndTime,
  });

  @override
  String toString() {
    return 'Orders{id: $id, createdAt: $createdAt, count: $count, collectStartTime: $collectStartTime, collectEndTime: $collectEndTime}';
  }
}