part of 'catalog_cubit.dart';

enum CatalogStatus { loading, success, empty, error }

enum SortOption {
  none('Default'),
  priceAsc('Price: low to high'),
  priceDesc('Price: high to low'),
  nameAsc('Name: A to Z'),
  nameDesc('Name: Z to A');

  const SortOption(this.label);
  final String label;
}

class CatalogFilter extends Equatable {
  const CatalogFilter({this.sections = const {}, this.minPrice, this.maxPrice});

  /// Gol = toate secțiunile.
  final Set<ProductSection> sections;
  final double? minPrice;
  final double? maxPrice;

  bool get isActive => sections.isNotEmpty || minPrice != null || maxPrice != null;

  bool matches(Product p) =>
      (sections.isEmpty || sections.contains(p.section)) &&
      (minPrice == null || p.price >= minPrice!) &&
      (maxPrice == null || p.price <= maxPrice!);

  @override
  List<Object?> get props => [sections, minPrice, maxPrice];
}

class CatalogState extends Equatable {
  const CatalogState({
    this.status = CatalogStatus.loading,
    this.allProducts = const [],
    this.visibleProducts = const [],
    this.query = '',
    this.filter = const CatalogFilter(),
    this.sort = SortOption.none,
    this.errorMessage,
  });

  final CatalogStatus status;
  final List<Product> allProducts;
  final List<Product> visibleProducts;
  final String query;
  final CatalogFilter filter;
  final SortOption sort;
  final String? errorMessage;

  double get lowestPrice =>
      allProducts.isEmpty ? 0 : allProducts.map((p) => p.price).reduce((a, b) => a < b ? a : b);

  double get highestPrice =>
      allProducts.isEmpty ? 0 : allProducts.map((p) => p.price).reduce((a, b) => a > b ? a : b);

  CatalogState copyWith({
    CatalogStatus? status,
    List<Product>? allProducts,
    List<Product>? visibleProducts,
    String? query,
    CatalogFilter? filter,
    SortOption? sort,
    String? errorMessage,
  }) => CatalogState(
    status: status ?? this.status,
    allProducts: allProducts ?? this.allProducts,
    visibleProducts: visibleProducts ?? this.visibleProducts,
    query: query ?? this.query,
    filter: filter ?? this.filter,
    sort: sort ?? this.sort,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [
    status,
    allProducts,
    visibleProducts,
    query,
    filter,
    sort,
    errorMessage,
  ];
}
