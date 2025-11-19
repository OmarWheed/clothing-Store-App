import 'package:clothing_store/core/state_box/state_box.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';

class HomeVmState {
  final StateBox<List<CategoryEntity>> categories;
  const HomeVmState({required this.categories});

  HomeVmState copyWith({StateBox<List<CategoryEntity>>? categories}) {
    return HomeVmState(categories: categories ?? this.categories);
  }
}
