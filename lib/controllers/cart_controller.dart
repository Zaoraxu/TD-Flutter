import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_line.dart';
import '../models/product.dart';
import '../utils/currency_formatter.dart';

class CartController extends GetxController {
  static const _storageKey = 'shopping_cart';
  final lines = <CartLine>[].obs;
  int get itemCount => lines.fold(0, (total, line) => total + line.quantity);
  double get totalUsd => lines.fold(0, (sum, line) => sum + line.product.price * line.quantity);
  int get totalFcfa => usdToFcfa(totalUsd);

  @override
  void onInit() { super.onInit(); _restore(); }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;
    try {
      final decoded = (jsonDecode(raw) as List)
          .map((item) => CartLine.fromJson(item as Map<String, dynamic>)).toList();
      lines.assignAll(decoded);
    } catch (_) { await prefs.remove(_storageKey); }
  }

  Future<void> add(Product product) async {
    final index = lines.indexWhere((line) => line.product.id == product.id);
    if (index < 0) { lines.add(CartLine(product: product, quantity: 1)); }
    else { lines[index] = lines[index].withQuantity(lines[index].quantity + 1); }
    await _save();
  }

  Future<void> removeOne(Product product) async {
    final index = lines.indexWhere((line) => line.product.id == product.id);
    if (index < 0) return;
    final quantity = lines[index].quantity - 1;
    if (quantity <= 0) { lines.removeAt(index); }
    else { lines[index] = lines[index].withQuantity(quantity); }
    await _save();
  }

  Future<void> clear() async { lines.clear(); await _save(); }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(lines.map((line) => line.toJson()).toList()));
  }
}
