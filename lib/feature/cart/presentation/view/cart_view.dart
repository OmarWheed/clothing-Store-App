import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/core/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(appBar: GoBackAppBar(), body: EmptyCart()),
    );
  }
}

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 27,
        children: [
          Image.asset(AppPNG.cartPng),
          Text("Your Cart is Empty", style: context.appTheme.bold24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 102),
            child: ElevatedButton(
              onPressed: () {},
              child: Text("Explore Categories"),
            ),
          ),
        ],
      ),
    );
  }
}
