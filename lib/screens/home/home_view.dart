import 'package:flive/controller/home_controller.dart';
import 'package:flive/core/theme/app_colors.dart';
import 'package:flive/core/widgets/home_header.dart';
import 'package:flive/core/widgets/league_chip.dart';
import 'package:flive/core/widgets/match_card/match_card.dart';
import 'package:flive/core/widgets/match_card/match_slider.dart';
import 'package:flive/core/widgets/match_card/match_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, title: HomeHeader()),
      body: SafeArea(
        child: Obx(() {
          // حالة التحميل
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          // حالة الخطأ
          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(controller.errorMessage.value),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: controller.refresh,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          // ما فيه مباريات
          if (controller.filteredMatches.isEmpty) {
            return const Center(child: Text('لا توجد مباريات'));
          }

          // تحويل قائمة FixtureModel إلى MatchData وعرضها بالسلايدر
          final fixtures = controller.liveMatches.isNotEmpty
              ? controller.liveMatches
              : controller.upcomingMatches;

          return ListView(
            children: [
              SizedBox(height: 20),
              Obx(
                () => SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: controller.leagues.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      return LeagueChip(
                        title: controller.leagues[index].name,
                        logo: controller.leagues[index].logo,
                        isSelected:
                            controller.selectedLeagueIndex.value == index,
                        onTap: () {},
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  "Live Match",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.homeDark_Border,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              MatchCardSlider(fixtures: fixtures),
              const SizedBox(height: 20),
              Padding(
               padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  "All Matchs",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.homeDark_Border,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.filteredMatches.length,
                itemBuilder: (_, index) {
                  return MatchTile(fixture: controller.filteredMatches[index]);
                },
              ),
            ],
          );
        }),
      ),
    );
  }
}
