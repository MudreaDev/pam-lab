import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product_details.dart';
import '../../domain/repositories/store_repository.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this._repository, this.productId) : super(const ProductDetailsState());

  final StoreRepository _repository;
  final String productId;

  Future<void> load() async {
    emit(const ProductDetailsState());
    try {
      final details = await _repository.fetchProductDetails(productId);
      if (isClosed) return;
      emit(
        ProductDetailsState(
          status: DetailsStatus.success,
          details: details,
          selectedColorId: details.selectedColorId ?? details.colors.firstOrNull?.id,
          selectedSize: details.selectedSize,
          descriptionExpanded: details.descriptionExpanded,
        ),
      );
    } catch (e) {
      if (!isClosed) {
        emit(ProductDetailsState(status: DetailsStatus.error, errorMessage: e.toString()));
      }
    }
  }

  void selectColor(String id) => emit(state.copyWith(selectedColorId: id));

  void selectSize(String size) {
    final details = state.details;
    if (details == null || !details.isSizeAvailable(size)) return;
    emit(state.copyWith(selectedSize: size));
  }

  void toggleDescription() => emit(state.copyWith(descriptionExpanded: !state.descriptionExpanded));

  void toggleReviews() => emit(state.copyWith(reviewsExpanded: !state.reviewsExpanded));

  void setGalleryPage(int index) => emit(state.copyWith(galleryIndex: index));
}
