import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/core/widgets/app_bar_widget.dart';
import 'package:clothing_store/feature/home/presentation/widget/categories_card.dart';
import 'package:flutter/material.dart';

class CategoryGridView extends StatelessWidget {
  const CategoryGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GoBackAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          spacing: 23,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(),
            Text("Hoodies 222", style: context.appTheme.bold16),
            Expanded(
              child: GridView.builder(
                itemCount: 10,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 161 / 281,
                ),
                itemBuilder: (context, index) => CategoryCard(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
