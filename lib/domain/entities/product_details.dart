import 'package:equatable/equatable.dart';

import 'product.dart';

class ProductColor extends Equatable {
  const ProductColor({required this.id, required this.name, required this.hex});

  final String id;
  final String name;
  final String hex;

  @override
  List<Object?> get props => [id, name, hex];
}

class RatingShare extends Equatable {
  const RatingShare({required this.stars, required this.percentage});

  final int stars;
  final int percentage;

  @override
  List<Object?> get props => [stars, percentage];
}

class Review extends Equatable {
  const Review({
    required this.id,
    required this.author,
    required this.avatarUrl,
    required this.rating,
    required this.createdAtLabel,
    required this.text,
  });

  final String id;
  final String author;
  final String avatarUrl;
  final double rating;
  final String createdAtLabel;
  final String text;

  @override
  List<Object?> get props => [
    id,
    author,
    avatarUrl,
    rating,
    createdAtLabel,
    text,
  ];
}

/// Pagina de detalii (cheia `productPage.product` din JSON).
///
/// JSON-ul conține detalii complete doar pentru un produs; pentru celelalte
/// se construiește o variantă de bază cu [ProductDetails.basic], iar ecranul
/// ascunde secțiunile pentru care nu există date.
class ProductDetails extends Equatable {
  const ProductDetails({
    required this.product,
    required this.galleryImageUrls,
    this.rating,
    this.ratingCount = 0,
    this.reviewCount = 0,
    this.description,
    this.descriptionExpanded = false,
    this.colors = const [],
    this.selectedColorId,
    this.sizes = const [],
    this.selectedSize,
    this.sizeAvailability = const {},
    this.ratingBreakdown = const [],
    this.reviews = const [],
    this.similarProducts = const [],
    this.isFavorite = false,
    this.canAddToCart = true,
    this.addToCartLabel = 'Add To Cart',
  });

  /// Detalii minimale pentru un produs fără pagină dedicată în JSON.
  factory ProductDetails.basic(
    Product product, {
    List<Product> similar = const [],
  }) => ProductDetails(
    product: product,
    galleryImageUrls: [product.imageUrl],
    similarProducts: similar,
  );

  final Product product;
  final List<String> galleryImageUrls;
  final double? rating;
  final int ratingCount;
  final int reviewCount;
  final String? description;
  final bool descriptionExpanded;
  final List<ProductColor> colors;
  final String? selectedColorId;
  final List<String> sizes;
  final String? selectedSize;
  final Map<String, bool> sizeAvailability;
  final List<RatingShare> ratingBreakdown;
  final List<Review> reviews;
  final List<Product> similarProducts;
  final bool isFavorite;
  final bool canAddToCart;
  final String addToCartLabel;

  bool isSizeAvailable(String size) => sizeAvailability[size] ?? true;

  @override
  List<Object?> get props => [
    product,
    galleryImageUrls,
    rating,
    ratingCount,
    reviewCount,
    description,
    descriptionExpanded,
    colors,
    selectedColorId,
    sizes,
    selectedSize,
    sizeAvailability,
    ratingBreakdown,
    reviews,
    similarProducts,
    isFavorite,
    canAddToCart,
    addToCartLabel,
  ];
}
