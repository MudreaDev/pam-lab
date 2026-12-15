import '../../domain/entities/product.dart';
import '../../domain/entities/home_data.dart';
import '../../domain/entities/product_details.dart';

abstract final class ProductJson {
  static Map<String, dynamic> toJson(Product value) => {
    'id': value.id,
    'name': value.name,
    'price': value.price,
    'currency': value.currency,
    'imageUrl': value.imageUrl,
  };

  static Product fromJson(Map<String, dynamic> json, ProductSection section) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      imageUrl: json['imageUrl'] as String,
      section: section,
    );
  }
}

List<Product> parseProducts(Object? json, ProductSection section) =>
    (json as List<dynamic>? ?? const [])
        .map((e) => ProductJson.fromJson(e as Map<String, dynamic>, section))
        .toList();

abstract final class CategoryJson {
  static Map<String, dynamic> toJson(Category value) => {
    'id': value.id,
    'name': value.name,
    'selected': value.selected,
    'iconUrl': value.iconUrl,
  };

  static Category fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as String,
    name: json['name'] as String,
    selected: json['selected'] as bool? ?? false,
    iconUrl: json['iconUrl'] as String,
  );
}

abstract final class HeroBannerJson {
  static Map<String, dynamic> toJson(HeroBanner value) => {
    'id': value.id,
    'title': value.title,
    'imageUrl': value.imageUrl,
    'action': value.action,
    'slides': value.slides,
    'activeSlide': value.activeSlide,
  };

  static HeroBanner fromJson(Map<String, dynamic> json) => HeroBanner(
    id: json['id'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
    action: json['action'] as String? ?? '',
    slides: json['slides'] as int? ?? 1,
    activeSlide: json['activeSlide'] as int? ?? 0,
  );
}

abstract final class CollectionBannerJson {
  static Map<String, dynamic> toJson(CollectionBanner value) => {
    'id': value.id,
    'label': value.label,
    'title': value.title,
    'imageUrl': value.imageUrl,
  };

  static CollectionBanner fromJson(Map<String, dynamic> json) =>
      CollectionBanner(
        id: json['id'] as String? ?? json['title'] as String,
        label: json['label'] as String,
        title: json['title'] as String,
        imageUrl: json['imageUrl'] as String,
      );
}

abstract final class CategoryPromoJson {
  static Map<String, dynamic> toJson(CategoryPromo value) => {
    'id': value.id,
    'category': value.category,
    'title': value.title,
    'imageUrl': value.imageUrl,
  };

  static CategoryPromo fromJson(Map<String, dynamic> json) => CategoryPromo(
    id: json['id'] as String,
    category: json['category'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
  );
}

abstract final class HomeDataJson {
  static Map<String, dynamic> toJson(HomeData value) => {
    'storeName': value.storeName,
    'categories': value.categories.map(CategoryJson.toJson).toList(),
    'heroBanner': value.heroBanner == null
        ? null
        : HeroBannerJson.toJson(value.heroBanner!),
    'featureProducts': value.featureProducts.map(ProductJson.toJson).toList(),
    'newCollection': value.newCollection == null
        ? null
        : CollectionBannerJson.toJson(value.newCollection!),
    'recommended': value.recommended.map(ProductJson.toJson).toList(),
    'topCollections': value.topCollections
        .map(CollectionBannerJson.toJson)
        .toList(),
    'categoryPromos': value.categoryPromos
        .map(CategoryPromoJson.toJson)
        .toList(),
  };

  static HomeData fromJson(Map<String, dynamic> json) {
    List<T> list<T>(String key, T Function(Map<String, dynamic>) parse) =>
        (json[key] as List<dynamic>? ?? const [])
            .map((e) => parse(e as Map<String, dynamic>))
            .toList();
    final hero = json['heroBanner'] as Map<String, dynamic>?;
    final newCollection = json['newCollection'] as Map<String, dynamic>?;

    return HomeData(
      storeName: json['storeName'] as String? ?? 'GemStore',
      categories: list('categories', CategoryJson.fromJson),
      heroBanner: hero == null ? null : HeroBannerJson.fromJson(hero),
      featureProducts: parseProducts(
        json['featureProducts'],
        ProductSection.featured,
      ),
      newCollection: newCollection == null
          ? null
          : CollectionBannerJson.fromJson(newCollection),
      recommended: parseProducts(
        json['recommended'],
        ProductSection.recommended,
      ),
      topCollections: list('topCollections', CollectionBannerJson.fromJson),
      categoryPromos: list('categoryPromos', CategoryPromoJson.fromJson),
    );
  }
}

abstract final class ProductColorJson {
  static Map<String, dynamic> toJson(ProductColor value) => {
    'id': value.id,
    'name': value.name,
    'value': value.hex,
  };

  static ProductColor fromJson(Map<String, dynamic> json) => ProductColor(
    id: json['id'] as String,
    name: json['name'] as String,
    hex: json['value'] as String,
  );
}

abstract final class RatingShareJson {
  static Map<String, dynamic> toJson(RatingShare value) => {
    'stars': value.stars,
    'percentage': value.percentage,
  };

  static RatingShare fromJson(Map<String, dynamic> json) => RatingShare(
    stars: json['stars'] as int,
    percentage: (json['percentage'] as num).toInt(),
  );
}

abstract final class ReviewJson {
  static Map<String, dynamic> toJson(Review value) => {
    'id': value.id,
    'author': value.author,
    'avatarUrl': value.avatarUrl,
    'rating': value.rating,
    'createdAtLabel': value.createdAtLabel,
    'text': value.text,
  };

  static Review fromJson(Map<String, dynamic> json) => Review(
    id: json['id'] as String,
    author: json['author'] as String,
    avatarUrl: json['avatarUrl'] as String,
    rating: (json['rating'] as num).toDouble(),
    createdAtLabel: json['createdAtLabel'] as String? ?? '',
    text: json['text'] as String,
  );
}

abstract final class ProductDetailsJson {
  static Map<String, dynamic> toJson(ProductDetails value) => {
    'id': value.product.id,
    'name': value.product.name,
    'price': value.product.price,
    'currency': value.product.currency,
    'mainImageUrl': value.product.imageUrl,
    'galleryImageUrls': value.galleryImageUrls,
    'rating': value.rating,
    'ratingCount': value.ratingCount,
    'reviewCount': value.reviewCount,
    'description': value.description,
    'descriptionExpanded': value.descriptionExpanded,
    'availableColors': value.colors.map(ProductColorJson.toJson).toList(),
    'selectedColor': value.selectedColorId,
    'availableSizes': value.sizes,
    'selectedSize': value.selectedSize,
    'sizeAvailability': value.sizeAvailability,
    'ratingBreakdown': value.ratingBreakdown
        .map(RatingShareJson.toJson)
        .toList(),
    'reviews': value.reviews.map(ReviewJson.toJson).toList(),
    'similarProducts': value.similarProducts.map(ProductJson.toJson).toList(),
    'actions': {
      'isFavorite': value.isFavorite,
      'canAddToCart': value.canAddToCart,
      'addToCartLabel': value.addToCartLabel,
    },
  };

  static ProductDetails fromJson(Map<String, dynamic> json) {
    List<T> list<T>(String key, T Function(Map<String, dynamic>) parse) =>
        (json[key] as List<dynamic>? ?? const [])
            .map((e) => parse(e as Map<String, dynamic>))
            .toList();
    final actions = json['actions'] as Map<String, dynamic>? ?? const {};
    final mainImage = json['mainImageUrl'] as String;
    final gallery = (json['galleryImageUrls'] as List<dynamic>? ?? const [])
        .cast<String>();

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
      colors: list('availableColors', ProductColorJson.fromJson),
      selectedColorId: json['selectedColor'] as String?,
      sizes: (json['availableSizes'] as List<dynamic>? ?? const [])
          .cast<String>(),
      selectedSize: json['selectedSize'] as String?,
      sizeAvailability:
          (json['sizeAvailability'] as Map<String, dynamic>? ?? const {}).map(
            (k, v) => MapEntry(k, v as bool),
          ),
      ratingBreakdown: list('ratingBreakdown', RatingShareJson.fromJson),
      reviews: list('reviews', ReviewJson.fromJson),
      similarProducts: parseProducts(
        json['similarProducts'],
        ProductSection.similar,
      ),
      isFavorite: actions['isFavorite'] as bool? ?? false,
      canAddToCart: actions['canAddToCart'] as bool? ?? true,
      addToCartLabel: actions['addToCartLabel'] as String? ?? 'Add To Cart',
    );
  }
}
