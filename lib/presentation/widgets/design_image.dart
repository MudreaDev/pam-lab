import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'app_network_image.dart';

/// Original V1 artwork, keyed by JSON entity ID. Business data stays in JSON.
class DesignImage extends StatelessWidget {
  const DesignImage(
    this.id, {
    super.key,
    required this.fallbackUrl,
    this.width,
    this.height,
    this.radius = 0,
    this.detail = false,
  });
  final String id;
  final String fallbackUrl;
  final double? width, height;
  final double radius;
  final bool detail;

  static const assets = <String, String>{
    'p001': 'f_feat1',
    'p002': 'f_feat2',
    'p003': 'f_feat3',
    'p004': 'f_prod1',
    'p005': 'f_prod2',
    'p006': 'p_sim1',
    'p007': 'p_sim2',
    'p008': 'p_sim3',
    'r001': 'p_av1',
    'r002': 'p_av2',
  };

  @override
  Widget build(BuildContext context) {
    final asset = detail && id == 'p003' ? 'p_main' : assets[id];
    if (asset == null) {
      return AppNetworkImage(
        fallbackUrl,
        width: width,
        height: height,
        borderRadius: BorderRadius.circular(radius),
      );
    }
    final (Size size, Rect image, BoxFit fit) = switch (id) {
      'p001' => (
        const Size(126, 172),
        const Rect.fromLTWH(-38, -14, 275, 200),
        BoxFit.contain,
      ),
      'p002' => (
        const Size(126, 172),
        const Rect.fromLTWH(-115.8, -3, 288.1, 192),
        BoxFit.fill,
      ),
      'p003' when detail => (
        const Size(375, 451),
        const Rect.fromLTWH(20, 12, 355, 532),
        BoxFit.cover,
      ),
      'p003' => (
        const Size(126, 172),
        const Rect.fromLTWH(16.19, 0, 109.524, 172),
        BoxFit.cover,
      ),
      'p004' => (
        const Size(66, 66),
        const Rect.fromLTWH(-9, -59, 87, 129),
        BoxFit.cover,
      ),
      'p005' => (
        const Size(66, 66),
        const Rect.fromLTWH(-4, -30, 74, 110),
        BoxFit.cover,
      ),
      'p006' => (
        const Size(126, 172),
        const Rect.fromLTWH(0, -3, 126, 192),
        BoxFit.cover,
      ),
      'p007' => (
        const Size(126, 172),
        const Rect.fromLTWH(-79, -6, 283, 205.525),
        BoxFit.contain,
      ),
      'p008' => (
        const Size(126, 172),
        const Rect.fromLTWH(0, -6, 126, 192),
        BoxFit.cover,
      ),
      _ => (
        const Size(36, 36),
        const Rect.fromLTWH(0, 0, 36, 36),
        BoxFit.cover,
      ),
    };
    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: FittedBox(
          fit: BoxFit.fill,
          child: SizedBox(
            width: size.width,
            height: size.height,
            child: ColoredBox(
              color: detail ? const Color(0xFFFFFCFA) : const Color(0xFFF4F4F4),
              child: Stack(
                children: [
                  if (detail && id == 'p003')
                    Positioned(
                      left: 81,
                      top: 93,
                      child: SvgPicture.asset(
                        'assets/svg/p_circle.svg',
                        width: 234,
                        height: 234,
                      ),
                    ),
                  Positioned.fromRect(
                    rect: image,
                    child: Image.asset('assets/images/$asset.png', fit: fit),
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
