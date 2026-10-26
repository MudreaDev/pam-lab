import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gemstore/app.dart';
import 'package:gemstore/data/repositories/store_repository.dart';
import 'package:gemstore/presentation/screens/product_details/product_details_screen.dart';

import 'helpers.dart';

void main() {
  testWidgets('render V1 screens with real assets and JSON data', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 44);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPadding);
    await tester.binding.setSurfaceSize(const Size(375, 1900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    for (final font in ['Outfit', 'Nunito', 'Roboto']) {
      await (FontLoader(
        font,
      )..addFont(rootBundle.load('assets/fonts/$font.ttf'))).load();
    }
    await (FontLoader(
      'Poppins',
    )..addFont(rootBundle.load('assets/fonts/Poppins-Regular.ttf'))).load();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
    final capture = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: capture,
        child: GemStoreApp(
          repository: StoreRepository(FileDataSource()),
          loadNetworkMedia: false,
        ),
      ),
    );
    await tester.pumpAndSettle();
    Future<void> snapshot(String name) async {
      await tester.runAsync(() async {
        // Let local image codecs finish, including the large original hero.
        await Future<void>.delayed(const Duration(milliseconds: 600));
      });
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.runAsync(() async {
        final image =
            await (capture.currentContext!.findRenderObject()
                    as RenderRepaintBoundary)
                .toImage();
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        Directory('build/design-review').createSync(recursive: true);
        File('build/design-review/$name.png')
            .writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
    }

    await snapshot('home');
    final context = tester.element(find.text('GemStore').first);
    ProductDetailsScreen.open(context, 'p003');
    await tester.pumpAndSettle();
    await snapshot('product');
    expect(find.text('Sportwear Set'), findsOneWidget);
    expect(find.text('Add To Cart'), findsOneWidget);
  });
}
