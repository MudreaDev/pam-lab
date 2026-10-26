import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.rating,
    this.size = 16,
    this.color = AppColors.green,
    this.spacing = 2,
  });

  final double rating;
  final double size;
  final Color color;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final icon = rating >= i + 1
            ? Icons.star_rounded
            : rating > i
            ? Icons.star_half_rounded
            : Icons.star_outline_rounded;
        return Padding(
          padding: EdgeInsets.only(right: i == 4 ? 0 : spacing),
          child: Icon(icon, size: size, color: color),
        );
      }),
    );
  }
}
