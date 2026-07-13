import 'package:flive/controller/home_controller.dart';
import 'package:flive/core/widgets/body.dart';
import 'package:flive/core/widgets/header.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Header(),
      ),
      body: const SafeArea(
        child: Body(),
      ),
    );
  }
}