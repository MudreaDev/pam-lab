import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../domain/entities/product.dart';
import '../../../../logic/catalog/catalog_cubit.dart';

/// Bottom sheet pentru filtrare după secțiune și interval de preț.
/// Întoarce noul filtru sau null dacă utilizatorul a închis fereastra.
Future<CatalogFilter?> showFilterSheet(
  BuildContext context, {
  required CatalogFilter current,
  required double minPrice,
  required double maxPrice,
}) {
  return showModalBottomSheet<CatalogFilter>(
    context: context,
    showDragHandle: true,
    backgroundColor: Colors.white,
    builder: (_) => _FilterSheet(current: current, minPrice: minPrice, maxPrice: maxPrice),
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.current, required this.minPrice, required this.maxPrice});

  final CatalogFilter current;
  final double minPrice;
  final double maxPrice;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late final Set<ProductSection> _sections = {...widget.current.sections};
  late double _lo = (widget.current.minPrice ?? widget.minPrice).floorToDouble();
  late double _hi = (widget.current.maxPrice ?? widget.maxPrice).ceilToDouble();

  double get _min => widget.minPrice.floorToDouble();
  double get _max => widget.maxPrice.ceilToDouble();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filter', style: ts(20, weight: 700)),
            const SizedBox(height: 20),
            Text('Section', style: ts(14, weight: 500, color: AppColors.neutral4)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in ProductSection.values)
                  FilterChip(
                    label: Text(s.label),
                    selected: _sections.contains(s),
                    showCheckmark: false,
                    selectedColor: AppColors.dark,
                    labelStyle: ts(
                      13,
                      weight: 500,
                      color: _sections.contains(s) ? Colors.white : AppColors.ink,
                    ),
                    shape: const StadiumBorder(side: BorderSide(color: AppColors.line)),
                    onSelected: (on) => setState(() => on ? _sections.add(s) : _sections.remove(s)),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Text('Price', style: ts(14, weight: 500, color: AppColors.neutral4)),
                const Spacer(),
                Text(
                  '${formatPrice(_lo, 'USD')} – ${formatPrice(_hi, 'USD')}',
                  style: ts(14, weight: 600),
                ),
              ],
            ),
            if (_max > _min)
              RangeSlider(
                values: RangeValues(_lo.clamp(_min, _max), _hi.clamp(_min, _max)),
                min: _min,
                max: _max,
                divisions: (_max - _min).round(),
                activeColor: AppColors.ink,
                inactiveColor: AppColors.line,
                onChanged: (v) => setState(() {
                  _lo = v.start;
                  _hi = v.end;
                }),
              ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context, const CatalogFilter()),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.ink,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text('Reset'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(
                      context,
                      CatalogFilter(
                        sections: _sections,
                        minPrice: _lo > _min ? _lo : null,
                        maxPrice: _hi < _max ? _hi : null,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.dark,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
