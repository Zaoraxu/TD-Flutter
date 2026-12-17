import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesController extends GetxController {
  static const _storageKey = 'favorite_product_ids';
  final ids = <int>{}.obs;

  @override
  void onInit() { super.onInit(); _restore(); }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;
    try {
      ids
        ..clear()
        ..addAll((jsonDecode(raw) as List).cast<num>().map((n) => n.toInt()));
    } on FormatException { await prefs.remove(_storageKey); }
  }

  bool contains(int id) => ids.contains(id);

  Future<void> toggle(int id) async {
    if (!ids.add(id)) ids.remove(id);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(ids.toList()));
  }
}
