import 'package:flive/Repository/fixture_repository.dart';
import 'package:get/get.dart';

import '../controller/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
     Get.lazyPut<FixtureRepository>(() => FixtureRepository());
   
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
