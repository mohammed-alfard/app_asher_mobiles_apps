import 'package:intl/intl.dart';

 class PriceFormatHleper {
  static String formatPrice(double price) {
  final format = NumberFormat('#,###'); // Format with commas
  return format.format(price); // Formats the price
}
}