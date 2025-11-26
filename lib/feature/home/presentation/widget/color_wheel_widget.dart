import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/feature/home/presentation/widget/product_option_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ColorWheel extends StatefulWidget {
  const ColorWheel({super.key, required this.colorChanged});
  final ValueChanged<Color> colorChanged;
  @override
  State<ColorWheel> createState() => _ColorWheelState();
}

class _ColorWheelState extends State<ColorWheel> {
  final List<Map<String, Color>> listOfColors = const [
    {"red": Colors.red},
    {"blue": Colors.blue},
    {"green": Colors.green},
    {"yellow": Colors.yellow},
    {"purple": Colors.purple},
    {"orange": Colors.orange},
    {"pink": Colors.pink},
    {"brown": Colors.brown},
    {"grey": Colors.grey},
    {"black": Colors.black},
    {"white": Colors.white},
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height / 2,
      color: AppColor.bgColor,
      child: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
        child: Column(
          spacing: 28,
          children: [
            Row(
              children: [
                Spacer(),
                Text("Colors", style: context.appTheme.bold24),
                Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: SvgPicture.asset(AppSVG.closeSvg),
                ),
              ],
            ),

            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 20),
                itemBuilder: (context, index) => GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                    widget.colorChanged(
                      listOfColors[selectedIndex].values.first,
                    );
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: selectedIndex == index
                          ? AppColor.primaryColor
                          : AppColor.bgColorTextField,
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Text(
                          listOfColors[index].keys.first,
                          style: context.appTheme.medium16,
                        ),
                        Spacer(),
                        CircleAvatar(
                          radius: 8,
                          backgroundColor: listOfColors[index].values.first,
                        ),
                        SizedBox(width: 25),
                        selectedIndex == index
                            ? Icon(Icons.check)
                            : const SizedBox(),
                      ],
                    ),
                  ),
                ),
                itemCount: listOfColors.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ColorsChoose extends StatefulWidget {
  const ColorsChoose({super.key});

  @override
  State<ColorsChoose> createState() => _ColorsChooseState();
}

class _ColorsChooseState extends State<ColorsChoose> {
  Color color = Colors.red;
  @override
  Widget build(BuildContext context) {
    return ProductOptionsWidget(
      onPressed: () {
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return ColorWheel(
              colorChanged: (color) {
                setState(() {
                  this.color = color;
                });
              },
            );
          },
        );
      },
      title: "color",
      midWidget: CircleAvatar(backgroundColor: color, radius: 8),
    );
  }
}
