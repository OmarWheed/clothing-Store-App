import 'package:clothing_store/core/error/result.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/domain/repos/categories_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetAllCategories {
  final CategoriesRepo _categoriesRepo;

  GetAllCategories(this._categoriesRepo);

  Future<Result<List<CategoryEntity>?>> call() =>
      _categoriesRepo.getCategories();
}
