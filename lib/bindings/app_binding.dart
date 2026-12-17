import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../controllers/favorites_controller.dart';
import '../controllers/product_controller.dart';
import '../services/product_api.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ProductApi>(ProductApi(), permanent: true);
    Get.put<ProductController>(ProductController(Get.find<ProductApi>()), permanent: true);
    Get.put<FavoritesController>(FavoritesController(), permanent: true);
    Get.put<CartController>(CartController(), permanent: true);
  }
}
