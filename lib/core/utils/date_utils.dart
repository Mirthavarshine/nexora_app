// lib/core/utils/date_utils.dart
class AppDateUtils {
  AppDateUtils._();

  static String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2,'0')}/'
           '${date.month.toString().padLeft(2,'0')}/'
           '${date.year}';
  }

  static String formatTime(DateTime date) {
    final hour   = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  static bool isUpcoming(DateTime date) => date.isAfter(DateTime.now());
}