import 'package:coffee_start/features/products/domain/entities/product.dart';

class ProductModel extends ProductEntity {
  const ProductModel(
      {required super.guid,
      required super.name,
      required super.image,
      required super.price,
      required super.categoryGuid,
      required super.shopGuid,
      required super.rating,
      required super.ingredients});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
        guid: json['guid'],
        name: json['name'],
        image: json['image'],
        price: json['price'] is String
            ? double.parse(json['price'])
            : json['price'].toDouble(),
        categoryGuid: json['categoryGuid'],
        shopGuid: json['shopGuid'],
        rating: json['rating'] is String
            ? double.parse(json['rating'])
            : json['rating'].toDouble(),
        ingredients: json['ingredients'] != null
            ? List<String>.from(json['ingredients'])
            : []);
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'guid': guid,
      'name': name,
      'image': image,
      'price': price.toString(),
      'categoryGuid': categoryGuid,
      'shopGuid': shopGuid,
      'rating': rating.toString(),
      'ingredients': ingredients
    };
  }

  static ProductModel fromEntity(ProductEntity entity) {
    return ProductModel(
        guid: entity.guid,
        name: entity.name,
        image: entity.image,
        price: entity.price,
        categoryGuid: entity.categoryGuid,
        shopGuid: entity.shopGuid,
        rating: entity.rating,
        ingredients: entity.ingredients);
  }

  static ProductEntity toEntity(ProductModel model) {
    return ProductEntity(
        guid: model.guid,
        name: model.name,
        image: model.image,
        price: model.price,
        categoryGuid: model.categoryGuid,
        shopGuid: model.shopGuid,
        rating: model.rating,
        ingredients: model.ingredients);
  }
}
