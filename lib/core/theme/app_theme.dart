import 'package:flutter/material.dart';

/// Culorile din designul GemStore (Figma, laboratorul 2).
abstract final class AppColors {
  static const ink = Color(0xFF1D1F22);
  static const dark = Color(0xFF343434);
  static const bannerBg = Color(0xFFF8F8FA);
  static const neutral3 = Color(0xFF353945);
  static const neutral4 = Color(0xFF777E90);
  static const green = Color(0xFF508A7B);
  static const muted = Color(0xFF8A8A8F);
  static const grey = Color(0xFF9D9D9D);
  static const line = Color(0xFFF0F0F0);
  static const placeholder = Color(0xFFF4F4F4);
  static const sectionInk = Color(0xFF33302E);
  static const favorite = Color(0xFFE5484D);
}

/// Stil de text cu înălțime de linie exactă (în px), ca în CSS / Figma.
TextStyle ts(
  double size, {
  int weight = 400,
  Color color = AppColors.ink,
  double? lh,
  double ls = 0,
  String family = 'Outfit',
  TextDecoration? decoration,
}) {
  return TextStyle(
    fontFamily: family,
    fontSize: size,
    color: color,
    letterSpacing: ls,
    height: lh == null ? null : lh / size,
    leadingDistribution: TextLeadingDistribution.even,
    fontWeight: FontWeight.values[(weight ~/ 100) - 1],
    fontVariations: [FontVariation('wght', weight.toDouble())],
    decoration: decoration,
    decorationColor: color,
  );
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    fontFamily: 'Outfit',
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.ink,
      primary: AppColors.ink,
      surface: Colors.white,
    ),
  );
  return base.copyWith(
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: AppColors.ink,
      titleTextStyle: ts(20, weight: 700),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      indicatorColor: AppColors.placeholder,
      labelTextStyle: WidgetStatePropertyAll(ts(12, weight: 500)),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.dark,
    ),
  );
}
