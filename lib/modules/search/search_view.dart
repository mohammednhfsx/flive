import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/news_card.dart';
import '../../data/models/news_model.dart';
import '../../routes/app_routes.dart';
import 'search_controller.dart';

class SearchView extends GetView<SearchViewController> {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: controller.searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'search_hint'.tr,
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.grey.shade500),
          ),
          onChanged: (q) => controller.search(q),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          _FilterChips(controller: controller),
          Expanded(
            child: Obx(() {
              if (controller.isSearching.value) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primaryGreen),
                );
              }
              final items = controller.filteredResults;
              if (controller.searchController.text.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search, size: 64, color: Colors.grey.shade400),
                      const SizedBox(height: 16),
                      Text('search_hint'.tr,
                          style: TextStyle(color: Colors.grey.shade600)),
                    ],
                  ),
                );
              }
              if (items.isEmpty) {
                return Center(child: Text('no_results'.tr));
              }
              return ListView.builder(
                itemCount: items.length,
                itemBuilder: (_, i) {
                  final result = items[i];
                  return SearchResultTile(
                    result: result,
                    onTap: () => _navigateToResult(result),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  void _navigateToResult(SearchResultModel result) {
    switch (result.type) {
      case SearchResultType.team:
        Get.toNamed(AppRoutes.team, arguments: result.id);
      case SearchResultType.player:
        Get.toNamed(AppRoutes.player, arguments: result.id);
      case SearchResultType.match:
        Get.toNamed(AppRoutes.matchDetail, arguments: result.id);
      case SearchResultType.league:
        Get.toNamed(AppRoutes.league, arguments: result.id);
    }
  }
}

class _FilterChips extends StatelessWidget {
  const _FilterChips({required this.controller});
  final SearchViewController controller;

  @override
  Widget build(BuildContext context) {
    final filters = [
      ('all', 'all'.tr),
      ('teams', 'teams'.tr),
      ('players', 'players'.tr),
      ('matches', 'matches'.tr),
      ('leagues', 'leagues'.tr),
    ];

    return Obx(() {
      final selected = controller.selectedFilter.value;
      return SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: filters.map((f) {
              final isSelected = selected == f.$1;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(f.$2, style: const TextStyle(fontSize: 12)),
                  selected: isSelected,
                  onSelected: (_) => controller.setFilter(f.$1),
                  selectedColor: AppColors.primaryGreen.withValues(alpha: 0.2),
                  checkmarkColor: AppColors.primaryGreen,
                ),
              );
            }).toList(),
          ),
        );
    });
  }
}
