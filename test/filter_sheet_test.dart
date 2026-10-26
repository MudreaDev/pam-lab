import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gemstore/app.dart';
import 'package:gemstore/data/repositories/store_repository.dart';

import 'helpers.dart';

void main() {
  testWidgets('filter sheet opens', (tester) async {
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
    await tester.tap(find.text('Filter'));
    await tester.pumpAndSettle();
    expect(find.text('Apply'), findsOneWidget);
  });
}
