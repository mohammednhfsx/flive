import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

static String formatApiDate(DateTime data) {
  return DateFormat('yyy-mm-dd').format(data);
}

  static String formatMatchTime(DateTime date, {String locale = 'en'}) {
    return DateFormat('HH:mm', locale).format(date);
  }

  static String formatMatchDate(DateTime date, {String locale = 'en'}) {
    return DateFormat('EEE, dd MMM', locale).format(date);
  }

  static String formatFullDate(DateTime date, {String locale = 'en'}) {
    return DateFormat('dd MMMM yyyy', locale).format(date);
  }

  static String formatRelative(DateTime date, {String locale = 'en'}) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) return locale == 'ar' ? 'الآن' : 'Now';
    if (diff.inHours < 1) {
      return locale == 'ar'
          ? 'منذ ${diff.inMinutes} د'
          : '${diff.inMinutes}m ago';
    }
    if (diff.inDays < 1) {
      return locale == 'ar'
          ? 'منذ ${diff.inHours} س'
          : '${diff.inHours}h ago';
    }
    return formatMatchDate(date, locale: locale);
  }
}
