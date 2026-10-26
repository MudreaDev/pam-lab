import 'package:equatable/equatable.dart';

import 'product.dart';

class Category extends Equatable {
  const Category({
    required this.id,
    required this.name,
    required this.selected,
    required this.iconUrl,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as String,
    name: json['name'] as String,
    selected: json['selected'] as bool? ?? false,
    iconUrl: json['iconUrl'] as String,
  );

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

  factory HeroBanner.fromJson(Map<String, dynamic> json) => HeroBanner(
    id: json['id'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
    action: json['action'] as String? ?? '',
    slides: json['slides'] as int? ?? 1,
    activeSlide: json['activeSlide'] as int? ?? 0,
  );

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

  factory CollectionBanner.fromJson(Map<String, dynamic> json) => CollectionBanner(
    id: json['id'] as String? ?? json['title'] as String,
    label: json['label'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
  );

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

  factory CategoryPromo.fromJson(Map<String, dynamic> json) => CategoryPromo(
    id: json['id'] as String,
    category: json['category'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
  );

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

  factory HomeData.fromJson(Map<String, dynamic> json) {
    List<T> list<T>(String key, T Function(Map<String, dynamic>) parse) =>
        (json[key] as List<dynamic>? ?? const [])
            .map((e) => parse(e as Map<String, dynamic>))
            .toList();
    final hero = json['heroBanner'] as Map<String, dynamic>?;
    final newCollection = json['newCollection'] as Map<String, dynamic>?;

    return HomeData(
      storeName: json['storeName'] as String? ?? 'GemStore',
      categories: list('categories', Category.fromJson),
      heroBanner: hero == null ? null : HeroBanner.fromJson(hero),
      featureProducts: parseProducts(json['featureProducts'], ProductSection.featured),
      newCollection: newCollection == null ? null : CollectionBanner.fromJson(newCollection),
      recommended: parseProducts(json['recommended'], ProductSection.recommended),
      topCollections: list('topCollections', CollectionBanner.fromJson),
      categoryPromos: list('categoryPromos', CategoryPromo.fromJson),
    );
  }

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
