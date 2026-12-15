import 'package:equatable/equatable.dart';

/// Secțiunea din JSON din care provine produsul. Folosită la filtrare.
enum ProductSection {
  featured('Feature Products'),
  recommended('Recommended'),
  similar('Similar Products');

  const ProductSection(this.label);
  final String label;
}

class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.imageUrl,
    required this.section,
  });

  final String id;
  final String name;
  final double price;
  final String currency;
  final String imageUrl;
  final ProductSection section;

  @override
  List<Object?> get props => [id, name, price, currency, imageUrl, section];
}
