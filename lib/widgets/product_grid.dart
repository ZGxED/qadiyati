import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers.dart';
import '../models/product.dart';
import '../providers/shop_provider.dart';
import '../screens/product_screen.dart';
import '../theme.dart';
import 'common.dart';

/// A grid of products, used by Home and Favorites.
/// The builder only creates the cards that are on the screen.
class ProductGrid extends StatelessWidget {
  final List<Product> products;

  const ProductGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final isWide =
        MediaQuery.sizeOf(context).width >= 600; // tablet or landscape
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isWide ? 3 : 2,
        mainAxisExtent: 268,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: products.length,
      itemBuilder: (_, i) => ProductCard(product: products[i]),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductScreen(product: product)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ProductImage(product.image),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: FavoriteButton(productId: product.id),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    product.city,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    money(product.price),
                    style: const TextStyle(
                      color: olive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FavoriteButton extends StatelessWidget {
  final String productId;

  const FavoriteButton({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopProvider>();
    final isFavorite = shop.favorites.contains(productId);
    return IconButton.filled(
      style: IconButton.styleFrom(backgroundColor: Colors.white),
      color: palestinianRed,
      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
      onPressed: () => trySave(context, () => shop.toggleFavorite(productId)),
    );
  }
}
