import 'package:flive/controller/match_details_controller.dart';
import 'package:get/get.dart';

class MatchDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => MatchDetailsController(),
    );
  }
}