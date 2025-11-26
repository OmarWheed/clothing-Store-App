import 'package:clothing_store/core/error/result.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/domain/repos/categories_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetBestSellingCategoryUsecase {
  final CategoriesRepo _categoryRepo;
  GetBestSellingCategoryUsecase(this._categoryRepo);

  Future<Result<List<ProductEntity>>> call() async {
    var result = await _categoryRepo.getCategories();
    switch (result) {
      case Success<List<CategoryEntity>?>():
        return Success(_filterBestSellingProducts(result.data));
      case Failure<List<CategoryEntity>?>():
        return Failure(result.exception);
    }
  }

  List<ProductEntity> _filterBestSellingProducts(
    List<CategoryEntity>? categories,
  ) {
    if (categories == null || categories.isEmpty) {
      return [];
    }

    List<ProductEntity> best = categories
        .expand((category) => category.products ?? <ProductEntity>[])
        .where((product) => product.bestSelling == true)
        .toList();

    return best;
  }
}
