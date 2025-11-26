import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class GoBackAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GoBackAppBar({super.key, this.isFavourite = false, this.onTap});
  final bool? isFavourite;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      actions: [
        if (isFavourite == true)
          Padding(
            padding: const EdgeInsets.only(right: 23 - 12),
            child: GestureDetector(
              onTap: onTap,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: AppColor.bgColorTextField,
                child: SvgPicture.asset(AppSVG.favourteSvg, height: 16),
              ),
            ),
          ),
      ],
      leading: Padding(
        padding: const EdgeInsets.only(left: 23 - 12),
        child: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: AppColor.bgColorTextField,
            child: SvgPicture.asset(AppSVG.arrowSvg, height: 16),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60);
}
