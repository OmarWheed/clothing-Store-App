
import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int count = 1;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 24,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              count++;
            });
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: AppColor.primaryColor,
            child: SvgPicture.asset(AppSVG.addSvg),
          ),
        ),
        Text("$count"),
        GestureDetector(
          onTap: () {
            if (count > 1) {
              setState(() {
                count--;
              });
            }
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: AppColor.primaryColor,
            child: SvgPicture.asset(AppSVG.removeSvg),
          ),
        ),
      ],
    );
  }
}
