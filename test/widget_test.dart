import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gemstore/app.dart';
import 'package:gemstore/data/repositories/store_repository.dart';

import 'helpers.dart';

void main() {
  testWidgets('shows Loading, then the home page; opens product details', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    // în teste nu există rețea, deci imaginile din JSON sunt înlocuite cu placeholder
    await tester.pumpWidget(
      GemStoreApp(
        repository: StoreRepository(FileDataSource()),
        loadNetworkMedia: false,
      ),
    );
    expect(find.text('Loading store…'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('Feature Products'), findsOneWidget);
    expect(find.text('Turtleneck Sweater'), findsOneWidget);

    await tester.drag(find.byType(ListView).at(1), const Offset(-180, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sportwear Set'));
    await tester.pumpAndSettle();
    expect(find.text('Description'), findsOneWidget);
    expect(find.text('Add To Cart'), findsOneWidget);
  });

  testWidgets('catalog search shows the Empty state', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      GemStoreApp(
        repository: StoreRepository(FileDataSource()),
        loadNetworkMedia: false,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Catalog'));
    await tester.pumpAndSettle();
    expect(find.text('8 items'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.text('No results'), findsOneWidget);
  });
}
