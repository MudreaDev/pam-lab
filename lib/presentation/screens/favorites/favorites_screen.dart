import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../logic/catalog/catalog_cubit.dart';
import '../../../logic/favorites/favorites_cubit.dart';
import '../../../logic/navigation/tab_cubit.dart';
import '../../widgets/favorite_button.dart';
import '../../widgets/product_tile.dart';
import '../../widgets/state_views.dart';
import '../product_details/product_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesCubit>().state;
    final catalog = context.watch<CatalogCubit>().state;

    final Widget body;
    if (catalog.status == CatalogStatus.loading) {
      body = const LoadingView();
    } else if (catalog.status == CatalogStatus.error) {
      body = ErrorView(
        message: catalog.errorMessage ?? 'Unknown error',
        onRetry: () => context.read<CatalogCubit>().load(refresh: true),
      );
    } else {
      final products = catalog.allProducts
          .where((p) => favorites.contains(p.id))
          .toList();
      body = products.isEmpty
          ? EmptyView(
              icon: Icons.favorite_border_rounded,
              title: 'No favorites yet',
              message: 'Tap the heart on a product to save it here.',
              actionLabel: 'Browse catalog',
              onAction: () => context.read<TabCubit>().select(AppTab.catalog),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              itemCount: products.length,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (context, i) => ProductTile(
                product: products[i],
                onTap: () => ProductDetailsScreen.open(context, products[i].id),
                trailing: FavoriteButton(productId: products[i].id, size: 34),
              ),
            );
    }

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () => context.read<TabCubit>().select(AppTab.home),
        ),
        title: const Text('Favorites'),
      ),
      body: body,
    );
  }
}
