part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeSuccess extends HomeState {
  const HomeSuccess(this.data, {required this.selectedCategoryId});

  final HomeData data;
  final String? selectedCategoryId;

  HomeSuccess copyWith({String? selectedCategoryId}) =>
      HomeSuccess(data, selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId);

  @override
  List<Object?> get props => [data, selectedCategoryId];
}

final class HomeEmpty extends HomeState {
  const HomeEmpty();
}

final class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
