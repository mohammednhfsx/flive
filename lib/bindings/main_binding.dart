import 'package:get/get.dart';
import '../controller/locale_controller.dart';
import '../controller/settings_controller.dart';
import '../controller/theme_controller.dart';

import 'home_binding.dart';

import '../controller/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThemeController>(() => ThemeController(), fenix: true);
    Get.lazyPut<LocaleController>(() => LocaleController(), fenix: true);
    Get.lazyPut<SettingsController>(() => SettingsController(), fenix: true);
      //   Get.lazyPut<SettingsViewController>(
      // () => SettingsViewController(),
      // fenix: true,);
    HomeBinding().dependencies();
    Get.put(MainController());
  }
}
