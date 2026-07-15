import 'package:flive/controller/match_details_controller.dart';
import 'package:flive/core/widgets/matchDetailsWidgets/match_details_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class MatchDetailsScreen extends GetView<MatchDetailsController> {
  const MatchDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      body: MatchDetailsAppbar(
        title: controller.fixture.leagueName,
      ),
    );
  }
}




