import 'package:clothing_store/core/state_box/state_box.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';

class HomeVmState {
  final StateBox<List<CategoryEntity>> categories;
  final StateBox<List<ProductEntity>> bestCategories;
  final StateBox<List<ProductEntity>> newInCategories;
  const HomeVmState({
    required this.bestCategories,
    required this.categories,
    required this.newInCategories,
  });

  HomeVmState copyWith({
    StateBox<List<CategoryEntity>>? categories,
    StateBox<List<ProductEntity>>? bestCategories,
    StateBox<List<ProductEntity>>? newInCategories,
  }) {
    return HomeVmState(
      categories: categories ?? this.categories,
      bestCategories: bestCategories ?? this.bestCategories,
      newInCategories: newInCategories ?? this.newInCategories,
    );
  }

  @override
  String toString() {
    return 'HomeVmState(\n'
        '  categories: ${categories.stateType.name},\n'
        '  bestCategories: ${bestCategories.stateType.name},\n'
        '  newInCategories: ${newInCategories.stateType.name}\n'
        ')';
  }
}
