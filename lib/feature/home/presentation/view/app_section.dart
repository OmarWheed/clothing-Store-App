import 'package:clothing_store/core/di/di.dart';
import 'package:clothing_store/feature/home/presentation/view/home_view.dart';
import 'package:clothing_store/feature/home/presentation/view_model/home_vm.dart';
import 'package:clothing_store/feature/home/presentation/widget/my_bottom_nav_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppSection extends StatelessWidget {
  const AppSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MyBottomNavBarWidget(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: BlocProvider(
            create: (context) => getIt.get<HomeVm>()
              ..getCategories()
              ..getbestCategories()
              ..getNewInCategories(),
            child: HomeView(),
          ),
        ),
      ),
    );
  }
}
