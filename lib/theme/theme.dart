import 'package:flutter/material.dart';

class AppColors {
  static const Color darkColor = Color(0xFF191512);
  static const Color brightGreen = Color(0xFF88E23B);
  static const Color lightGreen = Color(0xFF60A86F);
}

class AppBottomNavigationTheme {
  static const BottomNavigationBarThemeData darkTheme =
      BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkColor,
        showUnselectedLabels: false,
        selectedItemColor: AppColors.brightGreen,
        unselectedItemColor: AppColors.lightGreen,
        elevation: 8.0,
        type: BottomNavigationBarType.fixed,
      );
}
