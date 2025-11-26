import 'package:clothing_store/feature/home/data/model/category_response_dto.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';

extension CategoryMapper on CategoryResponseDto {
  CategoryEntity toEntity() {
    return CategoryEntity(
      id: id,
      image: image,
      name: name,
      products: products?.map((product) => product.toEntity()).toList(),
    );
  }
}

extension ProductMapper on ProductDto {
  ProductEntity toEntity() {
    return ProductEntity(
      audience: audience,
      bestSelling: bestSelling,
      color: color,
      discount: discount,
      id: id,
      image: image,
      newIn: newIn,
      outOfStock: outOfStock,
      price: price,
      rating: rating,
      review: review?.map((review) => review.toEntity()).toList(),
      size: size,
      title: title,
    );
  }
}

extension ReviewMapper on ReviewDto {
  ReviewEntity toEntity() {
    return ReviewEntity(
      comment: comment,
      createdAt: createdAt,
      id: id,
      images: images,
      productId: productId,
      rating: rating,
      userId: userId,
    );
  }
}
