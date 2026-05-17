class Product {
  const Product({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.rating,
    required this.price,
  });

  final int id;
  final String title;
  final String imageUrl;
  final double rating;
  final double price;

  factory Product.fromJson(Map<String, dynamic> json) {
    // TheMealDB "meal" shape:
    // { "idMeal": "52772", "strMeal": "Teriyaki Chicken Casserole", "strMealThumb": "https://..." }
    if (json.containsKey('idMeal') || json.containsKey('strMeal')) {
      return Product(
        id: int.tryParse((json['idMeal'] ?? '0').toString()) ?? 0,
        title: (json['strMeal'] ?? '').toString(),
        imageUrl: (json['strMealThumb'] ?? '').toString(),
        // API doesn't provide rating/price; keep the existing UI expectations.
        rating: 4.9,
        price: 0,
      );
    }

    return Product(
      id: (json['id'] as num).toInt(),
      title: (json['title'] ?? '').toString(),
      imageUrl: (json['thumbnail'] ?? '').toString(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0,
    );
  }
}
