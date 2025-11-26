import 'package:clothing_store/core/error/result.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';

abstract class CategoryRemoteDataSource {
  Future<Result<List<CategoryEntity>?>> getCategories();
}
