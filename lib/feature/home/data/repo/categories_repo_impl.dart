import 'package:clothing_store/core/error/result.dart';
import 'package:clothing_store/feature/home/data/datasourse/category_remote_ds.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/domain/repos/categories_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CategoriesRepo)
class CategoriesRepoImpl implements CategoriesRepo {
  final CategoryRemoteDataSource _dataSource;

  CategoriesRepoImpl(this._dataSource);
  @override
  Future<Result<List<CategoryEntity>?>> getCategories() =>
      _dataSource.getCategories();
}
