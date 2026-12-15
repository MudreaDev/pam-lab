import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:gemstore/data/datasources/http_store_data_source.dart';
import 'package:gemstore/data/models/store_json.dart';
import 'package:gemstore/data/repositories/store_repository.dart';

import 'helpers.dart';

void main() {
  final fixture = FileDataSource.realJson();
  http.Response success(http.Request request) => http.Response(
    jsonEncode(
      fixture[request.url.path.endsWith('/details')
          ? 'productPage'
          : 'homePage'],
    ),
    200,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );

  test(
    'v1 HTTP responses reach the repository and are cached until refresh',
    () async {
      final requests = <http.Request>[];
      final client = MockClient((request) async {
        requests.add(request);
        return success(request);
      });
      addTearDown(client.close);
      final repo = StoreRepository(HttpStoreDataSource(client: client));
      final home = await repo.fetchHome();
      final details = await repo.fetchProductDetails('p003');
      expect(home.featureProducts, hasLength(3));
      expect(details.reviews, hasLength(2));
      expect(await repo.fetchProducts(), hasLength(8));
      expect(requests.map((r) => r.url.toString()).toSet(), {
        '${HttpStoreDataSource.baseUrl}/feed',
        '${HttpStoreDataSource.baseUrl}/feed/details',
      });
      expect(
        requests.every(
          (r) => r.method == 'GET' && r.headers['Accept'] == 'application/json',
        ),
        isTrue,
      );
      expect(requests, hasLength(2));
      repo.refresh();
      await repo.fetchHome();
      expect(requests, hasLength(4));
    },
  );

  test(
    'HTTP failure is reported and retry does not reuse a failed cache',
    () async {
      var failed = true;
      final client = MockClient(
        (request) async =>
            failed ? http.Response('Unavailable', 503) : success(request),
      );
      addTearDown(client.close);
      final repo = StoreRepository(HttpStoreDataSource(client: client));
      await expectLater(
        repo.fetchHome(),
        throwsA(
          isA<StoreException>().having(
            (e) => e.message,
            'message',
            contains('503'),
          ),
        ),
      );
      failed = false;
      expect((await repo.fetchHome()).storeName, 'GemStore');
    },
  );

  for (final body in ['<html>not JSON</html>', '[]', '{}']) {
    test('rejects malformed or unexpected response: $body', () async {
      final client = MockClient((_) async => http.Response(body, 200));
      addTearDown(client.close);
      await expectLater(
        HttpStoreDataSource(client: client).load(),
        throwsA(isA<StoreException>()),
      );
    });
  }

  test('connection errors become a user-facing failure', () async {
    final client = MockClient(
      (_) async => throw http.ClientException('offline'),
    );
    addTearDown(client.close);
    await expectLater(
      HttpStoreDataSource(client: client).load(),
      throwsA(
        isA<StoreException>().having(
          (e) => e.message,
          'message',
          contains('connection'),
        ),
      ),
    );
  });

  test('slow requests time out', () async {
    final client = MockClient((_) => Completer<http.Response>().future);
    addTearDown(client.close);
    await expectLater(
      HttpStoreDataSource(
        client: client,
        timeout: const Duration(milliseconds: 5),
      ).load(),
      throwsA(
        isA<StoreException>().having(
          (e) => e.message,
          'message',
          contains('too long'),
        ),
      ),
    );
  });

  test('home and details survive JSON serialization and deserialization', () {
    final home = HomeDataJson.fromJson(
      fixture['homePage'] as Map<String, dynamic>,
    );
    final details = ProductDetailsJson.fromJson(
      (fixture['productPage'] as Map<String, dynamic>)['product']
          as Map<String, dynamic>,
    );
    expect(
      HomeDataJson.fromJson(
        jsonDecode(jsonEncode(HomeDataJson.toJson(home)))
            as Map<String, dynamic>,
      ),
      home,
    );
    expect(
      ProductDetailsJson.fromJson(
        jsonDecode(jsonEncode(ProductDetailsJson.toJson(details)))
            as Map<String, dynamic>,
      ),
      details,
    );
  });
}
