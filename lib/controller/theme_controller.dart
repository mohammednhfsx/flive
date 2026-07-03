import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../core/constants/app_constants.dart';

class ThemeController extends GetxController {
  final _storage = GetStorage();
  final Rx<ThemeMode> themeMode = ThemeMode.dark.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  void _loadTheme() {
    final saved = _storage.read<String>(AppConstants.storageThemeKey);
    if (saved == 'light') {
      themeMode.value = ThemeMode.light;
    } else if (saved == 'system') {
      themeMode.value = ThemeMode.system;
    } else {
      themeMode.value = ThemeMode.dark;
    }
  }

  void setThemeMode(ThemeMode mode) {
    themeMode.value = mode;
    Get.changeThemeMode(mode);
    _storage.write(AppConstants.storageThemeKey, mode.name);
  }

  bool get isDark => themeMode.value == ThemeMode.dark;
}
