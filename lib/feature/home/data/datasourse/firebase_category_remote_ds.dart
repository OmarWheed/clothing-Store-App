import 'package:clothing_store/core/error/handle_error.dart';
import 'package:clothing_store/core/error/result.dart';
import 'package:clothing_store/core/service/db_service.dart';
import 'package:clothing_store/feature/home/data/datasourse/category_remote_ds.dart';
import 'package:clothing_store/feature/home/data/mapper/category_mapper.dart';
import 'package:clothing_store/feature/home/data/model/category_response_dto.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

typedef AllDataInPath = QuerySnapshot<Map<String, dynamic>>;

@LazySingleton(as: CategoryRemoteDataSource)
class FirebaseCategoryRemoteDs implements CategoryRemoteDataSource {
  final DbService _dbService;

  FirebaseCategoryRemoteDs(this._dbService);
  @override
  Future<Result<List<CategoryEntity>>> getCategories() async {
    try {
      var response =
          await _dbService.getDataById("categories") as Success<AllDataInPath?>;
      if (response.data == null) {
        return Success([]);
      }
      //mapping the data from querysnapshot to list of categoryresponsedto
      var resultResponse = response.data!.docs.map(
        (category) => CategoryResponseDto.fromJson(category.data()),
      );
      //mapping the data from categoryresponsedto to list of categoryentity
      var result = resultResponse.map((model) => model.toEntity()).toList();
      return Success(result);
    } on Exception catch (e) {
      return Failure(FirebaseErrorHandler.handleError(e));
    }
  }
}
