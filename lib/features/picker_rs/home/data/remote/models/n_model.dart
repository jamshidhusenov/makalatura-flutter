import 'dart:convert';

OrderProducts orderProductsFromJson(String str) =>
    OrderProducts.fromJson(json.decode(str));

String orderProductsToJson(OrderProducts data) => json.encode(data.toJson());

class OrderProducts {
  int? order;
  List<CollectionItem>? collectionItems;
  int? origin;

  OrderProducts({
    this.order,
    this.collectionItems,
    this.origin,
  });

  factory OrderProducts.fromJson(Map<String, dynamic> json) => OrderProducts(
        order: json["order"],
        collectionItems: json["collection_items"] == null
            ? []
            : List<CollectionItem>.from(json["collection_items"]!
                .map((x) => CollectionItem.fromJson(x))),
        origin: json["origin"],
      );

  Map<String, dynamic> toJson() => {
        "order": order,
        "collection_items": collectionItems == null
            ? []
            : List<dynamic>.from(collectionItems!.map((x) => x.toJson())),
        "origin": origin,
      };
}

class CollectionItem {
  Product? product;
  int? count;
  int? storageItem;
  String? uniqueCode;
  String? storage;
  String? warehouse;
  String? status;

  CollectionItem({
    this.product,
    this.count,
    this.storageItem,
    this.uniqueCode,
    this.storage,
    this.warehouse,
    this.status,
  });

  factory CollectionItem.fromJson(Map<String, dynamic> json) => CollectionItem(
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        count: json["count"],
        storageItem: json["storage_item"],
        uniqueCode: json["unique_code"],
        storage: json["storage"],
        warehouse: json["warehouse"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "product": product?.toJson(),
        "count": count,
        "storage_item": storageItem,
        "unique_code": uniqueCode,
        "storage": storage,
        "warehouse": warehouse,
        "status": status,
      };
}

class Product {
  int? id;
  String? title;
  String? barcode;
  String? image;
  double? price;
  num? salePrice;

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
