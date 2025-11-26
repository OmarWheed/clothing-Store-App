import 'package:clothing_store/core/config/on_generate_route.dart';
import 'package:clothing_store/core/state_box/state_box.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/presentation/view_model/home_vm.dart';
import 'package:clothing_store/feature/home/presentation/view_model/homve_vm_state.dart';
import 'package:clothing_store/feature/home/presentation/widget/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NewInListView extends StatelessWidget {
  const NewInListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        BlocBuilder<HomeVm, HomeVmState>(
          buildWhen: (previous, current) =>
              previous.newInCategories != current.newInCategories,
          builder: (context, state) {
            switch (state.newInCategories.stateType) {
              case StateType.initial:
              case StateType.loading:
                return _buildLoadingNewInList(state);
              case StateType.success:
                return _buildNewInList(state.newInCategories.data);
              case StateType.failure:
                return Center(
                  child: Text(
                    state.newInCategories.errorMessage ?? "error in best ",
                  ),
                );
            }
          },
        ),
      ]),
    );
  }

  _buildNewInList(List<ProductEntity>? products) {
    return SizedBox(
      height: 285,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: GestureDetector(
            child: ProductCard(product: products[index]),
            onTap: () => Navigator.of(
              context,
            ).pushNamed(Routes.productView, arguments: products[index]),
          ),
        ),
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemCount: products!.length,
      ),
    );
  }

  _buildLoadingNewInList(HomeVmState state) {
    const String dummyImage =
        "https://images.ctfassets.net/hrltx12pl8hq/7JnR6tVVwDyUM8Cbci3GtJ/bf74366cff2ba271471725d0b0ef418c/shutterstock_376532611-og.jpg";
    var listOfProduct = List.generate(
      6,
      (index) =>
          ProductEntity(title: "hihihihhijji", image: dummyImage, price: 100),
    );
    return SizedBox(
      height: 285,
      child: Skeletonizer(
        enabled: state.newInCategories.isLoading,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: ProductCard(product: listOfProduct[index]),
          ),
          separatorBuilder: (context, index) => SizedBox(width: 10),
          itemCount: listOfProduct.length,
        ),
      ),
    );
  }
}
