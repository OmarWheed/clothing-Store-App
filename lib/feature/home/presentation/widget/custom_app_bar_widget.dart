
import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppBarWidget extends StatelessWidget {
  const CustomAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(child: Image.asset(AppPNG.userProfilePng)),
        _buildGenderChoose(),
        _buildBagSection(),
      ],
    );
  }

  Widget _buildBagSection() {
    return CircleAvatar(
      backgroundColor: AppColor.primaryColor,
      child: SvgPicture.asset(AppSVG.bagSvg),
    );
  }

  Widget _buildGenderChoose() {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.textColorTextFieldLight,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: EdgeInsets.all(14),
      alignment: Alignment.center,
      child: Row(
        spacing: 4,
        children: [Text("Men"), SvgPicture.asset(AppSVG.arrowDownSvg)],
      ),
    );
  }
}
