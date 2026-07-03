import 'package:get/get.dart';
import '../../controller/locale_controller.dart';
import '../../controller/settings_controller.dart';
import '../../controller/theme_controller.dart';
import '../favorites/favorites_binding.dart';
import '../home/home_binding.dart';
import '../leagues/leagues_binding.dart';
import '../news/news_binding.dart';
import '../settings/settings_binding.dart';
import 'main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThemeController>(() => ThemeController(), fenix: true);
    Get.lazyPut<LocaleController>(() => LocaleController(), fenix: true);
    Get.lazyPut<SettingsController>(() => SettingsController(), fenix: true);
    HomeBinding().dependencies();
    LeaguesBinding().dependencies();
    FavoritesBinding().dependencies();
    NewsBinding().dependencies();
    SettingsBinding().dependencies();
    Get.put(MainController());
  }
}
