import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/product_details.dart';
import '../../../domain/repositories/store_repository.dart';
import '../../../logic/product_details/product_details_cubit.dart';
import '../../widgets/design_image.dart';
import '../../widgets/favorite_button.dart';
import '../../widgets/page_dots.dart';
import '../../widgets/product_card.dart';
import '../../widgets/rating_stars.dart';
import '../../widgets/state_views.dart';
import 'widgets/detail_sections.dart';
import 'widgets/detail_selectors.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  final String productId;

  static Future<void> open(BuildContext context, String productId) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(productId: productId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProductDetailsCubit(context.read<StoreRepository>(), productId)
            ..load(),
      child: const _ProductDetailsView(),
    );
  }
}

class _ProductDetailsView extends StatelessWidget {
  const _ProductDetailsView();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ProductDetailsCubit>().state;
    final details = state.details;

    return Scaffold(
      body: switch (state.status) {
        DetailsStatus.loading => const _WithBackButton(
          child: LoadingView(message: 'Loading product…'),
        ),
        DetailsStatus.error => _WithBackButton(
          child: ErrorView(
            message: state.errorMessage ?? 'Unknown error',
            onRetry: context.read<ProductDetailsCubit>().load,
          ),
        ),
        DetailsStatus.success => _DetailsBody(state: state, details: details!),
      },
      bottomNavigationBar: details == null
          ? null
          : _AddToCartBar(state: state, details: details),
    );
  }
}

class _WithBackButton extends StatelessWidget {
  const _WithBackButton({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: child),
        const SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: _CircleBackButton(),
          ),
        ),
      ],
    );
  }
}

class _CircleBackButton extends StatelessWidget {
  const _CircleBackButton();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Back',
      child: GestureDetector(
        onTap: () => Navigator.of(context).maybePop(),
        child: SizedBox.square(
          dimension: 38,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SvgPicture.asset('assets/svg/back_g.svg', width: 36, height: 36),
              SvgPicture.asset('assets/svg/back_g1.svg', width: 8, height: 14),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailsBody extends StatelessWidget {
  const _DetailsBody({required this.state, required this.details});

  final ProductDetailsState state;
  final ProductDetails details;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductDetailsCubit>();
    final product = details.product;
    final gallery = details.galleryImageUrls;
    const galleryHeight = 451.0;

    return SingleChildScrollView(
      child: Stack(
        children: [
          // ------------------------------------------------------ galerie
          SizedBox(
            height: galleryHeight,
            child: ColoredBox(
              color: const Color(0xFFFFFCFA),
              child: PageView.builder(
                itemCount: gallery.length,
                onPageChanged: cubit.setGalleryPage,
                itemBuilder: (_, i) => DesignImage(
                  product.id,
                  fallbackUrl: gallery[i],
                  detail: true,
                ),
              ),
            ),
          ),
          Positioned(
            top: galleryHeight - 67,
            left: 0,
            right: 0,
            child: PageDots(
              count: gallery.length,
              active: state.galleryIndex,
              color: AppColors.dark,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 59 - MediaQuery.paddingOf(context).top.clamp(0, 44),
              ),
              child: Row(
                children: [
                  const _CircleBackButton(),
                  const Spacer(),
                  FavoriteButton(productId: product.id, size: 32),
                ],
              ),
            ),
          ),
          // ------------------------------------------- foaia albă cu detalii
          Container(
            margin: const EdgeInsets.only(top: galleryHeight - 45),
            padding: const EdgeInsets.fromLTRB(32, 51, 32, 37),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 4,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TitleRow(details: details),
                if (details.colors.isNotEmpty || details.sizes.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  const Divider(height: 1, color: AppColors.line),
                  const SizedBox(height: 16),
                  _Selectors(state: state, details: details),
                  const SizedBox(height: 18),
                  const Divider(height: 1, color: AppColors.line),
                ],
                if (details.description case final description?)
                  ExpandableSection(
                    title: 'Description',
                    expanded: true,
                    arrowUp: state.descriptionExpanded,
                    onToggle: cubit.toggleDescription,
                    child: _Description(
                      text: description,
                      expanded: state.descriptionExpanded,
                      onToggle: cubit.toggleDescription,
                    ),
                  ),
                if (details.rating != null || details.reviews.isNotEmpty)
                  ExpandableSection(
                    title: 'Reviews',
                    expanded: state.reviewsExpanded,
                    onToggle: cubit.toggleReviews,
                    child: _Reviews(details: details),
                  ),
                if (details.similarProducts.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Similar Product',
                    style: ts(
                      16,
                      weight: 400,
                      color: AppColors.sectionInk,
                      lh: 22.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 230,
                    child: ListView.separated(
                      clipBehavior: Clip.none,
                      scrollDirection: Axis.horizontal,
                      itemCount: details.similarProducts.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 20),
                      itemBuilder: (context, i) {
                        final p = details.similarProducts[i];
                        return ProductCard(
                          product: p,
                          showFavorite: false,
                          onTap: () => ProductDetailsScreen.open(context, p.id),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TitleRow extends StatelessWidget {
  const _TitleRow({required this.details});

  final ProductDetails details;

  @override
  Widget build(BuildContext context) {
    final p = details.product;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(p.name, style: ts(18, weight: 500, lh: 25))),
            const SizedBox(width: 12),
            Text(
              formatPrice(p.price, p.currency),
              style: ts(26, weight: 700, lh: 36.56),
            ),
          ],
        ),
        if (details.rating case final rating?) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              RatingStars(rating: rating, size: 20),
              const SizedBox(width: 8),
              Text(
                '(${details.ratingCount})',
                style: ts(12, weight: 300, lh: 16),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Selectors extends StatelessWidget {
  const _Selectors({required this.state, required this.details});

  final ProductDetailsState state;
  final ProductDetails details;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductDetailsCubit>();
    final label = ts(14, weight: 500, color: AppColors.neutral4, lh: 20);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (details.colors.isNotEmpty)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Color', style: label),
                const SizedBox(height: 10),
                ColorSelector(
                  colors: details.colors,
                  selectedId: state.selectedColorId,
                  onSelected: cubit.selectColor,
                ),
              ],
            ),
          ),
        if (details.sizes.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Size', style: label),
              const SizedBox(height: 10),
              SizeSelector(
                sizes: details.sizes,
                selected: state.selectedSize,
                isAvailable: details.isSizeAvailable,
                onSelected: cubit.selectSize,
              ),
            ],
          ),
      ],
    );
  }
}

class _Description extends StatelessWidget {
  const _Description({
    required this.text,
    required this.expanded,
    required this.onToggle,
  });

  final String text;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          maxLines: expanded ? null : 5,
          overflow: expanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: ts(12, weight: 300, lh: 20),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: onToggle,
            style: TextButton.styleFrom(foregroundColor: AppColors.green),
            child: Text(
              expanded ? 'Read less' : 'Read more',
              style: ts(
                12,
                weight: 300,
                color: AppColors.green,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Reviews extends StatelessWidget {
  const _Reviews({required this.details});

  final ProductDetails details;

  @override
  Widget build(BuildContext context) {
    final meta = ts(11, weight: 300, color: AppColors.muted, lh: 17);
    return Column(
      children: [
        if (details.rating case final rating?)
          RatingSummary(
            rating: rating,
            ratingCount: details.ratingCount,
            breakdown: details.ratingBreakdown,
          ),
        const SizedBox(height: 16),
        Row(
          children: [
            Text('${details.reviewCount} Reviews', style: meta),
            const Spacer(),
            Text('WRITE A REVIEW', style: meta),
            const SizedBox(width: 6),
            const Icon(Icons.edit_outlined, size: 13, color: Color(0xFFC8C7CC)),
          ],
        ),
        for (final r in details.reviews) ReviewTile(review: r),
      ],
    );
  }
}

class _AddToCartBar extends StatelessWidget {
  const _AddToCartBar({required this.state, required this.details});

  final ProductDetailsState state;
  final ProductDetails details;

  void _addToCart(BuildContext context) {
    final extras = [
      if (state.selectedColor case final c?) c.name,
      if (state.selectedSize case final s?) 'size $s',
    ];
    final text = extras.isEmpty
        ? '${details.product.name} added to cart'
        : '${details.product.name} (${extras.join(', ')}) added to cart';
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final enabled = details.canAddToCart;
    return Material(
      color: enabled ? AppColors.dark : AppColors.grey,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: enabled ? () => _addToCart(context) : null,
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 82,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/svg/bag.svg', width: 24, height: 24),
                const SizedBox(width: 13),
                Text(
                  details.addToCartLabel,
                  style: ts(18, weight: 700, color: Colors.white, lh: 25.3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
