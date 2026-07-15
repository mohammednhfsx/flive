import 'package:flive/controller/home_controller.dart';
import 'package:flive/core/widgets/date_selector.dart';
import 'package:flive/core/widgets/shimmer/date_selector_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class DateSelectorSection extends GetView<HomeController> {
  const DateSelectorSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.isLoading.value
          ? const DateSelectorShimmer()
          : DateSelector(
              selectedDate: controller.selectedDate.value,
              onDateSelected: controller.changeDate,
            );
    });
  }
}