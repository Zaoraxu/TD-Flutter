import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../controllers/favorites_controller.dart';
import '../models/product.dart';
import '../utils/currency_formatter.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({required this.product, super.key});
  final Product product;

  @override
  Widget build(BuildContext context) {
    final favorites = Get.find<FavoritesController>();
    final cart = Get.find<CartController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Détail'), actions: [
        Obx(() => IconButton(tooltip: 'Favori', onPressed: () => favorites.toggle(product.id),
          icon: Icon(favorites.contains(product.id) ? Icons.favorite : Icons.favorite_border,
            color: favorites.contains(product.id) ? Colors.red : null))),
      ]),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        SizedBox(height: 280, child: Image.network(product.image, fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image_outlined, size: 64))),
        const SizedBox(height: 24),
        Text(product.category.toUpperCase(), style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        Text(product.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        Text(formatFcfa(product.priceFcfa), style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Row(children: [const Icon(Icons.star, color: Colors.amber), const SizedBox(width: 4),
          Text('${product.rate.toStringAsFixed(1)} / 5 (${product.ratingCount} avis)')]),
        const SizedBox(height: 24),
        FilledButton.icon(onPressed: () async {
          await cart.add(product);
          Get.snackbar('Panier', 'Produit ajouté');
        }, icon: const Icon(Icons.add_shopping_cart), label: const Text('Ajouter au panier')),
      ]),
    );
  }
}
