import 'package:get/get.dart';
import '../../data/repositories/news_repository.dart';
import 'search_controller.dart';

class SearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchRepository>(() => SearchRepository());
    Get.put(SearchViewController());
  }
}
