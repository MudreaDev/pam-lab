import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/home_data.dart';
import '../../domain/repositories/store_repository.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeLoading());

  final StoreRepository _repository;

  Future<void> load({bool refresh = false}) async {
    if (refresh) _repository.refresh();
    emit(const HomeLoading());
    try {
      final data = await _repository.fetchHome();
      if (isClosed) return;
      if (data.isEmpty) {
        emit(const HomeEmpty());
        return;
      }
      final selected =
          data.categories.where((c) => c.selected).firstOrNull ?? data.categories.firstOrNull;
      emit(HomeSuccess(data, selectedCategoryId: selected?.id));
    } catch (e) {
      if (!isClosed) emit(HomeError(e.toString()));
    }
  }

  void selectCategory(String id) {
    final current = state;
    if (current is HomeSuccess) emit(current.copyWith(selectedCategoryId: id));
  }
}
