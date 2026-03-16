import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  // Light Mode Themes
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightModeBackgroundColor,
    primaryColor: AppColors.lightModePrimaryTextColor,
    dividerColor: AppColors.borderColor,

    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.lightModeBackgroundColor,
      iconTheme: IconThemeData(color: AppColors.lightModeIconColor),
      titleTextStyle: TextStyle(
        color: AppColors.lightModePrimaryTextColor,
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      shape: Border(
        bottom: BorderSide(
          color: AppColors.borderColor,
          width: 1,
        ),
      ),
    ),

    iconTheme: const IconThemeData(color: AppColors.lightModeIconColor),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.lightModePrimaryTextColor),
      bodyMedium: TextStyle(color: AppColors.lightModeSecondaryTextColor),
      titleLarge: TextStyle(
        color: AppColors.lightModePrimaryTextColor,
        fontWeight: FontWeight.bold,
      ),
    ),

    dividerTheme: const DividerThemeData(
      color: AppColors.borderColor,
      thickness: 1,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.lightModeBackgroundColor,
      selectedItemColor: AppColors.lightModePrimaryTextColor,
      unselectedItemColor: AppColors.lightModeSecondaryTextColor,
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.lightModePrimaryTextColor,
      foregroundColor: Colors.white,
    ),
  );

  // Dark Mode Themes
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkModeBackgroundColor,
    primaryColor: AppColors.darkModePrimaryTextColor,
    dividerColor: AppColors.borderColor,

    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.darkModeBackgroundColor,
      iconTheme: IconThemeData(color: AppColors.darkModeIconColor),
      titleTextStyle: TextStyle(
        color: AppColors.darkModePrimaryTextColor,
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      shape: Border(
        bottom: BorderSide(
          color: AppColors.borderColor,
          width: 1,
        ),
      ),
    ),

    iconTheme: const IconThemeData(color: AppColors.darkModeIconColor),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.darkModePrimaryTextColor),
      bodyMedium: TextStyle(color: AppColors.darkModeSecondaryTextColor),
      titleLarge: TextStyle(
        color: AppColors.darkModePrimaryTextColor,
        fontWeight: FontWeight.bold,
      ),
    ),

    dividerTheme: const DividerThemeData(
      color: AppColors.borderColor,
      thickness: 1,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkModeBackgroundColor,
      selectedItemColor: AppColors.darkModePrimaryTextColor,
      unselectedItemColor: AppColors.darkModeSecondaryTextColor,
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.darkModePrimaryTextColor,
      foregroundColor: Colors.black,
    ),
  );
}
