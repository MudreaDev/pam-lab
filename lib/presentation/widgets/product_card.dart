import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/product.dart';
import 'app_network_image.dart';
import 'favorite_button.dart';

/// Card vertical (imagine + nume + preț), ca în "Feature Products".
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.width = 126,
    this.imageAspectRatio = 126 / 172,
  });

  final Product product;
  final VoidCallback onTap;
  final double? width;
  final double imageAspectRatio;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: imageAspectRatio,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppNetworkImage(product.imageUrl, borderRadius: BorderRadius.circular(10)),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: FavoriteButton(productId: product.id, size: 28),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ts(12, weight: 500, ls: -0.12, lh: 15),
            ),
            const SizedBox(height: 4),
            Text(
              formatPrice(product.price, product.currency),
              style: ts(16, weight: 700, lh: 22.5),
            ),
          ],
        ),
      ),
    );
  }
}
