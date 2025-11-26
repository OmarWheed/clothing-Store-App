import 'package:clothing_store/core/config/on_generate_route.dart';
import 'package:clothing_store/feature/home/presentation/widget/best_selling_list_view.dart';
import 'package:clothing_store/feature/home/presentation/widget/categories_list.dart';
import 'package:clothing_store/feature/home/presentation/widget/custom_app_bar_widget.dart';
import 'package:clothing_store/feature/home/presentation/widget/new_in_list_view.dart';
import 'package:clothing_store/feature/home/presentation/widget/see_all_widget.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _buildAppBar(),
        _buildSearchField(),
        _buildHeaderCategories(context),
        CategoriesListView(),
        _buildHeaderBestSelling(context),
        TopSellingListView(),
        _buildNewInCategories(context),
        NewInListView(),
        _buildFreeSpace()
      ],
    );
  }

  Widget _buildHeaderCategories(BuildContext context) => SliverToBoxAdapter(
    child: Column(
      children: [
        SeeAllTypes(
          title: "Categories",
          onPressed: () =>
              Navigator.of(context).pushNamed(Routes.allCategoriesView),
        ),
        SizedBox(height: 24),
      ],
    ),
  );

  Widget _buildNewInCategories(BuildContext context) => SliverToBoxAdapter(
    child: Column(
      children: [
        SeeAllTypes(
          title: "New In",
          onPressed: () =>
              Navigator.of(context).pushNamed(Routes.allCategoriesView),
        ),
        SizedBox(height: 24),
      ],
    ),
  );

  Widget _buildHeaderBestSelling(BuildContext context) => SliverToBoxAdapter(
    child: Column(
      children: [
        SeeAllTypes(
          title: "TopSelling",
          onPressed: () =>
              Navigator.of(context).pushNamed(Routes.allCategoriesView,),
        ),
        SizedBox(height: 24),
      ],
    ),
  );
  Widget _buildFreeSpace() => SliverToBoxAdapter(
    child: SizedBox(height: 24),
  );
  Widget _buildSearchField() => SliverToBoxAdapter(
    child: Column(
      children: [SizedBox(height: 24), TextFormField(), SizedBox(height: 24)],
    ),
  );

  Widget _buildAppBar() => SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.only(top: 20),
      child: CustomAppBarWidget(),
    ),
  );
}
