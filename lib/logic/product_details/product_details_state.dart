part of 'product_details_cubit.dart';

enum DetailsStatus { loading, success, error }

class ProductDetailsState extends Equatable {
  const ProductDetailsState({
    this.status = DetailsStatus.loading,
    this.details,
    this.selectedColorId,
    this.selectedSize,
    this.descriptionExpanded = false,
    this.reviewsExpanded = true,
    this.galleryIndex = 0,
    this.errorMessage,
  });

  final DetailsStatus status;
  final ProductDetails? details;
  final String? selectedColorId;
  final String? selectedSize;
  final bool descriptionExpanded;
  final bool reviewsExpanded;
  final int galleryIndex;
  final String? errorMessage;

  ProductColor? get selectedColor =>
      details?.colors.where((c) => c.id == selectedColorId).firstOrNull;

  ProductDetailsState copyWith({
    String? selectedColorId,
    String? selectedSize,
    bool? descriptionExpanded,
    bool? reviewsExpanded,
    int? galleryIndex,
  }) => ProductDetailsState(
    status: status,
    details: details,
    selectedColorId: selectedColorId ?? this.selectedColorId,
    selectedSize: selectedSize ?? this.selectedSize,
    descriptionExpanded: descriptionExpanded ?? this.descriptionExpanded,
    reviewsExpanded: reviewsExpanded ?? this.reviewsExpanded,
    galleryIndex: galleryIndex ?? this.galleryIndex,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [
    status,
    details,
    selectedColorId,
    selectedSize,
    descriptionExpanded,
    reviewsExpanded,
    galleryIndex,
    errorMessage,
  ];
}
