import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../domain/entities/home_data.dart';
import '../../../widgets/artwork_crop.dart';
import '../../../widgets/page_dots.dart';

/// Banner-ul "Autumn Collection 2021", cu numărul de slide-uri din JSON.
class HeroCarousel extends StatefulWidget {
  const HeroCarousel({super.key, required this.banner, this.onAction});

  final HeroBanner banner;
  final VoidCallback? onAction;

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  late final PageController _controller = PageController(
    initialPage: widget.banner.activeSlide,
  );
  late int _page = widget.banner.activeSlide;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.banner;
    // V1 folosește aceeași imagine originală; numărul de pagini vine din JSON.

    final words = b.title.split(' ');
    final title = words.length >= 3
        ? '${words.sublist(0, words.length - 2).join(' ')}\n${words[words.length - 2]}\n${words.last}'
        : b.title;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: AspectRatio(
        aspectRatio: 312 / 168,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            fit: StackFit.expand,
            children: [
              PageView.builder(
                controller: _controller,
                itemCount: b.slides,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (_, i) => GestureDetector(
                  onTap: widget.onAction,
                  child: const ArtworkCrop(
                    asset: 'hero',
                    size: Size(312, 168),
                    imageRect: Rect.fromLTWH(-9, -11, 321, 209),
                  ),
                ),
              ),
              Positioned(
                right: 8,
                top: 18,
                child: IgnorePointer(
                  child: Text(
                    title,
                    textAlign: TextAlign.left,
                    style: ts(22, weight: 700, color: Colors.white, lh: 30.93),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 12,
                child: IgnorePointer(
                  child: PageDots(
                    count: b.slides,
                    active: _page,
                    color: Colors.white,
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
