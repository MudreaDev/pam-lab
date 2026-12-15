import '../entities/home_data.dart';
import '../entities/product.dart';
import '../entities/product_details.dart';

class StoreException implements Exception {
  const StoreException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// Contract folosit de prezentare; nu depinde de HTTP, JSON sau Flutter.
abstract interface class StoreRepository {
  Future<HomeData> fetchHome();
  Future<List<Product>> fetchProducts();
  Future<ProductDetails> fetchProductDetails(String id);
  Future<Set<String>> fetchInitialFavorites();
  void refresh();
  // Comenzile demo existente sunt păstrate.
  set failNextLoad(bool value);
  set emptyNextLoad(bool value);
}
