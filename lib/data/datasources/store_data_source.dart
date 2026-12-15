import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

abstract interface class StoreDataSource {
  Future<Map<String, dynamic>> load();
}

/// Citește fișierul JSON inclus în proiect (assets/data) în mod asincron.
class AssetStoreDataSource implements StoreDataSource {
  AssetStoreDataSource({
    AssetBundle? bundle,
    this.assetPath = 'assets/data/gemstore_v1.json',
    this.latency = const Duration(milliseconds: 900),
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final String assetPath;

  /// Întârziere artificială, ca să se vadă starea Loading (ca la un API real).
  final Duration latency;

  @override
  Future<Map<String, dynamic>> load() async {
    await Future<void>.delayed(latency);
    final raw = await _bundle.loadString(assetPath);
    // Parsarea se face într-un isolate separat, ca să nu blocheze UI-ul.
    return compute(_decode, raw);
  }
}

Map<String, dynamic> _decode(String raw) =>
    jsonDecode(raw) as Map<String, dynamic>;
