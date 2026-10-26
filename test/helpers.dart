import 'dart:convert';
import 'dart:io';

import 'package:gemstore/data/datasources/store_data_source.dart';

/// Sursă de date pentru teste: citește JSON-ul real direct de pe disc.
class FileDataSource implements StoreDataSource {
  FileDataSource({this.json, this.error});

  final Map<String, dynamic>? json;
  final Object? error;
  int calls = 0;

  static Map<String, dynamic> realJson() =>
      jsonDecode(File('assets/data/gemstore_v1.json').readAsStringSync()) as Map<String, dynamic>;

  @override
  Future<Map<String, dynamic>> load() async {
    calls++;
    if (error != null) throw error!;
    return json ?? realJson();
  }
}
