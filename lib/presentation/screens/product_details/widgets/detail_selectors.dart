import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../domain/entities/product_details.dart';

class ColorSelector extends StatelessWidget {
  const ColorSelector({
    super.key,
    required this.colors,
    required this.selectedId,
    required this.onSelected,
  });

  final List<ProductColor> colors;
  final String? selectedId;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final c in colors)
          Tooltip(
            message: c.name,
            child: GestureDetector(
              onTap: () => onSelected(c.id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 6),
                width: 33,
                height: 33,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: c.id == selectedId
                      ? const [BoxShadow(color: Color(0x33000000), blurRadius: 6)]
                      : null,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(shape: BoxShape.circle, color: parseHexColor(c.hex)),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class SizeSelector extends StatelessWidget {
  const SizeSelector({
    super.key,
    required this.sizes,
    required this.selected,
    required this.isAvailable,
    required this.onSelected,
  });

  final List<String> sizes;
  final String? selected;
  final bool Function(String) isAvailable;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final s in sizes)
          Builder(
            builder: (context) {
              final available = isAvailable(s);
              final isSelected = s == selected;
              return Tooltip(
                message: available ? 'Size $s' : 'Size $s – out of stock',
                child: GestureDetector(
                  onTap: available ? () => onSelected(s) : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 8),
                    width: 33,
                    height: 33,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected ? const Color(0xFF515151) : const Color(0xFFFAFAFA),
                    ),
                    child: Text(
                      s,
                      style: ts(
                        12,
                        weight: 500,
                        ls: -0.12,
                        color: isSelected
                            ? Colors.white
                            : available
                            ? AppColors.ink
                            : const Color(0xFFC5C5C5),
                        decoration: available ? null : TextDecoration.lineThrough,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
