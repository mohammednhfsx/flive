import 'package:get/get.dart';
import '../../data/repositories/news_repository.dart';
import 'news_controller.dart';

class NewsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewsRepository>(() => NewsRepository());
    Get.lazyPut<NewsController>(() => NewsController());
  }
}
