import 'package:flive/controller/home_controller.dart';
import 'package:flive/core/widgets/home_header.dart';
import 'package:flive/core/widgets/shimmer/shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class Header extends GetView<HomeController> {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.isLoading.value
          ? const HomeHeaderShimmer()
          : const HomeHeader();
    });
  }
}