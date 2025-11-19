
import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:flutter/material.dart';


class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = context.appTheme;
    return Card(
      color: AppColor.bgColorTextField,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          spacing: 10,
          children: [
            SizedBox(
              width: 40,
              height: 40,
              child: ClipRRect(child: Image.asset(AppPNG.hodiesPng)),
            ),
            Text("Hoodies", style: theme.regular16),
          ],
        ),
      ),
    );
  }
}
