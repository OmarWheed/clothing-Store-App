import 'package:clothing_store/core/extenstions/time_extenstion.dart';
import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:flutter/material.dart';

class ReviewWidget extends StatelessWidget {
  const ReviewWidget({super.key, required this.review});
  final ReviewEntity review;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            //image
            Image.asset(AppPNG.userProfilePng, height: 40, width: 40),
            SizedBox(width: 10),
            //name
            Text("${review.userId}", style: context.appTheme.bold16),
            Spacer(),

            //stars
            StarWidget(count: review.rating ?? 0),
          ],
        ),
        //comment
        Text(
          '${review.comment}',
          style: context.appTheme.medium16.copyWith(
            color: Colors.white.withValues(alpha: 0.50),
          ),
        ),
        //time
        Text(review.createdAt?.timeAgo ?? "", style: context.appTheme.medium16),
      ],
    );
  }
}

class Reviews extends StatelessWidget {
  const Reviews({super.key, required this.product});
  final ProductEntity product;
  @override
  Widget build(BuildContext context) {
    var theme = context.appTheme;
    return Column(
      spacing: 15,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Reviews', style: theme.bold24),
        Text("${product.rating} Ratings", style: theme.bold32),
        Text(
          "${product.review?.length} Reviews",
          style: theme.medium16.copyWith(
            color: Colors.white.withValues(alpha: 0.50),
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          itemBuilder: (context, index) =>
              ReviewWidget(review: product.review![index]),
          itemCount: product.review?.length,
        ),
      ],
    );
  }
}

class StarWidget extends StatelessWidget {
  const StarWidget({super.key, required this.count});
  final int count;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          children: List.generate(
            count,
            (index) => Padding(
              padding: const EdgeInsets.only(right: 4.0),
              child: Icon(Icons.star, color: AppColor.primaryColor, size: 16),
            ),
          ),
        ),
        Row(
          children: List.generate(
            5 - count,
            (index) => Padding(
              padding: const EdgeInsets.only(right: 4.0),
              child: Icon(
                Icons.star,
                color: AppColor.textColorTextFieldLight,
                size: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
