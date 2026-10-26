import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../data/models/home_data.dart';
import '../../../widgets/network_media_scope.dart';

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
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (final c in categories)
            _CategoryItem(category: c, selected: c.id == selectedId, onTap: () => onSelected(c.id)),
        ],
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({required this.category, required this.selected, required this.onTap});

  final Category category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconColor = selected ? Colors.white : const Color(0xFF9CA1AA);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: 72,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 42,
              height: 42,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: selected ? AppColors.ink : Colors.transparent, width: 1),
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? const Color(0xFF3A2C27) : const Color(0xFFF3F3F3),
                ),
                padding: const EdgeInsets.all(7),
                child: !NetworkMediaScope.of(context)
                    ? Icon(Icons.category_outlined, size: 18, color: iconColor)
                    : SvgPicture.network(
                        category.iconUrl,
                        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                        placeholderBuilder: (_) => const SizedBox.shrink(),
                        errorBuilder: (_, _, _) =>
                            Icon(Icons.category_outlined, size: 18, color: iconColor),
                      ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              category.name,
              style: ts(
                10,
                weight: selected ? 500 : 300,
                color: selected ? const Color(0xFF3A2C27) : AppColors.grey,
                ls: 0.06,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
