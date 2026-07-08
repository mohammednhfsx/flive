import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primaryGreen,
      scaffoldBackgroundColor: AppColors.lightBackground,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryGreen,
        secondary: AppColors.primaryGreenDark,
        surface: AppColors.lightSurface,
        error: AppColors.accentRed,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.lightTextPrimary,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: AppColors.lightSurface,
        foregroundColor: AppColors.lightTextPrimary,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      cardTheme: CardThemeData(
        color: AppColors.lightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.lightDivider,
        thickness: 1,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.lightSurface,
        selectedItemColor: AppColors.primaryGreen,
        unselectedItemColor: AppColors.lightTextSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: AppColors.primaryGreen,
        unselectedLabelColor: AppColors.lightTextSecondary,
        indicatorColor: AppColors.primaryGreen,
        indicatorSize: TabBarIndicatorSize.label,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.lightBackground,
        selectedColor: AppColors.primaryGreen.withValues(alpha: 0.15),
        labelStyle: const TextStyle(fontSize: 13),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      fontFamily: 'Roboto',
      navigationBarTheme: NavigationBarThemeData(
  backgroundColor: AppColors.lightSurface,
  indicatorColor: AppColors.homeLight_Purple.withValues(alpha: 0.15),
  iconTheme: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.selected)) {
      return const IconThemeData(color: AppColors.homeLight_Purple);
    }
    return const IconThemeData(color: AppColors.lightTextSecondary);
  }),
  labelTextStyle: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.selected)) {
      return const TextStyle(
        color: AppColors.homeLight_Purple,
        fontWeight: FontWeight.w600,
        fontSize: 12,
      );
    }
    return const TextStyle(
      color: AppColors.lightTextSecondary,
      fontSize: 12,
    );
  }),
),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryGreen,
      scaffoldBackgroundColor: AppColors.darkBackground,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryGreen,
        secondary: AppColors.primaryGreenDark,
        surface: AppColors.darkSurface,
        error: AppColors.accentRed,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.darkTextPrimary,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.darkTextPrimary,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.darkDivider,
        thickness: 1,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkSurface,
        selectedItemColor: AppColors.primaryGreen,
        unselectedItemColor: AppColors.darkTextSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: AppColors.primaryGreen,
        unselectedLabelColor: AppColors.darkTextSecondary,
        indicatorColor: AppColors.primaryGreen,
        indicatorSize: TabBarIndicatorSize.label,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.darkCard,
        selectedColor: AppColors.primaryGreen.withValues(alpha: 0.2),
        labelStyle: const TextStyle(fontSize: 13),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      fontFamily: 'Roboto',
      navigationBarTheme: NavigationBarThemeData(
  backgroundColor: AppColors.darkSurface,
  indicatorColor: AppColors.homeDark_Purple.withValues(alpha: 0.2),
  iconTheme: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.selected)) {
      return const IconThemeData(color: AppColors.homeDark_Purple);
    }
    return const IconThemeData(color: AppColors.darkTextSecondary);
  }),
  labelTextStyle: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.selected)) {
      return const TextStyle(
        color: AppColors.homeDark_Purple,
        fontWeight: FontWeight.w600,
        fontSize: 12,
      );
    }
    return const TextStyle(
      color: AppColors.darkTextSecondary,
      fontSize: 12,
    );
  }),
),
    );
  }

  // ===== HOME SCREEN COLOR HELPERS =====
  
  /// احصل على لون البنفسج حسب الـ Mode
  static Color getHomePurple(bool isDark) =>
      isDark ? AppColors.homeDark_Purple : AppColors.homeLight_Purple;

  /// احصل على لون البنفسج الفاتح حسب الـ Mode
  static Color getHomePurpleLight(bool isDark) =>
      isDark ? AppColors.homeDark_PurpleLight : AppColors.homeLight_PurpleLight;

  /// احصل على لون نص البنفسج حسب الـ Mode
  static Color getHomePurpleText(bool isDark) =>
      isDark ? AppColors.homeDark_PurpleText : AppColors.homeLight_PurpleText;

  /// احصل على لون النص الرئيسي للـ Home حسب الـ Mode
  static Color getHomeTextPrimary(bool isDark) =>
      isDark ? AppColors.homeDark_TextPrimary : AppColors.homeLight_TextPrimary;

  /// احصل على لون النص الثانوي للـ Home حسب الـ Mode
  static Color getHomeTextSecondary(bool isDark) =>
      isDark ? AppColors.homeDark_TextSecondary : AppColors.homeLight_TextSecondary;

  /// احصل على لون الحدود للـ Home حسب الـ Mode
  static Color getHomeBorder(bool isDark) =>
      isDark ? AppColors.homeDark_Border : AppColors.homeLight_Border;

  /// احصل على لون المباراة المباشرة حسب الـ Mode
  static Color getHomeLiveRed(bool isDark) =>
      isDark ? AppColors.homeDark_LiveRed : AppColors.homeLight_LiveRed;

  /// احصل على خلفية المباراة المباشرة حسب الـ Mode
  static Color getHomeLiveRedBg(bool isDark) =>
      isDark ? AppColors.homeDark_LiveRedBg : AppColors.homeLight_LiveRedBg;

  /// احصل على ألوان Gradient البطاقة حسب الـ Mode
  static List<Color> getHomeCardGradient(bool isDark) =>
      isDark
          ? [
              AppColors.homeDark_CardGradientStart,
              AppColors.homeDark_CardGradientMid,
              AppColors.homeDark_CardGradientEnd,
            ]
          : [
              AppColors.homeLight_CardGradientStart,
              AppColors.homeLight_CardGradientMid,
              AppColors.homeLight_CardGradientEnd,
            ];

  /// احصل على خلفية الـ Home حسب الـ Mode
  static Color getHomeBackground(bool isDark) =>
      isDark ? const Color(0xFF1A1625) : const Color(0xffF6F6F6);
}