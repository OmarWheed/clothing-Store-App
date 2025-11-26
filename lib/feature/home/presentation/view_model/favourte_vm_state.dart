import 'package:clothing_store/core/state_box/state_box.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';

class FavourteState {
  final StateBox<List<ProductEntity>>? favourtesProducts;
  const FavourteState({this.favourtesProducts});

  FavourteState copyWith({StateBox<List<ProductEntity>>? favourtesProducts}) {
    return FavourteState(
      favourtesProducts: favourtesProducts ?? this.favourtesProducts,
    );
  }
}
