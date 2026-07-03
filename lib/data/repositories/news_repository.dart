import '../../core/constants/app_constants.dart';
import '../dummy/dummy_data.dart';
import '../models/news_model.dart';

class NewsRepository {
  Future<List<NewsModel>> getNews() async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.news;
  }
}

class SearchRepository {
  Future<List<SearchResultModel>> search(String query) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return DummyData.search(query);
  }
}
