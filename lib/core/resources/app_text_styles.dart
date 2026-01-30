import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle blackColor35Bold = TextStyle(
    fontSize: 35,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static const TextStyle pinkColor14Medium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.pinkColor,
  );

  static const TextStyle pinkColor14Normal = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.pinkColor,
  );

  static const TextStyle blackColor16SemiBold = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 16,
    color: Colors.black,
  );
}
