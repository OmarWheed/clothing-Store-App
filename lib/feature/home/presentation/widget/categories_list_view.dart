import 'package:clothing_store/core/config/on_generate_route.dart';
import 'package:clothing_store/feature/home/presentation/widget/categories_card.dart';

import 'package:flutter/material.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(height: 6),
        itemCount: 5,
        itemBuilder: (context, index) => GestureDetector(
          child: CategoryCard(),
          onTap: () {
            Navigator.of(context).pushNamed(Routes.specifiCategoryView);
          },
        ),
      ),
    );
  }
}
