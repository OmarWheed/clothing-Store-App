import 'package:clothing_store/core/utils/app_assets.dart' show AppPNG;
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key});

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
                      "Men's Harrington Jacket",
                      overflow: TextOverflow.ellipsis,
                      style:theme.bold16,
                    ),
                    Text('\$148.00', style: theme.medium16),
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
