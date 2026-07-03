import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/news_card.dart';
import '../../core/widgets/shimmer_loading.dart';
import 'news_controller.dart';

class NewsView extends GetView<NewsController> {
  const NewsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('news'.tr)),
      body: Obx(() {
        if (controller.isLoading.value) {
          return ListView.builder(
            itemCount: 4,
            itemBuilder: (_, _) => const NewsCardShimmer(),
          );
        }
        return RefreshIndicator(
          onRefresh: controller.refresh,
          color: AppColors.primaryGreen,
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: 80),
            itemCount: controller.newsList.length,
            itemBuilder: (_, index) =>
                NewsCard(news: controller.newsList[index]),
          ),
        );
      }),
    );
  }
}
