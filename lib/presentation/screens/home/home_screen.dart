import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/home_data.dart';
import '../../../domain/entities/product.dart';
import '../../../logic/catalog/catalog_cubit.dart';
import '../../../logic/home/home_cubit.dart';
import '../../../logic/navigation/tab_cubit.dart';
import '../../widgets/product_card.dart';
import '../../widgets/product_tile.dart';
import '../../widgets/section_header.dart';
import '../../widgets/state_views.dart';
import '../product_details/product_details_screen.dart';
import 'widgets/category_selector.dart';
import 'widgets/hero_carousel.dart';
import 'widgets/promo_banners.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 104 - MediaQuery.paddingOf(context).top.clamp(0, 44),
        leadingWidth: 82,
        leading: IconButton(
          tooltip: 'Menu',
          // contextul e deasupra Scaffold-ului propriu -> deschide drawer-ul din RootScreen
          onPressed: () => Scaffold.maybeOf(context)?.openDrawer(),
          icon: SvgPicture.asset('assets/svg/more.svg', width: 20, height: 19),
        ),
        title: BlocSelector<HomeCubit, HomeState, String>(
          selector: (s) => s is HomeSuccess ? s.data.storeName : 'GemStore',
          builder: (_, name) => Text(name),
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('No new notifications')),
            ),
            icon: SvgPicture.asset(
              'assets/svg/bell.svg',
              width: 26,
              height: 26,
            ),
          ),
          const SizedBox(width: 24),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) => switch (state) {
          HomeLoading() => const LoadingView(message: 'Loading store…'),
          HomeEmpty() => EmptyView(
            title: 'The store is empty',
            message: 'No collections or products were found in the data file.',
            actionLabel: 'Reload',
            onAction: () => context.read<HomeCubit>().load(refresh: true),
          ),
          HomeError(:final message) => ErrorView(
            message: message,
            onRetry: () => context.read<HomeCubit>().load(refresh: true),
          ),
          HomeSuccess() => _HomeContent(state: state),
        },
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.state});

  final HomeSuccess state;

  void _showAll(BuildContext context, ProductSection section) {
    context.read<CatalogCubit>().showSection(section);
    context.read<TabCubit>().select(AppTab.catalog);
  }

  void _showCatalog(BuildContext context) {
    context.read<CatalogCubit>().clearFilters();
    context.read<TabCubit>().select(AppTab.catalog);
  }

  @override
  Widget build(BuildContext context) {
    final data = state.data;

    return RefreshIndicator(
      color: AppColors.ink,
      onRefresh: () => context.read<HomeCubit>().load(refresh: true),
      child: ListView(
        padding: const EdgeInsets.only(top: 21, bottom: 17),
        children: [
          if (data.categories.isNotEmpty) ...[
            CategorySelector(
              categories: data.categories,
              selectedId: state.selectedCategoryId,
              onSelected: context.read<HomeCubit>().selectCategory,
            ),
            const SizedBox(height: 30),
          ],
          if (data.heroBanner case final hero?) ...[
            HeroCarousel(banner: hero, onAction: () => _showCatalog(context)),
            const SizedBox(height: 35),
          ],
          if (data.featureProducts.isNotEmpty) ...[
            SectionHeader(
              title: ProductSection.featured.label,
              onShowAll: () => _showAll(context, ProductSection.featured),
            ),
            const SizedBox(height: 20),
            _HorizontalProducts(products: data.featureProducts),
            const SizedBox(height: 19),
          ],
          if (data.newCollection case final banner?) ...[
            CollectionBannerCard(
              banner: banner,
              height: 158,
              fullBleed: true,
              onTap: () => _showCatalog(context),
            ),
            const SizedBox(height: 38),
          ],
          if (data.recommended.isNotEmpty) ...[
            SectionHeader(
              title: ProductSection.recommended.label,
              onShowAll: () => _showAll(context, ProductSection.recommended),
            ),
            const SizedBox(height: 30),
            _RecommendedRow(products: data.recommended),
            const SizedBox(height: 34),
          ],
          if (data.topCollections.isNotEmpty ||
              data.categoryPromos.isNotEmpty) ...[
            SectionHeader(
              title: 'Top Collection',
              onShowAll: () => _showCatalog(context),
            ),
            const SizedBox(height: 33),
            for (final (i, c) in data.topCollections.indexed) ...[
              CollectionBannerCard(
                banner: c,
                height: i == 0 ? 141 : 229,
                onTap: () => _showCatalog(context),
              ),
              SizedBox(height: i == 0 ? 0 : 16),
            ],
            _PromoGrid(
              promos: data.categoryPromos,
              onTap: () => _showCatalog(context),
            ),
          ],
        ],
      ),
    );
  }
}

class _HorizontalProducts extends StatelessWidget {
  const _HorizontalProducts({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 227,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 32),
        itemCount: products.length,
        separatorBuilder: (_, _) => const SizedBox(width: 20),
        itemBuilder: (context, i) => ProductCard(
          showFavorite: false,
          product: products[i],
          onTap: () => ProductDetailsScreen.open(context, products[i].id),
        ),
      ),
    );
  }
}

class _RecommendedRow extends StatelessWidget {
  const _RecommendedRow({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 66,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 32),
        itemCount: products.length,
        separatorBuilder: (_, _) => const SizedBox(width: 15),
        itemBuilder: (context, i) => ProductTile(
          width: 213,
          product: products[i],
          onTap: () => ProductDetailsScreen.open(context, products[i].id),
        ),
      ),
    );
  }
}

class _PromoGrid extends StatelessWidget {
  const _PromoGrid({required this.promos, required this.onTap});

  final List<CategoryPromo> promos;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (promos.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        children: [
          for (final (i, p) in promos.indexed) ...[
            if (i > 0) const SizedBox(width: 10),
            Expanded(
              child: CategoryPromoCard(
                promo: p,
                imageFirst: i.isEven,
                onTap: onTap,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
