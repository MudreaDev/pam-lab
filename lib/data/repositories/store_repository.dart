import '../../domain/repositories/store_repository.dart' show StoreException;
import '../../domain/repositories/store_repository.dart' as domain;
export '../../domain/repositories/store_repository.dart' show StoreException;
import '../datasources/store_data_source.dart';
import '../models/home_data.dart';
import '../models/product.dart';
import '../models/product_details.dart';
import '../models/store_data.dart';

/// Sursa unică de date pentru Cubit-uri. Încarcă JSON-ul o singură dată și
/// păstrează rezultatul în cache până la [refresh].
class StoreRepository implements domain.StoreRepository {
  StoreRepository(this._source);

  final StoreDataSource _source;
  Future<StoreData>? _cache;

  /// Dacă e true, următoarea încărcare eșuează (pentru demonstrarea stării Error).
  bool failNextLoad = false;

  /// Dacă e true, următoarea încărcare întoarce un JSON gol (starea Empty).
  bool emptyNextLoad = false;

  Future<StoreData> _data() => _cache ??= _fetch();

  Future<StoreData> _fetch() async {
    try {
      if (failNextLoad) {
        failNextLoad = false;
        await Future<void>.delayed(const Duration(milliseconds: 600));
        throw const StoreException('Simulated network error');
      }
      if (emptyNextLoad) {
        emptyNextLoad = false;
        await Future<void>.delayed(const Duration(milliseconds: 600));
        return StoreData.fromJson(const {});
      }
      return StoreData.fromJson(await _source.load());
    } catch (e) {
      _cache = null; // la următoarea cerere se reîncearcă
      if (e is StoreException) rethrow;
      throw StoreException('Could not load store data ($e)');
    }
  }

  @override
  void refresh() => _cache = null;

  @override
  Future<HomeData> fetchHome() async => (await _data()).home;

  /// Toate produsele (fără duplicate), pentru lista cu căutare/filtrare/sortare.
  @override
  Future<List<Product>> fetchProducts() async {
    final data = await _data();
    final all = [
      ...data.home.featureProducts,
      ...data.home.recommended,
      ...?data.productPage?.similarProducts,
    ];
    final seen = <String>{};
    return [
      for (final p in all)
        if (seen.add(p.id)) p,
    ];
  }

  @override
  Future<ProductDetails> fetchProductDetails(String id) async {
    final page = (await _data()).productPage;
    if (page != null && page.product.id == id) return page;

    final products = await fetchProducts();
    final product = products.where((p) => p.id == id).firstOrNull;
    if (product == null) throw StoreException('Product "$id" not found');

    final similar = products
        .where((p) => p.section == product.section && p.id != id)
        .toList();
    return ProductDetails.basic(product, similar: similar);
  }

  @override
  Future<Set<String>> fetchInitialFavorites() async {
    final page = (await _data()).productPage;
    return {if (page != null && page.isFavorite) page.product.id};
  }
}
