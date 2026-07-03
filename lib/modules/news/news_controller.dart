import 'package:get/get.dart';
import '../../data/models/news_model.dart';
import '../../data/repositories/news_repository.dart';

class NewsController extends GetxController {
  final NewsRepository _repository = Get.find<NewsRepository>();

  final RxBool isLoading = true.obs;
  final RxList<NewsModel> newsList = <NewsModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadNews();
  }

  Future<void> loadNews() async {
    isLoading.value = true;
    try {
      newsList.assignAll(await _repository.getNews());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  Future<void> refresh() => loadNews();
}
