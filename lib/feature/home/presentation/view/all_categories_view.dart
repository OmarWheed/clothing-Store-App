import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/core/widgets/app_bar_widget.dart';
import 'package:clothing_store/feature/home/presentation/widget/categories_list_view.dart';
import 'package:flutter/material.dart';

class AllCategoriesView extends StatelessWidget {
  const AllCategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = context.appTheme;
    return Scaffold(
      appBar: GoBackAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          spacing: 26,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Shop By Categories", style: theme.bold24),
            Expanded(child: CategoriesListView()),
          ],
        ),
      ),
    );
  }
}
