import 'package:clothing_store/feature/home/domain/entity/home_enums.dart';

class CategoryResponseDto {
  String? id;
  String? image;
  String? name;
  List<ProductDto>? products;
  CategoryResponseDto({this.id, this.image, this.name, this.products});

  factory CategoryResponseDto.fromJson(Map<String, dynamic> json) =>
      CategoryResponseDto(
        id: json['id'],
        image: json['image'],
        name: json['name'],
        products: json['products'] != null
            ? List<ProductDto>.from(
                (json['products'] as List).map(
                  (prod) => ProductDto.fromJson(prod as Map<String, dynamic>),
                ),
              )
            : null,
      );
}

class ProductDto {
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
  List<ReviewDto>? review;
  ProductDto({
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

  factory ProductDto.fromJson(Map<String, dynamic> json) => ProductDto(
    id: json['id'],
    audience: json['audience'] != null
        ? Audience.values.firstWhere(
            (e) => e.toString().split('.').last == json['audience'],
            orElse: () => Audience.man,
          )
        : null,
    bestSelling: json['bestSelling'],
    color: json['color'],
    discount: json['discount'],
    image: json['image'],
    newIn: json['newIn'],
    outOfStock: json['outOfStock'],
    price: json['price'],
    rating: json['rating'],
    size: json['size'],
    title: json['title'],
    review: json['review'] != null
        ? List<ReviewDto>.from(
            (json['review'] as List).map(
              (x) => ReviewDto.fromJson(x as Map<String, dynamic>),
            ),
          )
        : null,
  );
}

class ReviewDto {
  String? id;
  String? userId;
  String? productId;
  int? rating;
  String? comment;
  DateTime? createdAt;
  String? images;

  ReviewDto({
    this.id,
    this.userId,
    this.productId,
    this.rating,
    this.comment,
    this.createdAt,
    this.images,
  });

  factory ReviewDto.fromJson(Map<String, dynamic> json) => ReviewDto(
    id: json['id'],
    comment: json['comment'],
    createdAt: json['createdAt'] != null
        ? DateTime.tryParse(json['createdAt'] as String)
        : null,
    images: json['images'],
    productId: json['productId'],
    rating: json['rating'],
    userId: json['userId'],
  );
}
