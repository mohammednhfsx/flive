import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../core/constants/app_constants.dart';

class LocaleController extends GetxController {
  final _storage = GetStorage();
  final Rx<Locale> locale = const Locale('en').obs;

  @override
  void onInit() {
    super.onInit();
    _loadLocale();
  }

  void _loadLocale() {
    final saved = _storage.read<String>(AppConstants.storageLocaleKey);
    if (saved == 'ar') {
      locale.value = const Locale('ar');
    } else {
      locale.value = const Locale('en');
    }
    Get.updateLocale(locale.value);
  }

  void setLocale(String languageCode) {
    locale.value = Locale(languageCode);
    Get.updateLocale(locale.value);
    _storage.write(AppConstants.storageLocaleKey, languageCode);
  }

  bool get isArabic => locale.value.languageCode == 'ar';
}
