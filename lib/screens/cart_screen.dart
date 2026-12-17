import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../utils/currency_formatter.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Mon panier')),
      body: Obx(() {
        if (cart.lines.isEmpty) return const Center(child: Text('Votre panier est vide.'));
        return ListView.separated(padding: const EdgeInsets.all(16), itemCount: cart.lines.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final line = cart.lines[index];
            return ListTile(contentPadding: const EdgeInsets.symmetric(vertical: 8),
              leading: SizedBox(width: 48, child: Image.network(line.product.image, fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported))),
              title: Text(line.product.title, maxLines: 2, overflow: TextOverflow.ellipsis),
              subtitle: Text('${line.quantity} × ${formatFcfa(line.product.priceFcfa)}'),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(tooltip: 'Retirer un article', onPressed: () => cart.removeOne(line.product),
                  icon: const Icon(Icons.remove_circle_outline)),
                IconButton(tooltip: 'Ajouter un article', onPressed: () => cart.add(line.product),
                  icon: const Icon(Icons.add_circle_outline)),
              ]));
          });
      }),
      bottomNavigationBar: SafeArea(child: Obx(() => Padding(padding: const EdgeInsets.all(16),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Total', style: Theme.of(context).textTheme.titleLarge),
            Text(formatFcfa(cart.totalFcfa), style: Theme.of(context).textTheme.titleLarge),
          ]),
          const SizedBox(height: 12),
          SizedBox(width: double.infinity, child: FilledButton(
            onPressed: cart.lines.isEmpty ? null : () async {
              await cart.clear();
              Get.snackbar('Commande', 'Commande enregistrée. Merci !');
            }, child: const Text('Commander'))),
        ])))),
    );
  }
}
