import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';
import '../providers/shop_provider.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/product_grid.dart';

class ProductScreen extends StatelessWidget {
  final Product product;

  const ProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // Use the live version, so admin edits show immediately.
    final live = context.watch<ProductProvider>().byId(product.id);
    final item = live ?? product;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.category),
        actions: [
          FavoriteButton(productId: item.id),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(aspectRatio: 1, child: ProductImage(item.image)),
          ),
          const SizedBox(height: 16),
          Text(item.name, style: text.headlineSmall),
          Text(
            money(item.price),
            style: text.titleLarge?.copyWith(color: olive),
          ),
          const SizedBox(height: 8),
          Text(item.description),
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('The story behind it', style: text.titleMedium),
                  const SizedBox(height: 6),
                  Text(item.story),
                  const Divider(height: 24),
                  Text('Inspired by ${item.city}'),
                  const SizedBox(height: 4),
                  Text(
                    '${money(donationFor(item.price))} of the price goes to '
                    'families in Gaza (simulated)',
                    style: const TextStyle(color: palestinianRed),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            icon: const Icon(Icons.add_shopping_cart),
            label: Text(live == null ? 'No longer available' : 'Add to cart'),
            onPressed: live == null
                ? null
                : () => trySave(context, () async {
                    await context.read<ShopProvider>().addToCart(item.id);
                    if (context.mounted) showMessage(context, 'Added to cart');
                  }),
          ),
        ),
      ),
    );
  }
}
