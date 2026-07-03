import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashView extends GetView {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  body: Container(
    width: double.infinity,
    height: double.infinity,
    decoration: const BoxDecoration(
      image: DecorationImage(
        image: AssetImage("assets/images/logo.png"),
        fit: BoxFit.cover,
      ),
    ),
   
  ),
);
  }
}


