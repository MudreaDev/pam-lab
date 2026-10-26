import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_theme.dart';
import '../../data/repositories/store_repository.dart';
import '../../logic/catalog/catalog_cubit.dart';
import '../../logic/favorites/favorites_cubit.dart';
import '../../logic/home/home_cubit.dart';
import '../../logic/navigation/tab_cubit.dart';
import 'catalog/catalog_screen.dart';
import 'favorites/favorites_screen.dart';
import 'home/home_screen.dart';

/// Ecranul principal: tab-urile Home / Catalog / Favorites + meniul lateral.
class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tab = context.watch<TabCubit>().state;
    final favoritesCount = context.select<FavoritesCubit, int>((c) => c.state.length);

    return Scaffold(
      drawer: const _DemoDrawer(),
      body: IndexedStack(
        index: tab.index,
        children: const [HomeScreen(), CatalogScreen(), FavoritesScreen()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab.index,
        onDestinationSelected: (i) => context.read<TabCubit>().select(AppTab.values[i]),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Catalog',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: favoritesCount > 0,
              label: Text('$favoritesCount'),
              child: const Icon(Icons.favorite_border_rounded),
            ),
            selectedIcon: Badge(
              isLabelVisible: favoritesCount > 0,
              label: Text('$favoritesCount'),
              child: const Icon(Icons.favorite_rounded),
            ),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}

/// Meniu pentru demonstrarea stărilor la susținerea laboratorului.
class _DemoDrawer extends StatelessWidget {
  const _DemoDrawer();

  void _reloadAll(BuildContext context, {bool fail = false, bool empty = false}) {
    context.read<StoreRepository>()
      ..failNextLoad = fail
      ..emptyNextLoad = empty
      ..refresh();
    // ambele Cubit-uri folosesc același Future din repository
    context.read<HomeCubit>().load();
    context.read<CatalogCubit>().load();
    if (!fail && !empty) context.read<FavoritesCubit>().load();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 4),
              child: Text('GemStore', style: ts(24, weight: 700)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Text(
                'Lab 3 · Cubit + async JSON',
                style: ts(13, weight: 300, color: AppColors.neutral4),
              ),
            ),
            const Divider(color: AppColors.line),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 4),
              child: Text('DEMO STATES', style: ts(11, weight: 600, color: AppColors.grey, ls: 1)),
            ),
            ListTile(
              leading: const Icon(Icons.refresh_rounded),
              title: const Text('Reload data (Loading → Success)'),
              onTap: () => _reloadAll(context),
            ),
            ListTile(
              leading: const Icon(Icons.inbox_outlined),
              title: const Text('Simulate empty data (Empty)'),
              onTap: () => _reloadAll(context, empty: true),
            ),
            ListTile(
              leading: const Icon(Icons.cloud_off_rounded),
              title: const Text('Simulate load error (Error)'),
              onTap: () => _reloadAll(context, fail: true),
            ),
          ],
        ),
      ),
    );
  }
}
