import '../utils/currency_formatter.dart';

class Product {
  const Product({required this.id, required this.title, required this.price,
    required this.category, required this.image, required this.rate, required this.ratingCount});

  final int id;
  final String title;
  final double price;
  final String category;
  final String image;
  final double rate;
  final int ratingCount;

  int get priceFcfa => usdToFcfa(price);

  factory Product.fromJson(Map<String, dynamic> json) {
    final rating = json['rating'] is Map<String, dynamic>
        ? json['rating'] as Map<String, dynamic>
        : const <String, dynamic>{};
    return Product(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? 'Produit sans nom',
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String? ?? 'Divers',
      image: json['image'] as String? ?? '',
      rate: (rating['rate'] as num?)?.toDouble() ?? 0,
      ratingCount: (rating['count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'title': title, 'price': price,
    'category': category, 'image': image, 'rating': {'rate': rate, 'count': ratingCount}};
}
