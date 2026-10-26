import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../data/models/home_data.dart';
import '../../../widgets/app_network_image.dart';

/// Banner cu text în stânga și imagine în dreapta
/// ("NEW COLLECTION", "Sale up to 40%", "Summer Collection 2021").
class CollectionBannerCard extends StatelessWidget {
  const CollectionBannerCard({
    super.key,
    required this.banner,
    this.height = 141,
    this.fullBleed = false,
    this.onTap,
  });

  final CollectionBanner banner;
  final double height;

  /// Banner-ul "NEW COLLECTION" ocupă toată lățimea, fără colțuri rotunjite.
  final bool fullBleed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = fullBleed ? BorderRadius.zero : BorderRadius.circular(10);
    // "HANG OUT & PARTY" -> "HANG OUT\n& PARTY"
    final title = banner.title.replaceFirst(' & ', '\n& ');

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: fullBleed ? 0 : 32),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: height,
          decoration: BoxDecoration(color: AppColors.bannerBg, borderRadius: radius),
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(fullBleed ? 55 : 23, 22, 8, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(width: 1, height: 12, color: AppColors.neutral4),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              banner.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ts(12, weight: 300, color: AppColors.neutral4, lh: 16),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        title,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: ts(20, weight: 300, color: AppColors.neutral3, lh: 28),
                      ),
                      const Spacer(flex: 2),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: fullBleed ? 24 : 0),
                child: SizedBox(
                  width: (height * 0.9).clamp(0, 140),
                  height: height,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: (height * 0.72).clamp(0, 120),
                        height: (height * 0.72).clamp(0, 120),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFE7E8E9),
                        ),
                      ),
                      Positioned.fill(
                        child: AppNetworkImage(
                          banner.imageUrl,
                          alignment: Alignment.topCenter,
                          borderRadius: fullBleed
                              ? BorderRadius.zero
                              : const BorderRadius.horizontal(right: Radius.circular(10)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Cardurile mici "T-Shirts / The Office Life", "Dresses / Elegant Design".
class CategoryPromoCard extends StatelessWidget {
  const CategoryPromoCard({super.key, required this.promo, this.imageFirst = true, this.onTap});

  final CategoryPromo promo;
  final bool imageFirst;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final image = Expanded(
      flex: 5,
      child: AppNetworkImage(promo.imageUrl, alignment: Alignment.topCenter),
    );
    final text = Expanded(
      flex: 6,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 36, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              promo.category,
              style: ts(13, color: const Color(0xFF737680), ls: 0.26, family: 'Roboto'),
            ),
            const SizedBox(height: 14),
            Text(
              promo.title.replaceAll(' ', '\n'),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: ts(17, weight: 300, lh: 22),
            ),
          ],
        ),
      ),
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 194,
        decoration: BoxDecoration(
          color: AppColors.bannerBg,
          borderRadius: BorderRadius.circular(10),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: imageFirst ? [image, text] : [text, image],
        ),
      ),
    );
  }
}
