import 'package:flive/Repository/fixture_repository.dart';
import 'package:flive/models/fixture_model.dart';
import 'package:get/get.dart';

class FixtureController extends GetxController {
  final FixtureRepository _fixtureRepository = FixtureRepository();
  final fixtures = <FixtureModel>[].obs;
  final isloading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchFixtures(date: DateTime.now(),);

  }

  Future<void> fetchFixtures({required DateTime date,  bool showLoading = true,}) async {
    try {
     if (showLoading) {
      isloading.value = true;
    }
      

      final result = await _fixtureRepository.getFixtures(date: date);

      fixtures.assignAll(result);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
       if (showLoading) {
      isloading.value = false;
    }
    }
  }
  
}
