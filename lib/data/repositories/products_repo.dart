import 'package:app_bur/data/api/api_client.dart';
import 'package:app_bur/data/models/product.dart';
import 'package:app_bur/core/constants/api_endpoints.dart';

class ProductsRepo {
  ProductsRepo({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<List<Product>> fetchProducts({int limit = 20}) async {
    // TheMealDB search endpoint: /search.php?s=burger
    final json = await _apiClient.getJson(
      ApiEndpoints.search,
      query: {'s': 'burger'},
    );

    final items = json['meals'];
    if (items is! List) return const <Product>[];

    final products = items
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList();

    // Keep old API signature "limit"
    if (products.length <= limit) return products;
    return products.take(limit).toList();
  }
}

