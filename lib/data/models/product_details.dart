import 'package:equatable/equatable.dart';

import 'product.dart';

class ProductColor extends Equatable {
  const ProductColor({required this.id, required this.name, required this.hex});

  factory ProductColor.fromJson(Map<String, dynamic> json) => ProductColor(
    id: json['id'] as String,
    name: json['name'] as String,
    hex: json['value'] as String,
  );

  final String id;
  final String name;
  final String hex;

  @override
  List<Object?> get props => [id, name, hex];
}

class RatingShare extends Equatable {
  const RatingShare({required this.stars, required this.percentage});

  factory RatingShare.fromJson(Map<String, dynamic> json) =>
      RatingShare(stars: json['stars'] as int, percentage: (json['percentage'] as num).toInt());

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

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json['id'] as String,
    author: json['author'] as String,
    avatarUrl: json['avatarUrl'] as String,
    rating: (json['rating'] as num).toDouble(),
    createdAtLabel: json['createdAtLabel'] as String? ?? '',
    text: json['text'] as String,
  );

  final String id;
  final String author;
  final String avatarUrl;
  final double rating;
  final String createdAtLabel;
  final String text;

  @override
  List<Object?> get props => [id, author, avatarUrl, rating, createdAtLabel, text];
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

  factory ProductDetails.fromJson(Map<String, dynamic> json) {
    List<T> list<T>(String key, T Function(Map<String, dynamic>) parse) =>
        (json[key] as List<dynamic>? ?? const [])
            .map((e) => parse(e as Map<String, dynamic>))
            .toList();
    final actions = json['actions'] as Map<String, dynamic>? ?? const {};
    final mainImage = json['mainImageUrl'] as String;
    final gallery = (json['galleryImageUrls'] as List<dynamic>? ?? const []).cast<String>();

    return ProductDetails(
      product: Product(
        id: json['id'] as String,
        name: json['name'] as String,
        price: (json['price'] as num).toDouble(),
        currency: json['currency'] as String? ?? 'USD',
        imageUrl: mainImage,
        section: ProductSection.featured,
      ),
      galleryImageUrls: gallery.isEmpty ? [mainImage] : gallery,
      rating: (json['rating'] as num?)?.toDouble(),
      ratingCount: json['ratingCount'] as int? ?? 0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      description: json['description'] as String?,
      descriptionExpanded: json['descriptionExpanded'] as bool? ?? false,
      colors: list('availableColors', ProductColor.fromJson),
      selectedColorId: json['selectedColor'] as String?,
      sizes: (json['availableSizes'] as List<dynamic>? ?? const []).cast<String>(),
      selectedSize: json['selectedSize'] as String?,
      sizeAvailability: (json['sizeAvailability'] as Map<String, dynamic>? ?? const {}).map(
        (k, v) => MapEntry(k, v as bool),
      ),
      ratingBreakdown: list('ratingBreakdown', RatingShare.fromJson),
      reviews: list('reviews', Review.fromJson),
      similarProducts: parseProducts(json['similarProducts'], ProductSection.similar),
      isFavorite: actions['isFavorite'] as bool? ?? false,
      canAddToCart: actions['canAddToCart'] as bool? ?? true,
      addToCartLabel: actions['addToCartLabel'] as String? ?? 'Add To Cart',
    );
  }

  /// Detalii minimale pentru un produs fără pagină dedicată în JSON.
  factory ProductDetails.basic(Product product, {List<Product> similar = const []}) =>
      ProductDetails(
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
