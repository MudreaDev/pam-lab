import 'package:flutter/widgets.dart';

/// Permite dezactivarea imaginilor din rețea (de ex. în testele de widget,
/// unde orice cerere HTTP întoarce 400).
class NetworkMediaScope extends InheritedWidget {
  const NetworkMediaScope({super.key, required this.enabled, required super.child});

  final bool enabled;

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<NetworkMediaScope>()?.enabled ?? true;

  @override
  bool updateShouldNotify(NetworkMediaScope oldWidget) => enabled != oldWidget.enabled;
}
