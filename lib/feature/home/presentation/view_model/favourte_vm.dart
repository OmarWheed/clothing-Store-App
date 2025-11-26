import 'package:clothing_store/core/state_box/state_box.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/presentation/view_model/favourte_vm_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class FavourteVM extends Cubit<FavourteState> {
  final List<ProductEntity> _favourteProduct = [];

  FavourteVM() : super(FavourteState(favourtesProducts: StateBox.initial()));

  void addProductToFavourte(ProductEntity product) {
    emit(FavourteState(favourtesProducts: StateBox.loading()));
    if (_favourteProduct.isEmpty) {
      _favourteProduct.add(product);
      emit(FavourteState(favourtesProducts: StateBox.successWithoutData()));
    } else {
      bool isExist = _favourteProduct.any((pro) => pro.id == product.id);
      if (!isExist) {
        _favourteProduct.add(product);
        emit(FavourteState(favourtesProducts: StateBox.successWithoutData()));
      }
    }
  }

  List<ProductEntity> get favourteProduct => _favourteProduct;

  void removeProductToFavourte(ProductEntity product) {
    _favourteProduct.remove(product);
  }
}
