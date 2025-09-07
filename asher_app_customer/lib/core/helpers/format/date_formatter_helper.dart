
import 'package:intl/intl.dart';
import 'package:asher_app_customer/generated/l10n.dart';

class DateFormatter {
  // تنسيق ثابت لتوحيد شكل التواريخ (مثال: 2025-07-07)
  static final DateFormat _standardFormat = DateFormat('yyyy-MM-dd', 'en_US');
  static final DateFormat _longDateFormat = DateFormat('d MMMM yyyy');
  // تنسيق مع الوقت الكامل ISO 8601
  static String toIso8601(DateTime date) {
    return date.toUtc().toIso8601String(); // 2025-07-07T00:00:00.000Z
  }

  // تنسيق ثابت إلى نص
  static String formatStandard(DateTime date) {
    return _standardFormat.format(date); // 2025-07-07
  }

  // تحويل من نص (بصيغة yyyy-MM-dd) إلى DateTime
  static DateTime parseStandard(String dateString) {
    return _standardFormat.parse(dateString);
  }

  static String formatLongDate(DateTime date) {
    return _longDateFormat.format(date); // 7 يوليو 2025
  }

  static int totalDaysBetween(DateTime start, DateTime end) {
    return end.difference(start).inDays; // عدد الأيام بين تاريخين
  }

  // يمكنك إضافة تنسيقات إضافية حسب الحاجة
  static String formatWithTime(dynamic date) {
    if (date is DateTime) {
      return DateFormat('yyyy-MM-dd HH:mm:ss').format(date);
    } else if (date is String) {
      return DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.parse(date));
    }
    return '';
  }

  static String dateIsTodayOrYesterday(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateToCompare = DateTime(date.year, date.month, date.day);

    if (dateToCompare == today) {
      return S.current.today;
    } else if (dateToCompare == yesterday) {
      return S.current.yesterday;
    } else {
      return DateFormat('EEE, dd MMM yyyy').format(date);
    }
  }
}
