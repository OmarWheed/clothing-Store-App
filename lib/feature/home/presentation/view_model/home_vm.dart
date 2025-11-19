import 'package:clothing_store/core/error/result.dart';
import 'package:clothing_store/core/state_box/state_box.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/domain/usecase/get_all_categories.dart';
import 'package:clothing_store/feature/home/presentation/view_model/homve_vm_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeVm extends Cubit<HomeVmState> {
  final GetAllCategories _getAllCategoriesUseCase;
  HomeVm(this._getAllCategoriesUseCase)
    : super(HomeVmState(categories: StateBox.initial()));

  void getCategories() async {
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
}
