import 'package:clothing_store/core/utils/app_assets.dart';
import 'package:clothing_store/core/utils/app_colors.dart';
import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/feature/home/presentation/widget/product_option_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


//TODO: add to product list of colors and sized in firebase

class SizeWheel extends StatefulWidget {
  const SizeWheel({super.key, required this.sizeChanged});
  final ValueChanged<String> sizeChanged;
  @override
  State<SizeWheel> createState() => _SizeWheelState();
}

class _SizeWheelState extends State<SizeWheel> {
  final List<String> listOfSize = const ["S", "M", "L", "XL", "XXL"];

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
                Text("Size", style: context.appTheme.bold24),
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
                    widget.sizeChanged(listOfSize[index]);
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
                          listOfSize[index],
                          style: context.appTheme.medium16,
                        ),
                        Spacer(),

                        SizedBox(width: 25),
                        selectedIndex == index
                            ? Icon(Icons.check)
                            : const SizedBox(),
                      ],
                    ),
                  ),
                ),
                itemCount: listOfSize.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SizeChoose extends StatefulWidget {
  const SizeChoose({super.key});

  @override
  State<SizeChoose> createState() => _SizeChooseState();
}

class _SizeChooseState extends State<SizeChoose> {
  String showSize = "S";
  @override
  Widget build(BuildContext context) {
    return ProductOptionsWidget(
      onPressed: () {
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return SizeWheel(
              sizeChanged: (size) {
                setState(() {
                  showSize = size;
                });
              },
            );
          },
        );
      },
      title: "size",
      midWidget: Text(showSize),
    );
  }
}
