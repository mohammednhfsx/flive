import 'package:flive/bindings/fixture_binding.dart';
import 'package:flive/bindings/match_details_binding.dart';
import 'package:flive/screens/match/match_details_screen.dart';
import 'package:flive/screens/veiw_fixture.dart';
import 'package:get/get.dart';

import '../bindings/main_binding.dart';
import '../screens/main/main_view.dart';

import '../bindings/splash_binding.dart';
import '../screens/splashscreen/splash_view.dart';

import 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial =  AppRoutes.splash;

  static final routes = [
      GetPage(
      name: AppRoutes.FixturesView,
      page: () => const FixturesView(),
      binding: FixtureBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainView(),
      binding: MainBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
   name: AppRoutes.matchDetails,
   page: () => const MatchDetailsScreen(),
   binding: MatchDetailsBinding(),
),
  
  
  ];
}
