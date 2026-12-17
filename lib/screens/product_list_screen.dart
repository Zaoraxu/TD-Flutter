import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../controllers/favorites_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = Get.find<ProductController>();
    final favorites = Get.find<FavoritesController>();
    final cart = Get.find<CartController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Ma boutique'), actions: [
        Obx(() => IconButton(
          tooltip: 'Favoris', onPressed: () => Get.to(() => const FavoritesScreen()),
          icon: Badge(label: Text('${favorites.ids.length}'), child: const Icon(Icons.favorite_border)),
        )),
        Obx(() => IconButton(
          tooltip: 'Panier', onPressed: () => Get.to(() => const CartScreen()),
          icon: Badge(label: Text('${cart.itemCount}'), isLabelVisible: cart.itemCount > 0,
            child: const Icon(Icons.shopping_bag_outlined)),
        )),
        const SizedBox(width: 8),
      ]),
      body: Obx(() {
        if (products.isLoading.value && products.products.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (products.error.value != null && products.products.isEmpty) {
          return _LoadError(message: products.error.value!, onRetry: products.loadProducts);
        }
        return RefreshIndicator(
          onRefresh: products.loadProducts,
          child: CustomScrollView(slivers: [
            SliverPadding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              sliver: SliverToBoxAdapter(child: Text('${products.products.length} produits',
                style: Theme.of(context).textTheme.titleMedium))),
            SliverPadding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              sliver: SliverGrid.builder(
                itemCount: products.products.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 260, mainAxisExtent: 285, crossAxisSpacing: 12, mainAxisSpacing: 12),
                itemBuilder: (context, index) => ProductCard(
                  key: ValueKey(products.products[index].id), product: products.products[index]),
              )),
          ]),
        );
      }),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.message, required this.onRetry});
  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(24),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.cloud_off_outlined, size: 48),
      const SizedBox(height: 12),
      Text(message, textAlign: TextAlign.center),
      const SizedBox(height: 12),
      FilledButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh), label: const Text('Réessayer')),
    ]),
  ));
}
