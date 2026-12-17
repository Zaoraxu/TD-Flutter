import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:boutique_flutter_td/controllers/cart_controller.dart';
import 'package:boutique_flutter_td/models/product.dart';

const bag = Product(id: 1, title: 'Sac', price: 35, category: 'bags', image: '', rate: 4.5, ratingCount: 10);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('ajouter deux fois donne une quantité de deux', () async {
    final cart = CartController();
    await cart.add(bag);
    await cart.add(bag);
    expect(cart.lines.single.quantity, 2);
    expect(cart.totalFcfa, 42945);
  });

  test('retirer la dernière unité supprime la ligne', () async {
    final cart = CartController();
    await cart.add(bag);
    await cart.removeOne(bag);
    expect(cart.lines, isEmpty);
  });
}
