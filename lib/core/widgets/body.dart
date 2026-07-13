import 'package:flive/controller/home_controller.dart';
import 'package:flive/core/theme/app_colors.dart';
import 'package:flive/core/widgets/date_selector_section.dart';
import 'package:flive/core/widgets/match_group_section.dart';
import 'package:flive/core/widgets/shimmer/shimmer_loading.dart';
import 'package:flive/core/widgets/slider_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class Body extends GetView<HomeController> {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.homeDark_Purple,
      backgroundColor: Colors.white,
      onRefresh: controller.refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
            Obx(() => AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          child: controller.isChangingDate.value
              ? const LinearProgressIndicator(
                  minHeight: 2,
                  color: AppColors.homeDark_Purple,
                )
              : const SizedBox(height: 2),
        )),
          const SizedBox(height: 10),
          const DateSelectorSection(),
          const SizedBox(height: 30),
          const SliderSection(),
          const SizedBox(height: 20),
       Obx(() {
  if (controller.isLoading.value) {
    return const MatchTileListShimmer();
  }

  if (controller.fixtures.isEmpty) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Text("لا توجد مباريات"),
      ),
    );
  }

 return Column(
  children: [

    MatchGroupSection(
      title: "المباشرة",
      
      groups: controller.liveGroups.entries.toList(),
    ),

    MatchGroupSection(
      title: "القادمة",
     
      groups: controller.upcomingGroups.entries.toList(),
    ),

    MatchGroupSection(
      title: "المنتهية",
     
      groups: controller.finishedGroups.entries.toList(),
    ),

  ],
);
}),

          
    ]));
  }
}
