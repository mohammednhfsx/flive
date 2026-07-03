import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../core/constants/app_constants.dart';

class SettingsController extends GetxController {
  final _storage = GetStorage();

  final RxBool notificationsEnabled = true.obs;
  final RxBool matchReminders = true.obs;
  final RxBool goalAlerts = true.obs;
  final RxBool newsAlerts = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  void _loadSettings() {
    notificationsEnabled.value =
        _storage.read<bool>(AppConstants.storageNotificationsKey) ?? true;
    matchReminders.value = _storage.read<bool>('match_reminders') ?? true;
    goalAlerts.value = _storage.read<bool>('goal_alerts') ?? true;
    newsAlerts.value = _storage.read<bool>('news_alerts') ?? false;
  }

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
    _storage.write(AppConstants.storageNotificationsKey, value);
  }

  void toggleMatchReminders(bool value) {
    matchReminders.value = value;
    _storage.write('match_reminders', value);
  }

  void toggleGoalAlerts(bool value) {
    goalAlerts.value = value;
    _storage.write('goal_alerts', value);
  }

  void toggleNewsAlerts(bool value) {
    newsAlerts.value = value;
    _storage.write('news_alerts', value);
  }
}
