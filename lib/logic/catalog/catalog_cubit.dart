import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/store_repository.dart';

part 'catalog_state.dart';

/// Lista de produse cu căutare, filtrare și sortare.
class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit(this._repository, {this.searchDebounce = const Duration(milliseconds: 300)})
    : super(const CatalogState());

  final StoreRepository _repository;
  final Duration searchDebounce;
  Timer? _debounce;

  Future<void> load({bool refresh = false}) async {
    if (refresh) _repository.refresh();
    emit(state.copyWith(status: CatalogStatus.loading));
    try {
      final products = await _repository.fetchProducts();
      if (isClosed) return;
      _apply(state.copyWith(status: CatalogStatus.success, allProducts: products));
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(status: CatalogStatus.error, errorMessage: e.toString()));
      }
    }
  }

  /// Căutarea se aplică după o scurtă pauză în tastare (debounce).
  void search(String query) {
    _debounce?.cancel();
    if (searchDebounce == Duration.zero) {
      _apply(state.copyWith(query: query));
      return;
    }
    _debounce = Timer(searchDebounce, () => _apply(state.copyWith(query: query)));
  }

  void setSort(SortOption sort) => _apply(state.copyWith(sort: sort));

  void setFilter(CatalogFilter filter) => _apply(state.copyWith(filter: filter));

  void showSection(ProductSection section) => _apply(
    state.copyWith(
      query: '',
      filter: CatalogFilter(sections: {section}),
    ),
  );

  void clearFilters() =>
      _apply(state.copyWith(query: '', filter: const CatalogFilter(), sort: SortOption.none));

  void _apply(CatalogState next) {
    if (isClosed) return;
    if (next.status == CatalogStatus.error ||
        (next.status == CatalogStatus.loading && next.allProducts.isEmpty)) {
      emit(next);
      return;
    }
    final q = next.query.trim().toLowerCase();
    final visible = next.allProducts
        .where((p) => q.isEmpty || p.name.toLowerCase().contains(q))
        .where(next.filter.matches)
        .toList();

    switch (next.sort) {
      case SortOption.none:
        break;
      case SortOption.priceAsc:
        visible.sort((a, b) => a.price.compareTo(b.price));
      case SortOption.priceDesc:
        visible.sort((a, b) => b.price.compareTo(a.price));
      case SortOption.nameAsc:
        visible.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      case SortOption.nameDesc:
        visible.sort((a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()));
    }

    emit(
      next.copyWith(
        status: visible.isEmpty ? CatalogStatus.empty : CatalogStatus.success,
        visibleProducts: visible,
      ),
    );
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
