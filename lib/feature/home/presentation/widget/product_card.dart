import 'package:clothing_store/core/utils/app_assets.dart' show AppPNG;
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    var theme = context.appTheme;
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(8)),
      child: SizedBox(
        width: 190,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 220,
              width: 190,
              child: Image.asset(AppPNG.rectanglePng, fit: BoxFit.fill),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                color: AppColor.bgColorTextField,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      "${product.title}",
                      overflow: TextOverflow.ellipsis,
                      style: theme.bold16,
                    ),
                    Text('\$ ${product.price}', style: theme.medium16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
