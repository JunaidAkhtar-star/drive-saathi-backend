import 'package:intl/intl.dart';

class Formatters {
  static String date(DateTime? date) {
    if (date == null) return '-';
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String dateTime(DateTime? date) {
    if (date == null) return '-';
    return DateFormat('dd MMM yyyy, hh:mm a').format(date);
  }

  static String time(DateTime? date) {
    if (date == null) return '-';
    return DateFormat('hh:mm a').format(date);
  }

  static String currency(double? amount) {
    if (amount == null) return '-';
    return '₹${amount.toStringAsFixed(0)}';
  }

  static String distance(double? km) {
    if (km == null) return '-';
    return '${km.toStringAsFixed(1)} km';
  }
}
