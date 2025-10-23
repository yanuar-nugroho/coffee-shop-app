import 'package:intl/intl.dart';

class Helper {
  String price(int price) {
    return NumberFormat.currency(locale: "id", symbol: "Rp ", decimalDigits: 0)
        .format(price)
        .toString();
  }
}
