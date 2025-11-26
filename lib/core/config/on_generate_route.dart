import 'package:clothing_store/core/utils/app_extension.dart';
import 'package:clothing_store/core/di/di.dart';
import 'package:clothing_store/feature/auth/presentation/view/sing_in_view.dart';
import 'package:clothing_store/feature/auth/presentation/view/send_email_view.dart';
import 'package:clothing_store/feature/auth/presentation/view/sign_up_view.dart';
import 'package:clothing_store/feature/auth/presentation/view/tell_us_about_youself.dart';
import 'package:clothing_store/feature/auth/presentation/viewmodel/auth_view_model.dart';
import 'package:clothing_store/feature/auth/presentation/widget/forget_password_view.dart';
import 'package:clothing_store/feature/auth/presentation/widget/sign_in_email_view.dart';
import 'package:clothing_store/feature/auth/presentation/widget/sign_in_password_view.dart';
import 'package:clothing_store/feature/cart/presentation/view/cart_view.dart';
import 'package:clothing_store/feature/home/presentation/view/all_categories_view.dart';
import 'package:clothing_store/feature/home/presentation/view/app_section.dart';
import 'package:clothing_store/feature/home/presentation/view/category_grid_view.dart';
import 'package:clothing_store/feature/home/presentation/view/product_view.dart';
import 'package:clothing_store/feature/home/presentation/view_model/favourte_vm.dart';
import 'package:clothing_store/feature/home/presentation/view_model/home_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class Routes {
  static const String signInView = "SIGN-IN-VIEW";
  static const String signupView = "SIGN-UP-VIEW";
  static const String sendEmailView = "SEND-EMAIL-VIEW";
  static const String aboutYouView = "ABOUT-YOURSELF-VIEW";
  static const String appSection = "APP-SECTION";
  static const String signInEmailView = "SIGN-IN-EMAIL-VIEW";
  static const String signInPasswordView = "SIGN-IN-PASSWORD-VIEW";
  static const String forgetPasswordView = "FORGET-PASSWORD-VIEW";
  static const String allCategoriesView = "ALL-CATEGORIES-VIEW";
  static const String specifiCategoryView = "SPECIFI-CATEGORY-VIEW";
  static const String productView = "PRODUCT-VIEW";
  static const String cartView = "CART-VIEW";
}

Route onGenerateRoute(RouteSettings routes) {
  switch (routes.name) {
    case Routes.signInView:
      return MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => getIt.get<AuthViewModel>(),
          child: SignInView(),
        ),
      );
    case Routes.signupView:
      return MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => getIt.get<AuthViewModel>(),
          child: SignUpView(),
        ),
      );
    case Routes.sendEmailView:
      return MaterialPageRoute(builder: (context) => SendEmailView());
    case Routes.productView:
      return MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => getIt.get<FavourteVM>(),
          child: ProductView(),
        ),
        settings: routes,
      );
    case Routes.aboutYouView:
      return MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => getIt.get<AuthViewModel>(),
          child: AboutYouView(),
        ),
        settings: routes,
      );
    case Routes.cartView:
      return MaterialPageRoute(builder: (context) => CartView());

    case Routes.signInEmailView:
      return MaterialPageRoute(builder: (context) => SignInEmailView());
    case Routes.specifiCategoryView:
      return MaterialPageRoute(
        builder: (context) => CategoryGridView(),
        settings: routes,
      );

    case Routes.forgetPasswordView:
      return MaterialPageRoute(
        builder: (context) => ForgetPasswordView(),
        settings: routes,
      );

    case Routes.signInPasswordView:
      return MaterialPageRoute(
        builder: (context) => SignInPasswordView(),
        settings: routes,
      );
    case Routes.appSection:
      return MaterialPageRoute(builder: (context) => AppSection());
    case Routes.allCategoriesView:
      return MaterialPageRoute(
        settings: routes,
        builder: (context) => BlocProvider.value(
          value: getIt.get<HomeVm>()..getCategories(),
          child: AllCategoriesView(),
        ),
      );
    default:
      return _unKnownPage();
  }
}

MaterialPageRoute _unKnownPage() {
  return MaterialPageRoute(
    builder: (context) => Scaffold(
      body: Center(child: Text("UnKnown Page", style: context.appTheme.bold24)),
    ),
  );
}
