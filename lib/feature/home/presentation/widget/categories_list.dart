
import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:flutter/material.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        _categoriesSection(),
        SizedBox(height: 24),
      ]),
    );
  }

  Widget _categoriesSection() {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 14),
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Column(
          spacing: 5,
          children: [
            SizedBox(
              height: 56,
              width: 56,
              child: ClipRRect(child: Image.asset(AppPNG.hodiesPng)),
            ),
            Text("Hoodies"),
          ],
        ),
      ),
    );
  }
}
