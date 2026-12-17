import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductApi {
  ProductApi({http.Client? client}) : _client = client ?? http.Client();
  static final Uri _uri = Uri.parse('https://fakestoreapi.com/products');
  final http.Client _client;

  Future<List<Product>> fetchAll() async {
    final response = await _client.get(_uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) throw HttpException('Erreur serveur (${response.statusCode})');
    final decoded = jsonDecode(response.body);
    if (decoded is! List) throw const FormatException('Format de réponse inattendu');
    return decoded.map((item) => Product.fromJson(item as Map<String, dynamic>)).toList(growable: false);
  }
}
