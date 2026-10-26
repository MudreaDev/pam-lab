import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_theme.dart';
import '../../../logic/navigation/tab_cubit.dart';
import '../../../core/utils/formatters.dart';
import '../../../logic/catalog/catalog_cubit.dart';
import '../../widgets/product_card.dart';
import '../../widgets/search_field.dart';
import '../../widgets/state_views.dart';
import '../product_details/product_details_screen.dart';
import 'widgets/filter_sheet.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _searchKey = GlobalKey<AppSearchFieldState>();

  Future<void> _openFilter(BuildContext context, CatalogState state) async {
    final cubit = context.read<CatalogCubit>();
    final filter = await showFilterSheet(
      context,
      current: state.filter,
      minPrice: state.lowestPrice,
      maxPrice: state.highestPrice,
    );
    if (filter != null) cubit.setFilter(filter);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () => context.read<TabCubit>().select(AppTab.home),
        ),
        title: const Text('Catalog'),
      ),
      body: BlocConsumer<CatalogCubit, CatalogState>(
        // când căutarea e resetată din altă parte (ex. "Show all"), golim câmpul
        listenWhen: (a, b) => a.query != b.query,
        listener: (_, state) => _searchKey.currentState?.setText(state.query),
        builder: (context, state) {
          final cubit = context.read<CatalogCubit>();
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
                child: AppSearchField(
                  key: _searchKey,
                  initialValue: state.query,
                  onChanged: cubit.search,
                ),
              ),
              _Toolbar(
                state: state,
                onFilter: () => _openFilter(context, state),
                onSort: cubit.setSort,
                onClear: cubit.clearFilters,
              ),
              Expanded(child: _body(context, state)),
            ],
          );
        },
      ),
    );
  }

  Widget _body(BuildContext context, CatalogState state) {
    final cubit = context.read<CatalogCubit>();
    switch (state.status) {
      case CatalogStatus.loading:
        return const LoadingView(message: 'Loading products…');
      case CatalogStatus.error:
        return ErrorView(
          message: state.errorMessage ?? 'Unknown error',
          onRetry: () => cubit.load(refresh: true),
        );
      case CatalogStatus.empty:
        final noData = state.allProducts.isEmpty;
        return EmptyView(
          icon: noData ? Icons.inventory_2_outlined : Icons.search_off_rounded,
          title: noData ? 'No products' : 'No results',
          message: noData
              ? 'The data file does not contain any products.'
              : state.query.trim().isEmpty
              ? 'No products match the selected filters.'
              : 'No products match "${state.query.trim()}".',
          actionLabel: noData ? 'Reload' : 'Clear filters',
          onAction: noData
              ? () => cubit.load(refresh: true)
              : cubit.clearFilters,
        );
      case CatalogStatus.success:
        return RefreshIndicator(
          color: AppColors.ink,
          onRefresh: () => cubit.load(refresh: true),
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 200,
              mainAxisSpacing: 20,
              crossAxisSpacing: 16,
              childAspectRatio: 0.56,
            ),
            itemCount: state.visibleProducts.length,
            itemBuilder: (context, i) {
              final p = state.visibleProducts[i];
              return ProductCard(
                product: p,
                width: null,
                onTap: () => ProductDetailsScreen.open(context, p.id),
              );
            },
          ),
        );
    }
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({
    required this.state,
    required this.onFilter,
    required this.onSort,
    required this.onClear,
  });

  final CatalogState state;
  final VoidCallback onFilter;
  final ValueChanged<SortOption> onSort;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final ready = state.allProducts.isNotEmpty;
    final f = state.filter;
    final chips = <String>[
      for (final s in f.sections) s.label,
      if (f.minPrice != null || f.maxPrice != null)
        '${formatPrice(f.minPrice ?? state.lowestPrice, 'USD')} – '
            '${formatPrice(f.maxPrice ?? state.highestPrice, 'USD')}',
      if (state.sort != SortOption.none) state.sort.label,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              TextButton.icon(
                onPressed: ready ? onFilter : null,
                style: TextButton.styleFrom(foregroundColor: AppColors.ink),
                icon: Badge(
                  isLabelVisible: f.isActive,
                  smallSize: 8,
                  backgroundColor: AppColors.green,
                  child: const Icon(Icons.tune_rounded, size: 20),
                ),
                label: Text('Filter', style: ts(14, weight: 500)),
              ),
              PopupMenuButton<SortOption>(
                enabled: ready,
                initialValue: state.sort,
                onSelected: onSort,
                tooltip: 'Sort',
                itemBuilder: (_) => [
                  for (final o in SortOption.values)
                    CheckedPopupMenuItem(
                      value: o,
                      checked: o == state.sort,
                      child: Text(o.label),
                    ),
                ],
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.swap_vert_rounded, size: 20),
                      const SizedBox(width: 8),
                      Text('Sort', style: ts(14, weight: 500)),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              if (state.status == CatalogStatus.success ||
                  state.status == CatalogStatus.empty)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text(
                    '${state.visibleProducts.length} ${state.visibleProducts.length == 1 ? 'item' : 'items'}',
                    style: ts(13, weight: 300, color: AppColors.neutral4),
                  ),
                ),
            ],
          ),
          if (chips.isNotEmpty)
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  for (final c in chips)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Chip(
                        label: Text(c, style: ts(12, weight: 500)),
                        backgroundColor: AppColors.bannerBg,
                        side: BorderSide.none,
                        shape: const StadiumBorder(),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ActionChip(
                    label: Text(
                      'Clear',
                      style: ts(12, weight: 500, color: AppColors.favorite),
                    ),
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: AppColors.line),
                    shape: const StadiumBorder(),
                    visualDensity: VisualDensity.compact,
                    onPressed: onClear,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
