import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers.dart';
import '../models/cart_line.dart';
import '../providers/product_provider.dart';
import '../providers/shop_provider.dart';
import '../widgets/common.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().products;
    final lines = context.watch<ShopProvider>().cartLines(products);

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: lines.isEmpty
          ? const EmptyState(
              icon: Icons.shopping_cart_outlined,
              text: 'Your cart is empty.',
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: lines.length,
                    itemBuilder: (_, i) => _CartRow(lines[i]),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TotalRows(total: cartTotal(lines)),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CheckoutScreen(),
                          ),
                        ),
                        child: const Text('Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _CartRow extends StatelessWidget {
  final CartLine line;

  const _CartRow(this.line);

  @override
  Widget build(BuildContext context) {
    final product = line.product;

    void change(int quantity) => trySave(
      context,
      () => context.read<ShopProvider>().setQuantity(product.id, quantity),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox.square(
                dimension: 72,
                child: ProductImage(product.image),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name),
                  Text(money(line.total)),
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Less',
                        icon: const Icon(Icons.remove),
                        onPressed: line.quantity > 1
                            ? () => change(line.quantity - 1)
                            : null,
                      ),
                      Text('${line.quantity}'),
                      IconButton(
                        tooltip: 'More',
                        icon: const Icon(Icons.add),
                        onPressed: () => change(line.quantity + 1),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Remove',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => change(0),
            ),
          ],
        ),
      ),
    );
  }
}

/// The donation and total, used by Cart and Checkout.
class TotalRows extends StatelessWidget {
  final double total;

  const TotalRows({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Text('To Gaza families (70%, simulated)')),
            Text(money(donationFor(total))),
          ],
        ),
        const SizedBox(height: 4),
        DefaultTextStyle.merge(
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          child: Row(
            children: [
              const Expanded(child: Text('Total')),
              Text(money(total)),
            ],
          ),
        ),
      ],
    );
  }
}
