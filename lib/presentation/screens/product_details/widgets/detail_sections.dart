import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../domain/entities/product_details.dart';
import '../../../widgets/design_image.dart';
import '../../../widgets/rating_stars.dart';

/// Secțiune cu titlu și săgeată de expandare ("Description", "Reviews"...).
class ExpandableSection extends StatelessWidget {
  const ExpandableSection({
    super.key,
    required this.title,
    required this.expanded,
    required this.onToggle,
    required this.child,
    this.arrowUp,
  });

  final String title;
  final bool expanded;

  /// Direcția săgeții; implicit urmează [expanded].
  final bool? arrowUp;
  final VoidCallback onToggle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: ts(
                      16,
                      weight: 400,
                      color: AppColors.sectionInk,
                      lh: 22.5,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: (arrowUp ?? expanded) ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, color: AppColors.line),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          alignment: Alignment.topCenter,
          child: expanded
              ? Padding(
                  padding: const EdgeInsets.only(top: 16, bottom: 8),
                  child: child,
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

class RatingSummary extends StatelessWidget {
  const RatingSummary({
    super.key,
    required this.rating,
    required this.ratingCount,
    required this.breakdown,
  });

  final double rating;
  final int ratingCount;
  final List<RatingShare> breakdown;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              rating.toStringAsFixed(1),
              style: ts(
                40,
                weight: 700,
                color: const Color(0xFF231F20),
                lh: 45,
              ),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                'OUT OF 5',
                style: ts(11, color: AppColors.muted, family: 'Poppins'),
              ),
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                RatingStars(rating: rating, size: 20),
                const SizedBox(height: 6),
                Text(
                  '$ratingCount ratings',
                  style: ts(10, weight: 300, color: AppColors.muted),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        for (final r in breakdown)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                SizedBox(
                  width: 10,
                  child: Text(
                    '${r.stars}',
                    style: ts(12, weight: 300, color: AppColors.muted),
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.star_rounded,
                  size: 14,
                  color: AppColors.green,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: r.percentage / 100,
                      minHeight: 4,
                      color: AppColors.green,
                      backgroundColor: const Color(0xFFEFF0F1),
                    ),
                  ),
                ),
                SizedBox(
                  width: 40,
                  child: Text(
                    '${r.percentage}%',
                    textAlign: TextAlign.right,
                    style: ts(12, weight: 300),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class ReviewTile extends StatelessWidget {
  const ReviewTile({super.key, required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DesignImage(
                review.id,
                fallbackUrl: review.avatarUrl,
                width: 36,
                height: 36,
                radius: 18,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.author,
                      style: ts(13, weight: 700, color: AppColors.sectionInk),
                    ),
                    const SizedBox(height: 4),
                    RatingStars(rating: review.rating, size: 12, spacing: 1),
                  ],
                ),
              ),
              Text(
                review.createdAtLabel,
                style: ts(
                  11,
                  weight: 600,
                  color: const Color(0x4033302E),
                  family: 'Nunito',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(review.text, style: ts(11, weight: 300, lh: 17, ls: -0.055)),
        ],
      ),
    );
  }
}
