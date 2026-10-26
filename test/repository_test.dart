import 'package:flutter_test/flutter_test.dart';
import 'package:gemstore/data/models/product.dart';
import 'package:gemstore/data/repositories/store_repository.dart';

import 'helpers.dart';

void main() {
  test('parses home data from the variant 1 JSON', () async {
    final repo = StoreRepository(FileDataSource());
    final home = await repo.fetchHome();

    expect(home.storeName, 'GemStore');
    expect(home.categories.map((c) => c.name), ['Women', 'Men', 'Accessories', 'Beauty']);
    expect(home.heroBanner!.slides, 3);
    expect(home.featureProducts, hasLength(3));
    expect(home.recommended.first.name, 'White fashion hoodie');
    expect(home.topCollections, hasLength(2));
    expect(home.categoryPromos.last.title, 'Elegant Design');
  });

  test('merges all products without duplicates', () async {
    final products = await StoreRepository(FileDataSource()).fetchProducts();

    expect(products.map((p) => p.id), [
      'p001',
      'p002',
      'p003',
      'p004',
      'p005',
      'p006',
      'p007',
      'p008',
    ]);
    expect(products.where((p) => p.section == ProductSection.similar), hasLength(3));
  });

  test('returns full details for the product page and basic details otherwise', () async {
    final repo = StoreRepository(FileDataSource());

    final full = await repo.fetchProductDetails('p003');
    expect(full.colors.map((c) => c.name), ['Beige', 'Black', 'Coral']);
    expect(full.isSizeAvailable('S'), isFalse);
    expect(full.isSizeAvailable('L'), isTrue);
    expect(full.reviews.last.author, 'Kelly Rihanna');
    expect(full.ratingBreakdown.first.percentage, 80);
    expect(full.isFavorite, isTrue);

    final basic = await repo.fetchProductDetails('p004');
    expect(basic.product.name, 'White fashion hoodie');
    expect(basic.reviews, isEmpty);
    expect(basic.similarProducts.map((p) => p.id), ['p005']);

    expect(repo.fetchProductDetails('nope'), throwsA(isA<StoreException>()));
  });

  test('caches data and reloads after refresh', () async {
    final source = FileDataSource();
    final repo = StoreRepository(source);
    await repo.fetchHome();
    await repo.fetchProducts();
    expect(source.calls, 1);

    repo.refresh();
    await repo.fetchHome();
    expect(source.calls, 2);
  });

  test('initial favorites come from actions.isFavorite', () async {
    expect(await StoreRepository(FileDataSource()).fetchInitialFavorites(), {'p003'});
  });
}
