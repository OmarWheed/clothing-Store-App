import 'package:clothing_store/core/error/result.dart';
import 'package:clothing_store/core/state_box/state_box.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/domain/usecase/get_all_categories.dart';
import 'package:clothing_store/feature/home/domain/usecase/get_best_selling_category_usecase.dart';
import 'package:clothing_store/feature/home/domain/usecase/get_new_in_category_uscase.dart';
import 'package:clothing_store/feature/home/presentation/view_model/homve_vm_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeVm extends Cubit<HomeVmState> {
  final GetAllCategories _getAllCategoriesUseCase;
  final GetBestSellingCategoryUsecase _getBestSellingCategoryUsecase;
  final GetNewInCategoryUsecase _getNewInCategoryUsecase;
  HomeVm(
    this._getAllCategoriesUseCase,
    this._getBestSellingCategoryUsecase,
    this._getNewInCategoryUsecase,
  ) : super(
        HomeVmState(
          categories: StateBox.initial(),
          bestCategories: StateBox.initial(),
          newInCategories: StateBox.initial(),
        ),
      );

  Future<void> getCategories() async {
    emit(state.copyWith(categories: StateBox.loading()));

    var res = await _getAllCategoriesUseCase.call();

    switch (res) {
      case Success<List<CategoryEntity>?>():
        emit(
          state.copyWith(categories: StateBox.success(data: res.data ?? [])),
        );

      case Failure<List<CategoryEntity>?>():
        emit(
          state.copyWith(
            categories: StateBox.failure(errorMessage: res.exception?.message),
          ),
        );
    }
  }

  Future<void> getbestCategories() async {
    emit(state.copyWith(bestCategories: StateBox.loading()));

    var res = await _getBestSellingCategoryUsecase.call();

    switch (res) {
      case Success<List<ProductEntity>>():
        emit(
          state.copyWith(
            bestCategories: StateBox.success(data: res.data ?? []),
          ),
        );

      case Failure<List<ProductEntity>>():
        emit(
          state.copyWith(
            bestCategories: StateBox.failure(
              errorMessage: res.exception?.message ?? "Error in BestSelling ",
            ),
          ),
        );
    }
  }

  Future<void> getNewInCategories() async {
    emit(state.copyWith(newInCategories: StateBox.loading()));

    var res = await _getNewInCategoryUsecase.call();

    switch (res) {
      case Success<List<ProductEntity>>():
        emit(
          state.copyWith(
            newInCategories: StateBox.success(data: res.data ?? []),
          ),
        );

      case Failure<List<ProductEntity>>():
        emit(
          state.copyWith(
            newInCategories: StateBox.failure(
              errorMessage: res.exception?.message ?? "Error in BestSelling ",
            ),
          ),
        );
    }
  }
}
