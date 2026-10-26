import 'package:flutter/painting.dart';

const _currencySymbols = {'USD': '\$', 'EUR': '€', 'MDL': 'L'};

/// 39.99, "USD" -> "$ 39.99"
String formatPrice(double price, String currency) {
  final symbol = _currencySymbols[currency] ?? currency;
  return '$symbol ${price.toStringAsFixed(2)}';
}

/// "#E9C5AC" -> Color(0xFFE9C5AC)
Color parseHexColor(String hex) {
  var value = hex.replaceFirst('#', '');
  if (value.length == 6) value = 'FF$value';
  return Color(int.tryParse(value, radix: 16) ?? 0xFF000000);
}
