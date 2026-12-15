import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gemstore/app.dart';
import 'package:gemstore/data/datasources/http_store_data_source.dart';
import 'package:gemstore/data/datasources/store_data_source.dart';
import 'package:gemstore/data/repositories/store_repository.dart';

class _RealHttpOverrides extends HttpOverrides {}

class _LiveSnapshotSource implements StoreDataSource {
  _LiveSnapshotSource(this.json);
  final Map<String, dynamic> json;
  @override
  Future<Map<String, dynamic>> load() async => json;
}

/// Explicit opt-in: flutter test --dart-define=LIVE_API=true test/live_api_test.dart
void main() {
  testWidgets(
    'live v1 HTTP data renders all eight products and product details',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      late Map<String, dynamic> liveJson;
      late StoreRepository repository;
      await tester.runAsync(
        () => HttpOverrides.runWithHttpOverrides(() async {
          liveJson = await HttpStoreDataSource().load();
          repository = StoreRepository(_LiveSnapshotSource(liveJson));
          final home = await repository.fetchHome();
          final products = await repository.fetchProducts();
          final details = await repository.fetchProductDetails('p003');
          expect(home.featureProducts.map((p) => p.id), [
            'p001',
            'p002',
            'p003',
          ]);
          expect(home.recommended.map((p) => p.id), ['p004', 'p005']);
          expect(details.similarProducts.map((p) => p.id), [
            'p006',
            'p007',
            'p008',
          ]);
          expect(products.map((p) => p.id).toSet(), {
            'p001',
            'p002',
            'p003',
            'p004',
            'p005',
            'p006',
            'p007',
            'p008',
          });
          for (final product in products) {
            final page = await repository.fetchProductDetails(product.id);
            expect(page.product.name, product.name);
            expect(page.product.price, product.price);
          }
        }, _RealHttpOverrides()),
      );
      // Create futures in the widget test's fake async zone from the live snapshot.
      repository = StoreRepository(_LiveSnapshotSource(liveJson));
      await tester.pumpWidget(
        GemStoreApp(repository: repository, loadNetworkMedia: false),
      );
      await tester.pumpAndSettle();
      expect(find.text('Turtleneck Sweater'), findsOneWidget);
      await tester.tap(find.byTooltip('Menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Catalog'));
      await tester.pumpAndSettle();
      expect(find.text('8 items'), findsOneWidget);
      // Search each API product to verify it is reachable in the actual catalog UI.
      for (final product in await repository.fetchProducts()) {
        await tester.enterText(find.byType(TextField), product.name);
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
        expect(find.text(product.name), findsWidgets);
        expect(find.text('1 item'), findsOneWidget);
      }
      await tester.enterText(find.byType(TextField), 'Sportwear Set');
      await tester.pumpAndSettle(const Duration(milliseconds: 400));
      await tester.tap(find.text('Sportwear Set').last);
      await tester.pumpAndSettle();
      expect(find.text('Description'), findsOneWidget);
      expect(find.text('Add To Cart'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
    skip: !const bool.fromEnvironment('LIVE_API'),
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
