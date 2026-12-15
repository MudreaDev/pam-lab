import 'package:flutter/material.dart';

import 'app.dart';
import 'data/datasources/http_store_data_source.dart';
import 'data/repositories/store_repository.dart';

void main() {
  final repository = StoreRepository(HttpStoreDataSource());
  runApp(GemStoreApp(repository: repository));
}
