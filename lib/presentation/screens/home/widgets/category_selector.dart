import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../domain/entities/home_data.dart';

class CategorySelector extends StatelessWidget {
  const CategorySelector({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });
  final List<Category> categories;
  final String? selectedId;
  final ValueChanged<String> onSelected;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 28),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final category in categories)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onSelected(category.id),
            child: SizedBox(
              width: category.id == 'accessories' ? 65 : 55,
              height: 60,
              child: Column(
                children: [
                  SizedBox(
                    width: 42,
                    height: 42,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        if (category.id == selectedId)
                          SvgPicture.asset(
                            'assets/svg/cat_ring.svg',
                            width: 42,
                            height: 42,
                          ),
                        if (category.id == 'beauty') ...[
                          SvgPicture.asset(
                            'assets/svg/cat_beauty_bg.svg',
                            width: 36,
                            height: 36,
                          ),
                          SvgPicture.asset(
                            'assets/svg/cat_beauty_icon.svg',
                            width: 24,
                            height: 24,
                          ),
                        ] else
                          SvgPicture.asset(
                            'assets/svg/${switch (category.id) {
                              'women' => 'cat_women',
                              'men' => 'cat_men',
                              _ => 'cat_acc',
                            }}.svg',
                            width: 36,
                            height: 36,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    category.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ts(
                      10,
                      weight: 300,
                      color: category.id == selectedId
                          ? const Color(0xFF3A2C27)
                          : AppColors.grey,
                      lh: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
  );
}
