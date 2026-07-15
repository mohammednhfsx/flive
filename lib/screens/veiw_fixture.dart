import 'package:flive/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/fixture_controller.dart';

class FixturesView extends GetView<FixtureController> {
  const FixturesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fixtures")),
      body: Obx(() {
        if (controller.isloading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.homeDark_CardGradientEnd,
            ),
          );
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        return ListView.builder(
          itemCount: controller.fixtures.length,
          itemBuilder: (context, index) {
            final fixture = controller.fixtures[index];
            return Center(
              child: ListTile(
                title: Text(
                  "${fixture.teams.home.name} vs ${fixture.teams.away.name}",
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

