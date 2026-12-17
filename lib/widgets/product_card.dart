import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../utils/currency_formatter.dart';
import '../controllers/favorites_controller.dart';
import '../models/product.dart';
import '../screens/product_detail_screen.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({required this.product, super.key});
  final Product product;

  @override
  Widget build(BuildContext context) {
    final favorites = Get.find<FavoritesController>();
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => Get.to(() => ProductDetailScreen(product: product)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: Stack(alignment: Alignment.topRight, children: [
              Center(child: _ProductImage(url: product.image)),
              Obx(() => IconButton.filledTonal(
                tooltip: favorites.contains(product.id) ? 'Retirer des favoris' : 'Ajouter aux favoris',
                onPressed: () => favorites.toggle(product.id),
                icon: Icon(favorites.contains(product.id) ? Icons.favorite : Icons.favorite_border,
                  color: favorites.contains(product.id) ? Colors.red : null),
              )),
            ])),
            const SizedBox(height: 8),
            Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 4),
            Text(formatFcfa(product.priceFcfa),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          ]),
        ),
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  const _ProductImage({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) => url.isEmpty
      ? const Icon(Icons.image_not_supported_outlined, size: 48)
      : Image.network(url, fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image_outlined, size: 48));
}
