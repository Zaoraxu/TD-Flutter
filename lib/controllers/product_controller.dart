import 'package:get/get.dart';
import '../models/product.dart';
import '../services/product_api.dart';

class ProductController extends GetxController {
  ProductController(this._api);
  final ProductApi _api;
  final products = <Product>[].obs;
  final isLoading = false.obs;
  final error = RxnString();

  @override
  void onInit() { super.onInit(); loadProducts(); }

  Future<void> loadProducts() async {
    isLoading.value = true;
    error.value = null;
    try { products.assignAll(await _api.fetchAll()); }
    catch (_) { error.value = 'Impossible de charger les produits. Vérifiez Internet puis réessayez.'; }
    finally { isLoading.value = false; }
  }
}
