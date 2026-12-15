import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../domain/entities/product.dart';
import 'design_image.dart';

/// Card orizontal compact (imagine 66x66 + nume + preț), ca în "Recommended".
class ProductTile extends StatelessWidget {
  const ProductTile({
    super.key,
    required this.product,
    required this.onTap,
    this.width,
    this.trailing,
  });

  final Product product;
  final VoidCallback onTap;
  final double? width;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFF9F9F9)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x26000000),
              offset: Offset(0, 6),
              blurRadius: 14,
              spreadRadius: -12,
            ),
          ],
        ),
        child: Row(
          children: [
            DesignImage(
              product.id,
              fallbackUrl: product.imageUrl,
              width: 66,
              height: 66,
              radius: 8,
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ts(12, weight: 500, ls: -0.12, lh: 15),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatPrice(product.price, product.currency),
                    style: ts(16, weight: 700, lh: 22.5),
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[trailing!, const SizedBox(width: 9)],
          ],
        ),
      ),
    );
  }
}
