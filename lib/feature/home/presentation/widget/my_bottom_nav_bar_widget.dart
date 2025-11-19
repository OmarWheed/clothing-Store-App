import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MyBottomNavBarWidget extends StatelessWidget {
  const MyBottomNavBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Color(0xff1D182A),
      items: [
        BottomNavigationBarItem(
          label: "Home",
          icon: SvgPicture.asset(AppSVG.homeSvg),
          activeIcon: SvgPicture.asset(
            AppSVG.homeSvg,
           
          ),
        ),
        BottomNavigationBarItem(
             label: "Notification",
          icon: SvgPicture.asset(AppSVG.notificationInActiveSvg),
          activeIcon: SvgPicture.asset(
            AppSVG.notificationActiveSvg,
            colorFilter: _buildColor(),
          ),
        ),
        BottomNavigationBarItem(
          label: "coupon",
          icon: SvgPicture.asset(AppSVG.couponCodeSvg),
          activeIcon: SvgPicture.asset(
            AppSVG.couponCodeSvg,
            colorFilter: _buildColor(),
          ),
        ),
        BottomNavigationBarItem(
          label: "Profile",
          icon: SvgPicture.asset(AppSVG.profileSvg),
          activeIcon: SvgPicture.asset(
            AppSVG.profileSvg,
            colorFilter: _buildColor(),
          ),
        ),
      ],
    );
  }

  ColorFilter _buildColor() {
    return ColorFilter.mode(AppColor.primaryColor, BlendMode.color);
  }
}
