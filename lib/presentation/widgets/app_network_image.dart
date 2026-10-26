import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'network_media_scope.dart';

/// Imagine din rețea cu placeholder la încărcare și fallback la eroare.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage(
    this.url, {
    super.key,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
    this.alignment = Alignment.center,
    this.width,
    this.height,
  });

  final String url;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final Alignment alignment;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    if (!NetworkMediaScope.of(context)) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: SizedBox(
          width: width,
          height: height,
          child: const ColoredBox(color: AppColors.placeholder),
        ),
      );
    }
    return ClipRRect(
      borderRadius: borderRadius,
      // fundal gri cât timp imaginea se descarcă
      child: Container(
        color: AppColors.placeholder,
        width: width,
        height: height,
        child: Image.network(
          url,
          fit: fit,
          alignment: alignment,
          width: width,
          height: height,
          frameBuilder: (context, child, frame, wasSync) => AnimatedOpacity(
            opacity: wasSync || frame != null ? 1 : 0,
            duration: const Duration(milliseconds: 250),
            child: child,
          ),
          loadingBuilder: (context, child, progress) => progress == null
              ? child
              : const ColoredBox(
                  color: AppColors.placeholder,
                  child: Center(
                    child: SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.grey),
                    ),
                  ),
                ),
          errorBuilder: (context, error, stack) => const ColoredBox(
            color: AppColors.placeholder,
            child: Center(child: Icon(Icons.image_not_supported_outlined, color: AppColors.grey)),
          ),
        ),
      ),
    );
  }
}
