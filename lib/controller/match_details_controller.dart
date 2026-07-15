import 'package:flive/models/fixture_model.dart';
import 'package:get/get.dart';

class MatchDetailsController extends GetxController {
  late final FixtureModel fixture;

@override
void onInit() {
  super.onInit();

  print("Arguments = ${Get.arguments}");

  if (Get.arguments != null) {
    fixture = Get.arguments as FixtureModel;
  }
}
}