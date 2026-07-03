import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/locale_controller.dart';
import '../../controller/settings_controller.dart';
import '../../controller/theme_controller.dart';

class SettingsViewController extends GetxController {
  ThemeController get themeController => Get.find<ThemeController>();
  LocaleController get localeController => Get.find<LocaleController>();
  SettingsController get settingsController => Get.find<SettingsController>();

  void setTheme(ThemeMode mode) => themeController.setThemeMode(mode);
  void setLanguage(String code) => localeController.setLocale(code);
}
