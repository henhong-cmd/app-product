import 'dart:convert';

List<ProductModel> productModelFromJson(String str) {
  final decoded = json.decode(str);
  final products = decoded is List ? decoded : decoded['products'];

  return List<ProductModel>.from(
    (products as List).map((x) => ProductModel.fromJson(x)),
  );
}

String productModelToJson(List<ProductModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProductModel {
  int id;
  String title;
  String description;

  // FIX: change int -> double
  double price;

  Category category;
  List<String> images;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: json["id"] ?? 0,
        title: json["title"] ?? '',
        description: json["description"] ?? '',

        // FIX HERE
        price: (json["price"] as num?)?.toDouble() ?? 0.0,

        category: Category.fromJson(json["category"]),

        images: List<String>.from(
          (json["images"] ?? <dynamic>[]).map((x) => x.toString()),
        ),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "price": price,
        "category": category.toJson(),
        "images": List<dynamic>.from(images.map((x) => x)),
      };
}

class Category {
  String name;

  Category({required this.name});

  factory Category.fromJson(dynamic json) {
    if (json is String) {
      return Category(name: json);
    }

    if (json is Map<String, dynamic>) {
      return Category(name: json['name'] ?? '');
    }

    return Category(name: '');
  }

  Map<String, dynamic> toJson() => {
        "name": name,
      };
}