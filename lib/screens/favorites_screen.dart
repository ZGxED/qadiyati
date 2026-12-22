import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';
import '../providers/shop_provider.dart';
import '../widgets/common.dart';
import '../widgets/product_grid.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<ShopProvider>().favorites;
    final products = [
      for (final product in context.watch<ProductProvider>().products)
        if (favorites.contains(product.id)) product,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: products.isEmpty
          ? const EmptyState(
              icon: Icons.favorite_border,
              text: 'Tap the heart on a product to save it here.',
            )
          : ProductGrid(products: products),
    );
  }
}
