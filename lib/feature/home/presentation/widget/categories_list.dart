import 'package:clothing_store/core/config/on_generate_route.dart';
import 'package:clothing_store/core/state_box/state_box.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/presentation/view_model/home_vm.dart';
import 'package:clothing_store/feature/home/presentation/view_model/homve_vm_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        SizedBox(
          height: 120,
          child: BlocBuilder<HomeVm, HomeVmState>(
            builder: (context, state) {
              switch (state.categories.stateType) {
                case StateType.initial:
                case StateType.loading:
                  return _buildLoadingState(state);
                case StateType.success:
                  return _getCategoryList(state.categories.data ?? []);
                case StateType.failure:
                  return Center(
                    child: Text(state.categories.errorMessage ?? "Error "),
                  );
              }
            },
          ),
        ),
      ]),
    );
  }

  Widget _getCategoryList(List<CategoryEntity> category) {
    const String dummyImage =
        "https://images.ctfassets.net/hrltx12pl8hq/7JnR6tVVwDyUM8Cbci3GtJ/bf74366cff2ba271471725d0b0ef418c/shutterstock_376532611-og.jpg";
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(width: 14),
      itemCount: category.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) => GestureDetector(
        onTap: () => Navigator.of(
          context,
        ).pushNamed(Routes.specifiCategoryView, arguments: category[index]),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 14,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: ShapeDecoration(
                image: DecorationImage(
                  image: NetworkImage(dummyImage),
                  fit: BoxFit.cover,
                ),
                shape: OvalBorder(),
              ),
            ),
            SizedBox(
              width: 100,
              child: Text(
                category[index].name ?? "Known",
                textAlign: TextAlign.center,
                maxLines: 2,

                overflow: TextOverflow.ellipsis,
                style: context.appTheme.medium16.copyWith(height: 1.2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState(HomeVmState state) {
    const String dummyImage =
        "https://images.ctfassets.net/hrltx12pl8hq/7JnR6tVVwDyUM8Cbci3GtJ/bf74366cff2ba271471725d0b0ef418c/shutterstock_376532611-og.jpg";
    return Skeletonizer(
      enabled: state.categories.isLoading || state.categories.isLoading,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 14),
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Column(
          spacing: 10,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50.0),
              child: Image.network(
                dummyImage,
                fit: BoxFit.cover,
                height: 56,
                width: 56,
              ),
            ),
            Text("Known"),
          ],
        ),
      ),
    );
  }
}
