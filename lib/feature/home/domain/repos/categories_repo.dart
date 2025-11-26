import 'package:clothing_store/core/error/result.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';

abstract class CategoriesRepo {
  Future<Result<List<CategoryEntity>?>> getCategories();
}
