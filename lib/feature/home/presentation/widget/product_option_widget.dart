import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProductOptionsWidget extends StatelessWidget {
  const ProductOptionsWidget({
    super.key,
    required this.title,
    this.lastWidget,
    this.midWidget,
    this.onPressed,
  });
  final String title;
  final Widget? lastWidget;
  final Widget? midWidget;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    var theme = context.appTheme;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 56,
        padding: EdgeInsets.symmetric(horizontal: 25),
        decoration: BoxDecoration(
          color: AppColor.bgColorTextField,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          spacing: 25,
          children: [
            Text(title, style: theme.bold16),
            Spacer(),
            ?midWidget,
            lastWidget ?? SvgPicture.asset(AppSVG.arrowDownSvg),
          ],
        ),
      ),
    );
  }
}
