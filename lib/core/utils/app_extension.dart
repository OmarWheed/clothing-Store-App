import 'package:clothing_store/core/config/theme/app_theme.dart';
import 'package:flutter/material.dart';

extension AppThemeContext on BuildContext {

  AppTextStyleExtension get appTheme {
    final ext = Theme.of(this).extension<AppTextStyleExtension>();
    return ext ?? AppTextStyleExtension.light;
  }
}
