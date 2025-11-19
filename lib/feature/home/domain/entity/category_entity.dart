import 'package:clothing_store/feature/home/domain/entity/home_enums.dart';

class CategoryEntity {
  String? id;
  String? image;
  String? name;
  List<ProductEntity>? products;
  CategoryEntity({this.id, this.image, this.name, this.products});
}

class ProductEntity {
  String? id;
  String? title;
  double? price;
  double? discount;
  String? image;
  bool? bestSelling;
  bool? outOfStock;
  bool? newIn;
  String? size;
  String? color;
  Audience? audience;
  double? rating;
  List<ReviewEntity>? review;
  ProductEntity({
    this.id,
    this.title,
    this.price,
    this.discount,
    this.image,
    this.bestSelling,
    this.outOfStock,
    this.newIn,
    this.size,
    this.color,
    this.audience,
    this.rating,
    this.review,
  });
}

class ReviewEntity {
  String? id;
  String? userId;
  String? productId;
  int? rating;
  String? comment;
  DateTime? createdAt;
  String? images;

  ReviewEntity({
    this.id,
    this.userId,
    this.productId,
    this.rating,
    this.comment,
    this.createdAt,
    this.images,
  });
}
