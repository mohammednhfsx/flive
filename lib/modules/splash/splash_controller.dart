import 'package:get/get.dart';
import '../../core/constants/app_constants.dart';
import '../../routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigateToMain();
  }

  Future<void> _navigateToMain() async {
    await Future.delayed(AppConstants.splashDuration);
    Get.offNamed(AppRoutes.main);
  }
}
