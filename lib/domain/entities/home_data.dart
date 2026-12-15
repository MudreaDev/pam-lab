import 'package:equatable/equatable.dart';

import 'product.dart';

class Category extends Equatable {
  const Category({
    required this.id,
    required this.name,
    required this.selected,
    required this.iconUrl,
  });

  final String id;
  final String name;
  final bool selected;
  final String iconUrl;

  @override
  List<Object?> get props => [id, name, selected, iconUrl];
}

class HeroBanner extends Equatable {
  const HeroBanner({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.action,
    required this.slides,
    required this.activeSlide,
  });

  final String id;
  final String title;
  final String imageUrl;
  final String action;
  final int slides;
  final int activeSlide;

  @override
  List<Object?> get props => [id, title, imageUrl, action, slides, activeSlide];
}

/// Banner-ele "NEW COLLECTION" și "Top Collection".
class CollectionBanner extends Equatable {
  const CollectionBanner({
    required this.id,
    required this.label,
    required this.title,
    required this.imageUrl,
  });

  final String id;
  final String label;
  final String title;
  final String imageUrl;

  @override
  List<Object?> get props => [id, label, title, imageUrl];
}

class CategoryPromo extends Equatable {
  const CategoryPromo({
    required this.id,
    required this.category,
    required this.title,
    required this.imageUrl,
  });

  final String id;
  final String category;
  final String title;
  final String imageUrl;

  @override
  List<Object?> get props => [id, category, title, imageUrl];
}

/// Conținutul paginii principale (cheia `homePage` din JSON).
class HomeData extends Equatable {
  const HomeData({
    required this.storeName,
    required this.categories,
    required this.heroBanner,
    required this.featureProducts,
    required this.newCollection,
    required this.recommended,
    required this.topCollections,
    required this.categoryPromos,
  });

  final String storeName;
  final List<Category> categories;
  final HeroBanner? heroBanner;
  final List<Product> featureProducts;
  final CollectionBanner? newCollection;
  final List<Product> recommended;
  final List<CollectionBanner> topCollections;
  final List<CategoryPromo> categoryPromos;

  bool get isEmpty =>
      heroBanner == null &&
      newCollection == null &&
      featureProducts.isEmpty &&
      recommended.isEmpty &&
      topCollections.isEmpty &&
      categoryPromos.isEmpty;

  @override
  List<Object?> get props => [
    storeName,
    categories,
    heroBanner,
    featureProducts,
    newCollection,
    recommended,
    topCollections,
    categoryPromos,
  ];
}
