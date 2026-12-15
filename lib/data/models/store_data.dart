import 'store_json.dart';
import 'home_data.dart';
import 'product_details.dart';

/// Rădăcina fișierului JSON.
class StoreData {
  const StoreData({required this.home, this.productPage});

  factory StoreData.fromJson(Map<String, dynamic> json) {
    final home = json['homePage'] as Map<String, dynamic>?;
    final page = json['productPage'] as Map<String, dynamic>?;
    final product = page?['product'] as Map<String, dynamic>?;
    return StoreData(
      home: HomeDataJson.fromJson(home ?? const {}),
      productPage: product == null
          ? null
          : ProductDetailsJson.fromJson(product),
    );
  }

  final HomeData home;
  final ProductDetails? productPage;
}
