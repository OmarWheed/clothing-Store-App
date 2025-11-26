import 'package:clothing_store/core/config/on_generate_route.dart';
import 'package:clothing_store/core/state_box/state_box.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/presentation/view_model/home_vm.dart';
import 'package:clothing_store/feature/home/presentation/view_model/homve_vm_state.dart';
import 'package:clothing_store/feature/home/presentation/widget/categories_card.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeVm, HomeVmState>(
      buildWhen: (previous, current) =>
          previous.categories != current.categories,
      builder: (context, state) {
        switch (state.categories.stateType) {
          case StateType.initial:
          case StateType.loading:
            return _buildLoadingCategory(state);
          case StateType.success:
            return _buildLoadedCategory(state.categories.data ?? []);
          case StateType.failure:
            return Center(
              child: Text(state.categories.errorMessage ?? "error "),
            );
        }
      },
    );
  }

  _buildLoadingCategory(HomeVmState homeState) {
    List<CategoryEntity> dummyCategory = List.generate(
      10,
      (index) => CategoryEntity(name: "dummy name $index"),
    );
    return Skeletonizer(
      enabled: homeState.categories.isLoading,
      child: SizedBox(
        height: 64,
        child: ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 6),
          itemCount: dummyCategory.length,
          itemBuilder: (context, index) =>
              CategoryCard(category: dummyCategory[index]),
        ),
      ),
    );
  }

  _buildLoadedCategory(List<CategoryEntity> category) {
    return SizedBox(
      height: 64,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(height: 6),
        itemCount: category.length,
        itemBuilder: (context, index) => GestureDetector(
          child: CategoryCard(category: category[index]),
          onTap: () {
            Navigator.of(
              context,
            ).pushNamed(Routes.specifiCategoryView, arguments: category[index]);
          },
        ),
      ),
    );
  }
}
