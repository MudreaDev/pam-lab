import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gemstore/data/models/product.dart';
import 'package:gemstore/data/repositories/store_repository.dart';
import 'package:gemstore/logic/catalog/catalog_cubit.dart';
import 'package:gemstore/logic/favorites/favorites_cubit.dart';
import 'package:gemstore/logic/home/home_cubit.dart';
import 'package:gemstore/logic/product_details/product_details_cubit.dart';

import 'helpers.dart';

StoreRepository _repo({Map<String, dynamic>? json, Object? error}) =>
    StoreRepository(FileDataSource(json: json, error: error));

CatalogCubit _catalog(StoreRepository repo) => CatalogCubit(repo, searchDebounce: Duration.zero);

void main() {
  group('HomeCubit', () {
    blocTest<HomeCubit, HomeState>(
      'Loading -> Success',
      build: () => HomeCubit(_repo()),
      act: (c) => c.load(),
      expect: () => [
        const HomeLoading(),
        isA<HomeSuccess>().having((s) => s.selectedCategoryId, 'selected', 'women'),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'Loading -> Empty for an empty file',
      build: () => HomeCubit(_repo(json: const {})),
      act: (c) => c.load(),
      expect: () => const [HomeLoading(), HomeEmpty()],
    );

    blocTest<HomeCubit, HomeState>(
      'Loading -> Error when the source fails',
      build: () => HomeCubit(_repo(error: Exception('boom'))),
      act: (c) => c.load(),
      expect: () => [const HomeLoading(), isA<HomeError>()],
    );

    blocTest<HomeCubit, HomeState>(
      'selectCategory changes the selected category',
      build: () => HomeCubit(_repo()),
      act: (c) async {
        await c.load();
        c.selectCategory('beauty');
      },
      skip: 2,
      expect: () => [isA<HomeSuccess>().having((s) => s.selectedCategoryId, 'selected', 'beauty')],
    );
  });

  group('CatalogCubit', () {
    test('an empty API response becomes Empty instead of remaining Loading', () async {
      final c = _catalog(_repo(json: const {}));
      addTearDown(c.close);
      await c.load();
      expect(c.state.status, CatalogStatus.empty);
      expect(c.state.visibleProducts, isEmpty);
    });

    test('loads all products', () async {
      final c = _catalog(_repo());
      await c.load();
      expect(c.state.status, CatalogStatus.success);
      expect(c.state.visibleProducts, hasLength(8));
    });

    test('search is case-insensitive and becomes Empty with no matches', () async {
      final c = _catalog(_repo());
      await c.load();

      c.search('DRESS');
      expect(c.state.visibleProducts.map((p) => p.name), ['Long Sleeve Dress']);

      c.search('xyz');
      expect(c.state.status, CatalogStatus.empty);

      c.clearFilters();
      expect(c.state.status, CatalogStatus.success);
      expect(c.state.visibleProducts, hasLength(8));
    });

    test('sorts by price and name', () async {
      final c = _catalog(_repo());
      await c.load();

      c.setSort(SortOption.priceAsc);
      expect(c.state.visibleProducts.first.price, 29.0);
      expect(c.state.visibleProducts.last.price, 80.0);

      c.setSort(SortOption.nameDesc);
      expect(c.state.visibleProducts.first.name, 'White fashion hoodie');
    });

    test('filters by section and price range', () async {
      final c = _catalog(_repo());
      await c.load();

      c.showSection(ProductSection.recommended);
      expect(c.state.visibleProducts.map((p) => p.id), ['p004', 'p005']);

      c.setFilter(const CatalogFilter(minPrice: 40, maxPrice: 50));
      expect(c.state.visibleProducts.map((p) => p.id), ['p002', 'p006', 'p008']);
    });

    test('Error state on failure', () async {
      final c = _catalog(_repo(error: Exception('boom')));
      await c.load();
      expect(c.state.status, CatalogStatus.error);
      expect(c.state.errorMessage, contains('boom'));
    });
  });

  group('FavoritesCubit', () {
    test('starts with JSON favorites and toggles', () async {
      final c = FavoritesCubit(_repo());
      await c.load();
      expect(c.state, {'p003'});

      c.toggle('p001');
      c.toggle('p003');
      expect(c.state, {'p001'});
    });
  });

  group('ProductDetailsCubit', () {
    test('uses JSON selections and blocks unavailable sizes', () async {
      final c = ProductDetailsCubit(_repo(), 'p003');
      await c.load();
      expect(c.state.status, DetailsStatus.success);
      expect(c.state.selectedColorId, 'beige');
      expect(c.state.selectedSize, 'L');

      c.selectSize('S'); // indisponibil în JSON
      expect(c.state.selectedSize, 'L');

      c.selectColor('coral');
      expect(c.state.selectedColor!.name, 'Coral');

      c.toggleDescription();
      expect(c.state.descriptionExpanded, isTrue);
    });

    test('Error for an unknown product', () async {
      final c = ProductDetailsCubit(_repo(), 'missing');
      await c.load();
      expect(c.state.status, DetailsStatus.error);
    });
  });
}
