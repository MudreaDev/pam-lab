import 'package:flutter/material.dart';

/// Image-layer crop from Figma, independent of the size of its parent.
class ArtworkCrop extends StatelessWidget {
  const ArtworkCrop({
    super.key,
    required this.asset,
    required this.size,
    required this.imageRect,
    this.fit = BoxFit.cover,
    this.radius = 0,
  });
  final String asset;
  final Size size;
  final Rect imageRect;
  final BoxFit fit;
  final double radius;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: FittedBox(
      fit: BoxFit.fill,
      child: SizedBox(
        width: size.width,
        height: size.height,
        child: Stack(
          children: [
            Positioned.fromRect(
              rect: imageRect,
              child: Image.asset('assets/images/$asset.png', fit: fit),
            ),
          ],
        ),
      ),
    ),
  );
}
