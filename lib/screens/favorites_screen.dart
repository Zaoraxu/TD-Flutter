import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../controllers/favorites_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = Get.find<FavoritesController>();
    final products = Get.find<ProductController>();
    return Scaffold(appBar: AppBar(title: const Text('Mes favoris')),
      body: Obx(() {
        final saved = products.products.where((product) => favorites.contains(product.id)).toList();
        if (saved.isEmpty) return const Center(child: Text('Aucun favori pour le moment.'));
        return GridView.builder(padding: const EdgeInsets.all(16), itemCount: saved.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 260, mainAxisExtent: 285, crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemBuilder: (context, index) => ProductCard(key: ValueKey(saved[index].id), product: saved[index]));
      }));
  }
}
