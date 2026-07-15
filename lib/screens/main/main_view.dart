import 'package:flive/screens/favorites/favorites_view.dart';
import 'package:flive/screens/league_screen.dart';
import 'package:flive/screens/news_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home/home_view.dart';
import '../../controller/main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  static const _pages = [
    HomeView(),
    LeagueScreen(),
    FavoritesView(),
    NewsView(),
    // SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: _pages,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.currentIndex.value,
          onDestinationSelected: controller.changeTab,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: 'home'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.emoji_events_outlined),
              selectedIcon: const Icon(Icons.emoji_events),
              label: 'leagues'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.favorite_outline),
              selectedIcon: const Icon(Icons.favorite),
              label: 'favorites'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.newspaper_outlined),
              selectedIcon: const Icon(Icons.newspaper),
              label: 'news'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings),
              label: 'settings'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
