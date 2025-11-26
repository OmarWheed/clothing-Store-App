import 'package:clothing_store/core/config/theme/app_theme.dart';
import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/core/widgets/app_bar_widget.dart';
import 'package:clothing_store/feature/home/domain/entity/category_entity.dart';
import 'package:clothing_store/feature/home/presentation/view_model/favourte_vm.dart';
import 'package:clothing_store/feature/home/presentation/widget/color_wheel_widget.dart';
import 'package:clothing_store/feature/home/presentation/widget/counter_widget.dart';
import 'package:clothing_store/feature/home/presentation/widget/product_option_widget.dart';
import 'package:clothing_store/feature/home/presentation/widget/reviews_widget.dart';
import 'package:clothing_store/feature/home/presentation/widget/size_wheel_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//TODO:  add to product description
//TODO:  add to Review name

class ProductView extends StatelessWidget {
  const ProductView({super.key});
  final dummyList = const [
    AppPNG.rectanglePng,
    AppPNG.rectanglePng,
    AppPNG.rectanglePng,
  ];
  @override
  Widget build(BuildContext context) {
    var product = ModalRoute.of(context)?.settings.arguments as ProductEntity;
    var appTheme = context.appTheme;

    return Scaffold(
      appBar: GoBackAppBar(
        isFavourite: true,
        onTap: () {
          context.read<FavourteVM>().addProductToFavourte(product);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24),
              _buildProductImage(),
              SizedBox(height: 24),
              _buildproductTitle(appTheme, product.title ?? ""),
              SizedBox(height: 15),
              _buildproductPrice(appTheme, product.price ?? 0),
              SizedBox(height: 15),
              SizeChoose(),
              SizedBox(height: 15),
              ColorsChoose(),
              SizedBox(height: 15),
              ProductOptionsWidget(
                title: "Quntity",
                lastWidget: CounterWidget(),
              ),
              SizedBox(height: 26),
              _buildProductDescription(appTheme),
              SizedBox(height: 15),
              _buildReturnPolicy(appTheme),
              SizedBox(height: 15),
              Reviews(product: product),
              SizedBox(height: 75),
              ElevatedButton(
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("\$${product.price}"), Text("Add to Bag")],
                ),
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildproductTitle(AppTextStyleExtension theme, String title) {
    return Text(title, style: theme.bold16);
  }

  Widget _buildproductPrice(AppTextStyleExtension theme, double price) {
    return Text("\$ $price", style: theme.bold16);
  }

  Widget _buildReturnPolicy(AppTextStyleExtension theme) {
    return Column(
      spacing: 15,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Shipping & Returns', style: theme.bold24),
        Text(
          'Free standard shipping and free 60-day returns',
          style: theme.medium16.copyWith(
            color: Colors.white.withValues(alpha: 0.50),
            height: 1.60,
          ),
        ),
      ],
    );
  }

  Widget _buildProductDescription(AppTextStyleExtension theme) {
    return Text(
      "Built for life and made to last, this full-zip corduroy jacket is part of our Nike Life collection. The spacious fit gives you plenty of room to layer underneath, while the soft corduroy keeps it casual and timeless.",
      style: theme.medium16.copyWith(
        height: 1.60,
        color: Colors.white.withValues(alpha: 0.50),
      ),
    );
  }

  Widget _buildProductImage() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 10,

        children: dummyList
            .map((image) => Image.asset(image, height: 250, fit: BoxFit.cover))
            .toList(),
      ),
    );
  }
}
