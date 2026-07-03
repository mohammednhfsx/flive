import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/news_model.dart';
import '../../data/repositories/news_repository.dart';

class SearchViewController extends GetxController {
  final SearchRepository _repository = Get.find<SearchRepository>();

  final searchController = TextEditingController();
  final RxList<SearchResultModel> results = <SearchResultModel>[].obs;
  final RxBool isSearching = false.obs;
  final RxString selectedFilter = 'all'.obs;

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      results.clear();
      return;
    }
    isSearching.value = true;
    try {
      results.assignAll(await _repository.search(query));
    } finally {
      isSearching.value = false;
    }
  }

  List<SearchResultModel> get filteredResults {
    if (selectedFilter.value == 'all') return results;
    final type = switch (selectedFilter.value) {
      'teams' => SearchResultType.team,
      'players' => SearchResultType.player,
      'matches' => SearchResultType.match,
      'leagues' => SearchResultType.league,
      _ => null,
    };
    if (type == null) return results;
    return results.where((r) => r.type == type).toList();
  }

  void setFilter(String filter) => selectedFilter.value = filter;
}
