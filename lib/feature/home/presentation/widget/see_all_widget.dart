import 'package:flutter/material.dart';

class SeeAllTypes extends StatelessWidget {
  const SeeAllTypes({super.key, required this.title, this.onPressed});
  final String title;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        TextButton(onPressed: onPressed, child: Text("See All")),
      ],
    );
  }
}
