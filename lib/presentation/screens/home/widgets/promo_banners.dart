import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../domain/entities/home_data.dart';
import '../../../widgets/artwork_crop.dart';

/// Artwork is composed in local Figma coordinates; copy comes from JSON.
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
  final bool fullBleed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final summer = banner.id == 'c002';
    final w = fullBleed ? 375.0 : 312.0;
    final h = summer ? 229.0 : height;
    final left = fullBleed ? 55.0 : 23.0;
    final title = summer
        ? banner.title
              .replaceFirst(' & ', '\n& ')
              .replaceFirst(' design', '\ndesign')
        : banner.title.replaceFirst(' & ', '\n& ');
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: fullBleed ? 0 : 32),
      child: GestureDetector(
        onTap: onTap,
        child: AspectRatio(
          aspectRatio: w / h,
          child: FittedBox(
            fit: BoxFit.fill,
            child: SizedBox(
              width: w,
              height: h,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    top: summer ? 19 : 0,
                    bottom: 0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.bannerBg,
                        borderRadius: BorderRadius.circular(fullBleed ? 0 : 10),
                      ),
                    ),
                  ),
                  Positioned(
                    left: fullBleed
                        ? 227
                        : summer
                        ? 165
                        : 194,
                    top: fullBleed
                        ? 6
                        : summer
                        ? 60
                        : 25,
                    child: SvgPicture.asset(
                      'assets/svg/${fullBleed
                          ? 'ell_party'
                          : summer
                          ? 'ell_summer'
                          : 'ell_slim'}.svg',
                      width: fullBleed
                          ? 132
                          : summer
                          ? 114
                          : 86,
                      height: fullBleed
                          ? 132
                          : summer
                          ? 114
                          : 86,
                    ),
                  ),
                  if (fullBleed)
                    Positioned(
                      left: 242,
                      top: 21,
                      child: SvgPicture.asset(
                        'assets/svg/ell_party_in.svg',
                        width: 102,
                        height: 102,
                      ),
                    ),
                  Positioned(
                    left: left,
                    top: fullBleed
                        ? 36
                        : summer
                        ? 53
                        : 22,
                    child: Row(
                      children: [
                        Container(
                          width: .788,
                          height: 12,
                          color: AppColors.neutral4,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          banner.label,
                          style: ts(
                            12,
                            weight: 300,
                            color: AppColors.neutral4,
                            lh: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: left,
                    top: fullBleed
                        ? 72
                        : summer
                        ? 93
                        : 58,
                    child: Text(
                      title,
                      style: ts(
                        20,
                        weight: summer ? 500 : 300,
                        color: fullBleed || summer
                            ? AppColors.neutral3
                            : AppColors.neutral4,
                        lh: summer ? 29.66 : 28,
                      ),
                    ),
                  ),
                  if (fullBleed)
                    const Positioned(
                      left: 233,
                      top: 0,
                      width: 119,
                      height: 158,
                      child: ArtworkCrop(
                        asset: 'banner_party',
                        size: Size(119, 158),
                        imageRect: Rect.fromLTWH(-66, -8.9, 251, 166.9),
                        fit: BoxFit.fill,
                      ),
                    )
                  else if (summer)
                    Positioned(
                      left: 160,
                      top: 0,
                      width: 152,
                      height: 229,
                      child: Image.asset(
                        'assets/images/banner_summer.png',
                        fit: BoxFit.cover,
                      ),
                    )
                  else
                    const Positioned(
                      left: 188,
                      top: 0,
                      width: 124,
                      height: 141,
                      child: ArtworkCrop(
                        asset: 'banner_slim',
                        size: Size(124, 141),
                        imageRect: Rect.fromLTWH(-7, -59.8, 128.621, 229.036),
                        radius: 10,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CategoryPromoCard extends StatelessWidget {
  const CategoryPromoCard({
    super.key,
    required this.promo,
    this.imageFirst = true,
    this.onTap,
  });
  final CategoryPromo promo;
  final bool imageFirst;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AspectRatio(
      aspectRatio: 151 / 194,
      child: FittedBox(
        fit: BoxFit.fill,
        child: SizedBox(
          width: 151,
          height: 194,
          child: Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.bannerBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              if (imageFirst)
                const Positioned(
                  left: 0,
                  top: 0,
                  width: 110,
                  height: 194,
                  child: ArtworkCrop(
                    asset: 'banner_office',
                    size: Size(110, 194),
                    imageRect: Rect.fromLTWH(-132.03, -56.28, 286.9, 354.6),
                    fit: BoxFit.fill,
                    radius: 10,
                  ),
                )
              else
                const Positioned(
                  left: 73,
                  top: 0,
                  width: 78,
                  height: 194,
                  child: ArtworkCrop(
                    asset: 'banner_dress',
                    size: Size(78, 194),
                    imageRect: Rect.fromLTWH(-21.93, -20.96, 151.9, 229),
                    fit: BoxFit.fill,
                    radius: 10,
                  ),
                ),
              Positioned(
                left: imageFirst ? 83 : 7,
                top: 42,
                child: Text(
                  promo.category,
                  style: ts(
                    13,
                    color: const Color(0xFF737680),
                    ls: .26,
                    family: 'Roboto',
                  ),
                ),
              ),
              Positioned(
                left: imageFirst ? 83 : 7,
                top: 74,
                child: Text(
                  promo.title.replaceAll(' ', '\n'),
                  style: ts(imageFirst ? 17 : 18, weight: 300, lh: 22),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
