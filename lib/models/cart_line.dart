import 'product.dart';

/// One row of the cart: a product and how many of it.
class CartLine {
  final Product product;
  final int quantity;

  const CartLine(this.product, this.quantity);

  double get total => product.price * quantity;
}

double cartTotal(List<CartLine> lines) =>
    lines.fold(0, (sum, line) => sum + line.total);
