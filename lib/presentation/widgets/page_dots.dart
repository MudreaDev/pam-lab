import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// Indicator de pagină (bulinele de sub carusel / galerie).
class PageDots extends StatelessWidget {
  const PageDots({
    super.key,
    required this.count,
    required this.active,
    this.color = AppColors.ink,
  });

  final int count;
  final int active;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (count < 2) return const SizedBox.shrink();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: i == active ? 10.5 : 6,
            height: i == active ? 10.5 : 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i == active ? Colors.transparent : color.withValues(alpha: 0.5),
              border: i == active ? Border.all(color: color, width: 1.5) : null,
            ),
          ),
      ],
    );
  }
}
