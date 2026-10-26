import 'package:flutter/material.dart';

import 'app.dart';
import 'data/datasources/store_data_source.dart';
import 'data/repositories/store_repository.dart';

void main() {
  final repository = StoreRepository(AssetStoreDataSource());
  runApp(GemStoreApp(repository: repository));
}
