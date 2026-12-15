import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/store_repository.dart';

/// Id-urile produselor favorite. Valoarea inițială vine din JSON
/// (`productPage.product.actions.isFavorite`).
class FavoritesCubit extends Cubit<Set<String>> {
  FavoritesCubit(this._repository) : super(const {});

  final StoreRepository _repository;

  Future<void> load() async {
    try {
      final initial = await _repository.fetchInitialFavorites();
      // nu suprascriem ce a marcat deja utilizatorul cât timp se încărca
      if (!isClosed) emit({...initial, ...state});
    } catch (_) {
      // favoritele inițiale sunt opționale; erorile se afișează de alte ecrane
    }
  }

  bool isFavorite(String id) => state.contains(id);

  void toggle(String id) {
    final next = {...state};
    if (!next.remove(id)) next.add(id);
    emit(next);
  }
}
