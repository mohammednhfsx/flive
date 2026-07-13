import 'package:flive/controller/home_controller.dart';
import 'package:flive/core/widgets/match_card/match_slider.dart';
import 'package:flive/core/widgets/shimmer/shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class SliderSection extends GetView<HomeController> {
  const SliderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const MatchCardSliderShimmer();
      }

      return MatchCardSlider(
        fixtures: controller.filteredMatches,
      );
    });
  }
}