
// import 'package:flive/controller/setting_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../core/theme/app_colors.dart';


// class SettingsView extends GetView<SettingsViewController> {
//   const SettingsView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('settings'.tr)),
//       body: ListView(
//         padding: const EdgeInsets.all(16),
//         children: [
//           _SectionTitle(title: 'theme'.tr),
//           const SizedBox(height: 8),
//           Obx(() => _ThemeSelector(
//                 current: controller.themeController.themeMode.value,
//                 onChanged: controller.setTheme,
//               )),
//           const SizedBox(height: 24),
//           _SectionTitle(title: 'language'.tr),
//           const SizedBox(height: 8),
//           Obx(() => _LanguageSelector(
//                 current: controller.localeController.locale.value.languageCode,
//                 onChanged: controller.setLanguage,
//               )),
//           const SizedBox(height: 24),
//           _SectionTitle(title: 'notifications'.tr),
//           const SizedBox(height: 8),
//           Obx(() {
//             final settings = controller.settingsController;
//             return Card(
//               child: Column(
//                 children: [
//                   SwitchListTile(
//                     title: Text('enable_notifications'.tr),
//                     value: settings.notificationsEnabled.value,
//                     activeThumbColor: AppColors.homeDark_Purple,
//                     onChanged: settings.toggleNotifications,
//                   ),
//                   const Divider(height: 1),
//                   SwitchListTile(
//                     title: Text('match_reminders'.tr),
//                     value: settings.matchReminders.value,
//                     activeThumbColor: AppColors.homeDark_Purple,
//                     onChanged: settings.toggleMatchReminders,
//                   ),
//                   const Divider(height: 1),
//                   SwitchListTile(
//                     title: Text('goal_alerts'.tr),
//                     value: settings.goalAlerts.value,
//                     activeThumbColor: AppColors.homeDark_Purple,
//                     onChanged: settings.toggleGoalAlerts,
//                   ),
//                   const Divider(height: 1),
//                   SwitchListTile(
//                     title: Text('news_alerts'.tr),
//                     value: settings.newsAlerts.value,
//                     activeThumbColor: AppColors.homeDark_Purple,
//                     onChanged: settings.toggleNewsAlerts,
//                   ),
//                 ],
//               ),
//             );
//           }),
//           const SizedBox(height: 24),
//           _SectionTitle(title: 'about'.tr),
//           const SizedBox(height: 8),
//           Card(
//             child: ListTile(
//               leading: const Icon(Icons.info_outline),
//               title: Text('app_name'.tr),
//               subtitle: Text('${'version'.tr} 1.0.0'),
//             ),
//           ),
//           const SizedBox(height: 80),
//         ],
//       ),
//     );
//   }
// }

// class _SectionTitle extends StatelessWidget {
//   const _SectionTitle({required this.title});
//   final String title;

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       title,
//       style: Theme.of(context).textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//             color: AppColors.darkTextSecondary,
//           ),
//     );
//   }
// }

// class _ThemeSelector extends StatelessWidget {
//   const _ThemeSelector({required this.current, required this.onChanged});

//   final ThemeMode current;
//   final ValueChanged<ThemeMode> onChanged;

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Column(
//         children: [
//           RadioListTile<ThemeMode>(
//             title: Text('light_mode'.tr),
//             secondary: const Icon(Icons.light_mode),
//             value: ThemeMode.light,
//             groupValue: current,
//             activeColor: AppColors.homeDark_Purple,
//             onChanged: (v) => onChanged(v!),
//           ),
//           const Divider(height: 1),
//           RadioListTile<ThemeMode>(
//             title: Text('dark_mode'.tr),
//             secondary: const Icon(Icons.dark_mode),
//             value: ThemeMode.dark,
//             groupValue: current,
//             activeColor: AppColors.homeDark_Purple,
//             onChanged: (v) => onChanged(v!),
//           ),
//           const Divider(height: 1),
//           RadioListTile<ThemeMode>(
//             title: Text('system_mode'.tr),
//             secondary: const Icon(Icons.brightness_auto),
//             value: ThemeMode.system,
//             groupValue: current,
//             activeColor: AppColors.homeDark_Purple,
//             onChanged: (v) => onChanged(v!),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _LanguageSelector extends StatelessWidget {
//   const _LanguageSelector({required this.current, required this.onChanged});

//   final String current;
//   final ValueChanged<String> onChanged;

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Column(
//         children: [
//           RadioListTile<String>(
//             title: Text('english'.tr),
//             value: 'en',
//             groupValue: current,
//             activeColor: AppColors.homeDark_Purple,
//             onChanged: (v) => onChanged(v!),
//           ),
//           const Divider(height: 1),
//           RadioListTile<String>(
//             title: Text('arabic'.tr),
//             value: 'ar',
//             groupValue: current,
//             activeColor: AppColors.homeDark_Purple,
//             onChanged: (v) => onChanged(v!),
//           ),
//         ],
//       ),
//     );
//   }
// }
