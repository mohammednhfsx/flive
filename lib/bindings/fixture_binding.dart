import 'package:flive/controller/fixture_controller.dart';
import 'package:get/get.dart';

class FixtureBinding  extends Bindings {
@override
  void dependencies() {
    Get.lazyPut<FixtureController>(()=>FixtureController());
  }
}