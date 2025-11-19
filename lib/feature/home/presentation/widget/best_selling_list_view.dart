
import 'package:clothing_store/feature/home/presentation/widget/product_card.dart';
import 'package:flutter/material.dart';

class TopSellingListView extends StatelessWidget {
  const TopSellingListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([_buildTopSellingList()]),
    );
  }

  _buildTopSellingList() {
    return SizedBox(
      height: 285,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: ProductCard(),
        ),
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemCount: 10,
      ),
    );
  }
}
