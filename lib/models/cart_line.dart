import 'product.dart';

class CartLine {
  const CartLine({required this.product, required this.quantity});
  final Product product;
  final int quantity;
  CartLine withQuantity(int value) => CartLine(product: product, quantity: value);
  Map<String, dynamic> toJson() => {'product': product.toJson(), 'quantity': quantity};
  factory CartLine.fromJson(Map<String, dynamic> json) => CartLine(
    product: Product.fromJson(json['product'] as Map<String, dynamic>),
    quantity: (json['quantity'] as num).toInt(),
  );
}
