import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../data/models/home_data.dart';
import '../../../widgets/app_network_image.dart';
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
  late final PageController _controller = PageController(initialPage: widget.banner.activeSlide);
  late int _page = widget.banner.activeSlide;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.banner;
    // JSON-ul are o singură imagine; slide-urile o încadrează diferit.
    const alignments = [Alignment.center, Alignment.topCenter, Alignment.bottomCenter];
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
                itemBuilder: (_, i) =>
                    AppNetworkImage(b.imageUrl, alignment: alignments[i % alignments.length]),
              ),
              const IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [Colors.transparent, Color(0x99000000)],
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 16,
                top: 18,
                child: IgnorePointer(
                  child: Text(
                    title,
                    textAlign: TextAlign.right,
                    style: ts(22, weight: 700, color: Colors.white, lh: 30.93),
                  ),
                ),
              ),
              if (b.action.isNotEmpty && widget.onAction != null)
                Positioned(
                  right: 12,
                  bottom: 10,
                  child: TextButton(
                    onPressed: widget.onAction,
                    style: TextButton.styleFrom(foregroundColor: Colors.white),
                    child: Text('${b.action} →', style: ts(12, weight: 500, color: Colors.white)),
                  ),
                ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 12,
                child: IgnorePointer(
                  child: PageDots(count: b.slides, active: _page, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
