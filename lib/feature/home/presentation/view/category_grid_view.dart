import 'package:clothing_store/core/config/on_generate_route.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/core/widgets/app_bar_widget.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/presentation/widget/product_card.dart';
import 'package:flutter/material.dart';

//TODo : add to firebase to doc user favroute 
class CategoryGridView extends StatelessWidget {
  const CategoryGridView({super.key});

  @override
  Widget build(BuildContext context) {
    var categoryArg =
        ModalRoute.of(context)?.settings.arguments as CategoryEntity;
    return Scaffold(
      appBar: GoBackAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          spacing: 23,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(),
            Text(
              "${categoryArg.name} ${categoryArg.products?.length ?? 0}",
              style: context.appTheme.bold16,
            ),
            Expanded(
              child: GridView.builder(
                itemCount: categoryArg.products?.length ?? 0,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 161 / 281,
                ),
                itemBuilder: (context, index) => GestureDetector(
                  child: ProductCard(product: categoryArg.products![index]),
                  onTap: () => Navigator.of(context).pushNamed(
                    Routes.productView,
                    arguments: categoryArg.products?[index],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
